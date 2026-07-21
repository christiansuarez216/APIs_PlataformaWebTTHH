package com.plataformawebtthh.service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.excepciones.ResourceNotFoundException;
import com.plataformawebtthh.common.modelos.jpa.*;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.seguridad.JwtUtils;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.*;
import com.plataformawebtthh.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Timestamp;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Slf4j
public class AuthService {

    private final EmpleadoRepository empleadoRepository;
    private final UserRepository userRepository;
    private final PerfilRepository perfilRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtUtils jwtUtils;
    private final AuthenticationManager authenticationManager;
    private final RepositoriosEntidades repositorioEntidades;
    
    private SiUsuario construirEntidadUsuario(RegisterRequest request, SiUsuario original, 
    		GeContacto empleado, SiPerfil perfil, Long cpersonacompania) {
        Timestamp ahora = new Timestamp(System.currentTimeMillis());
        
        // Si es nuevo, pedimos secuencia. Si es update, mantenemos el ID original.
        Integer idSiusu = (original != null) 
                ? original.getId().getIdSiusu() 
                : userRepository.getNextSequenceValue("seq_si_usuario").intValue();

        // PK siempre con la fecha eterna para la versión que nace como VIGENTE
        SiUsuarioPK userPk = SiUsuarioPK.builder()
                .idSiusu(idSiusu)
                .idSicom(cpersonacompania.intValue()) // Contexto del request
                .fechaHasta(CoreUtils.FECHA_MAXIMA)
                .build();
        
        String passwordFinal;
        if (request.getClave() != null && !request.getClave().isBlank()) {
            passwordFinal = passwordEncoder.encode(request.getClave());
        } else {
            // Si no hay clave nueva, mantenemos la anterior (solo en updates)
            passwordFinal = (original != null) ? original.getPasswordSiusu() : null;
        }

        return SiUsuario.builder()
                .id(userPk)
                .usernameSiusu(request.getUsuario())
                .passwordSiusu(passwordFinal)
                .nombrComplSiusu(empleado.getNombrComplGecon())
                
                // Relaciones
                .siPerfil(perfil)
                .siCompania(empleado.getSiCompania())
                .siSucursal(empleado.getSiSucursal())
                
                // IDs Planos para evitar FK nulas en la inserción
                .idSiper(perfil.getId().getIdSiper())
                .idSisuc(empleado.getSiSucursal().getId().getIdSisuc())
                
                // Auditoría SCD Tipo 2
                .fechaCreacion(original != null ? original.getFechaCreacion() : ahora)
                .usuCreacion(original != null ? original.getUsuCreacion() : request.getUsuarioAplicativo())
                
                // Datos de la versión actual
                .fechaDesde(ahora)
                .usuModificacion(request.getUsuarioAplicativo())
                .fechaModificacion(ahora)
                
                .estadoSiusu(1)
                .requiereCambioSiusu(original != null ? original.getRequiereCambioSiusu() : true)
                .intentosFallidosSiusu(original != null ? original.getIntentosFallidosSiusu() : 0)
                .email(request.getEmail())
                .build();
    }

