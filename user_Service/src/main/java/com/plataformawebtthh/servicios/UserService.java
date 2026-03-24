/**
 * 
 */
package com.plataformawebtthh.servicios;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.plataformawebtthh.dto.ChangePasswordRequest;
import com.plataformawebtthh.dto.ForgotPasswordRequest;
import com.plataformawebtthh.modelos.User;
import com.plataformawebtthh.repositorios.UserRepository;

/**
 * 
 */
@Service
public class UserService {
	@Autowired
    private UserRepository usuarioRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Transactional
    public void actualizarPassword(String username, ChangePasswordRequest request) {
        User usuario = usuarioRepository.findByUsername(username)
            .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        // 1. Validar que la contraseña actual sea correcta
        if (!passwordEncoder.matches(request.getPasswordActual(), usuario.getPassword())) {
            throw new RuntimeException("La contraseña actual es incorrecta");
        }
        
        // 2. Validar que la nueva no sea igual a la anterior (Seguridad extra)
        if (request.getPasswordActual().equals(request.getNuevoPassword())) {
            throw new RuntimeException("La nueva contraseña no puede ser igual a la anterior");
        }

        // 3. Encriptar y guardar la nueva contraseña
        usuario.setPassword(passwordEncoder.encode(request.getNuevoPassword()));
        
        // 4. ¡IMPORTANTE! Cambiamos el estado a false
        usuario.setRequiereCambioPassword(false);

        usuarioRepository.save(usuario);
    }
    
    @Transactional
    public String recuperarAcceso(ForgotPasswordRequest request) {
        // 1. Buscamos al usuario por su username
        User usuario = usuarioRepository.findByUsername(request.getUsername())
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        // 2. Verificamos que la identificacion coincida con el Empleado vinculado
        // Accedemos a la relacion @OneToOne que tienes definida
        String idEnBase = usuario.getEmpleado().getIdentificacion();

        if (!idEnBase.equals(request.getIdentificacion())) {
            throw new RuntimeException("La identificación no coincide con nuestros registros");
        }

        // 3. Resetear contraseña: Usamos su identificacion como clave temporal
        // Esto es seguro porque obligaremos al cambio inmediato
        usuario.setPassword(passwordEncoder.encode(request.getIdentificacion()));
        
        // 4. IMPORTANTE: Activamos el flag de cambio obligatorio
        usuario.setRequiereCambioPassword(true);

        usuarioRepository.save(usuario);

        return "Validación exitosa. Su contraseña ha sido reseteada a su número de identificación. Por seguridad, cámbiela al ingresar.";
    }
}
