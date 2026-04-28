package com.plataformawebtthh.service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.excepciones.ResourceNotFoundException;
import com.plataformawebtthh.common.modelos.jpa.*;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.seguridad.JwtUtils;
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
                .fechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA))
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
        log.info("[AUTH] - Iniciando proceso Upsert para usuario: {} en compañía: {}", 
                 request.getUsuario(), cpersonacompania);

        // 1. Buscar si ya existe una versión VIGENTE del usuario
        Optional<SiUsuario> usuarioExistente = userRepository.findActiveByUsername(request.getUsuario());

        // 2. Obtener Empleado y Perfil (Validaciones de negocio obligatorias)
        GeContacto empleado = empleadoRepository.findActiveByIdentificacion(request.getIdentificacionEmpleado())
                .orElseThrow(() -> new ResourceNotFoundException("Empleado", "ID", request.getIdentificacionEmpleado()));

        SiPerfil perfil = perfilRepository.findActiveByNombre(request.getRole())
                .orElseThrow(() -> new ResourceNotFoundException("Perfil", "Nombre", request.getRole()));

        // 3. Lógica de Historial (SCD Tipo 2)
        if (usuarioExistente.isPresent()) {
            log.info("[AUTH] - Usuario existente detectado. Caducando versión anterior...");
            repositorioEntidades.caducarRegistro(userRepository, 
            		usuarioExistente.get(), request.getUsuarioAplicativo());
        }

        // 4. Construir la nueva entidad (Usando el método inteligente)
        SiUsuario newUser = construirEntidadUsuario(request, usuarioExistente.orElse(null), empleado, 
        		perfil, cpersonacompania);

        // 5. Persistir usando el servicio genérico
        SiUsuario persistido = repositorioEntidades.registrarVersionVigente(
        	    (JpaRepository<SiUsuario, SiUsuarioPK>) userRepository, 
        	    newUser
        	);

        log.info("[AUTH] - Operación completada exitosamente para ID: {}", persistido.getId().getIdSiusu());
        
        return ApiResponse.success(generateAuthResponse(persistido), 
                usuarioExistente.isPresent() ? "Usuario actualizado correctamente" : "Usuario registrado exitosamente");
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
            user.getRequiereCambioSiusu() == true
        );
    }
}