    @Transactional
    public ApiResponse<AuthResponse> saveOrUpdateUser(RegisterRequest request, Long cpersonacompania) {

        log.info("[AUTH] - Iniciando proceso para usuario: {}", request.getUsuario());

        // ==============================
        // 1. VALIDACIONES
        // ==============================

        Optional<SiUsuario> usuarioExistente =
                userRepository.findActiveByUsername(request.getUsuario());

        GeContacto empleadoActual =
                empleadoRepository.findActiveByIdentificacion(request.getIdentificacionEmpleado())
                        .orElseThrow(() ->
                                new ResourceNotFoundException("Empleado", "ID", request.getIdentificacionEmpleado()));

        SiPerfil perfil =
                perfilRepository.findActiveByNombre(request.getRole())
                        .orElseThrow(() ->
                                new ResourceNotFoundException("Perfil", "Nombre", request.getRole()));

        // ==============================
        // 2. USUARIO (SCD TIPO 2)
        // ==============================

        if (usuarioExistente.isPresent()) {
            log.info("[AUTH] - Caducando usuario anterior...");
            repositorioEntidades.caducarRegistro(
                    userRepository,
                    usuarioExistente.get(),
                    request.getUsuarioAplicativo()
            );
        }

        SiUsuario newUser = construirEntidadUsuario(
                request,
                usuarioExistente.orElse(null),
                empleadoActual,
                perfil,
                cpersonacompania
        );

        SiUsuario usuarioPersistido = repositorioEntidades.registrarVersionVigente(
                (JpaRepository<SiUsuario, SiUsuarioPK>) userRepository,
                newUser
        );

        // ==============================
        // 3. EMPLEADO (CONTROL DE FK + HISTÓRICO)
        // ==============================

        // Trabajar con una COPIA para evitar efectos en el EntityManager
        GeContacto empleadoViejo = empleadoActual;
        GeContactoPK pkViejo = empleadoViejo.getId();

        if (pkViejo.getFechaHasta().equals(CoreUtils.FECHA_MAXIMA)) {

            log.info("[AUTH] - Actualizando historial de empleado sin romper FK...");

            // ✅ PASO 1: LIBERAR PK 2999 SIN ROMPER FK
            Timestamp fechaTemporal = Timestamp.valueOf("2999-12-30 23:59:59");

            GeContacto empleadoTemp = new GeContacto();
            //copiarDatos(empleadoViejo, empleadoTemp);
            empleadoTemp = empleadoViejo;

            empleadoTemp.getId().setFechaHasta(fechaTemporal);
            empleadoTemp.setUsuModificacion(request.getUsuarioAplicativo());
            empleadoTemp.setFechaModificacion(new Timestamp(System.currentTimeMillis()));

            empleadoRepository.save(empleadoTemp);

            // ✅ PASO 2: CREAR NUEVA VERSIÓN VIGENTE
            GeContacto empleadoNuevo = new GeContacto();
            //copiarDatos(empleadoViejo, empleadoNuevo);
            empleadoNuevo = empleadoViejo;

            empleadoNuevo.setIdSiusu(usuarioPersistido.getId().getIdSiusu());
            empleadoNuevo.setFechaDesde(new Timestamp(System.currentTimeMillis()));
            empleadoNuevo.getId().setFechaHasta(CoreUtils.FECHA_MAXIMA);

            GeContacto empleadoPersistido = repositorioEntidades.registrarVersionVigente(
                    (JpaRepository<GeContacto, GeContactoPK>) empleadoRepository,
                    empleadoNuevo
            );

            log.info("[AUTH] - Nueva versión de empleado creada correctamente ID_GECon: {}",
                    empleadoPersistido.getId().getIdGecon());
        }

        // ==============================
        // 4. RESPUESTA
        // ==============================

        return ApiResponse.success(
                generateAuthResponse(usuarioPersistido),
                usuarioExistente.isPresent()
                        ? "Usuario actualizado correctamente"
                        : "Usuario registrado exitosamente"
        );
    }

    @Transactional
    public AuthResponse authenticate(AuthRequest request) {
        // Validación de credenciales por Spring Security
        authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(request.username(), request.password())
        );

        SiUsuario user = userRepository.findActiveByUsername(request.username())
                .orElseThrow(() -> new ResourceNotFoundException("Usuario", "Login", request.username()));

        log.info("Usuario {} autenticado con éxito", user.getUsername());
        return generateAuthResponse(user);
    }

    private AuthResponse generateAuthResponse(SiUsuario user) {
        Map<String, Object> claims = new HashMap<>();
        String role = user.getSiPerfil() != null ? user.getSiPerfil().getNombreSiper() : "EMPLEADO";
        
        GeContacto empleadoUsuario = empleadoRepository.findActiveByIdUsuario(user.getId().getIdSiusu())
        		.orElseThrow(() -> new ResourceNotFoundException("Empleado", "IDSiusu", user.getId().getIdSiusu()));
        
        claims.put("role", role);
        claims.put("idSicom", user.getId().getIdSicom());
        claims.put("idSisuc", user.getSiSucursal() != null ? user.getSiSucursal().getId().getIdSisuc() : null);
        claims.put("mustChangePassword", user.getRequiereCambioSiusu() == true);

        String token = jwtUtils.generateToken(claims, user);
        
        return new AuthResponse(
        	user.getId().getIdSicom().longValue(),
            token, 
            user.getUsername(), 
            role, 
            user.getRequiereCambioSiusu() == true,
            user.getSiSucursal() != null ? user.getSiSucursal().getId().getIdSisuc().longValue() : null,
            empleadoUsuario.getId().getIdGecon() != null ? empleadoUsuario.getId().getIdGecon().longValue() : null
        );
    }
}