package com.plataformawebtthh.servicios;

import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.excepciones.ResourceNotFoundException;
import com.plataformawebtthh.common.modelos.jpa.SiUsuario;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.dto.ChangePasswordRequest;
import com.plataformawebtthh.dto.ForgotPasswordRequest;
import com.plataformawebtthh.repositorios.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class UserService {

    private final UserRepository usuarioRepository;
    private final PasswordEncoder passwordEncoder;
    private final RepositoriosEntidades repositoriosEntidades;

    @Transactional
    public void actualizarPassword(String username, ChangePasswordRequest request, Long cpersonacompania) {
        log.info("[USER-SERVICE] - Iniciando cambio de clave para usuario: {} en compañía: {}", username, cpersonacompania);
        
        // 1. Obtener el registro vigente del usuario filtrando por la compañía del Header
        // Usamos el cpersonacompania que viene de la cabecera
        SiUsuario actual = usuarioRepository.findActiveByUsernameCia(username, cpersonacompania)
                .orElseThrow(() -> new ResourceNotFoundException("Usuario", "Username", username));

        // 2. Validaciones de seguridad
        if (!passwordEncoder.matches(request.getPasswordActual(), actual.getPasswordSiusu())) {
            throw new BusinessException("La contraseña actual es incorrecta.");
        }
        
        if (passwordEncoder.matches(request.getNuevoPassword(), actual.getPasswordSiusu())) {
            throw new BusinessException("La nueva clave no puede ser igual a la anterior.");
        }

        // 3. Preparar nueva versión del registro (SCD Type 2)
        SiUsuario nuevoVigente = new SiUsuario();
        // Copiamos todas las propiedades (incluyendo IDs y claves naturales)
        BeanUtils.copyProperties(actual, nuevoVigente);
        
        // Seteamos la nueva información de seguridad
        nuevoVigente.setPasswordSiusu(passwordEncoder.encode(request.getNuevoPassword()));
        nuevoVigente.setRequiereCambioSiusu(false);
        nuevoVigente.setUsuModificacion(username);

        // 4. PASO A: Caducar el registro anterior
        // Esto debería poner fecha_hasta = hoy para el registro 'actual'
        repositoriosEntidades.caducarRegistro(usuarioRepository, actual, username);

        // 5. PASO B: Insertar el nuevo registro vigente
        // Esto inserta el 'nuevoVigente' con fecha_hasta = 2999-12-31
        repositoriosEntidades.registrarVersionVigente(usuarioRepository, nuevoVigente);
        
        log.info("[USER-SERVICE] - Contraseña actualizada con éxito para: {}", username);
    }

    @Transactional
    public String recuperarAcceso(ForgotPasswordRequest request) {
        log.info("[USER-SERVICE] - Recuperación de acceso: {}", request.getUsername());
        
        SiUsuario actual = usuarioRepository.findActiveByUsername(request.getUsername())
                .orElseThrow(() -> new ResourceNotFoundException("Usuario", "Username", request.getUsername()));

        SiUsuario nuevoVigente = new SiUsuario();
        BeanUtils.copyProperties(actual, nuevoVigente);
        
        nuevoVigente.setPasswordSiusu(passwordEncoder.encode(request.getIdentificacion()));
        nuevoVigente.setRequiereCambioSiusu(true);
        nuevoVigente.setUsuCreacion("SYS-RECOVERY");

        // PASO A: Caducar
        repositoriosEntidades.caducarRegistro(usuarioRepository, actual, "SYS-RECOVERY");

        // PASO B: Nuevo Vigente
        repositoriosEntidades.registrarVersionVigente(usuarioRepository, nuevoVigente);

        return "Contraseña reseteada exitosamente.";
    }
}