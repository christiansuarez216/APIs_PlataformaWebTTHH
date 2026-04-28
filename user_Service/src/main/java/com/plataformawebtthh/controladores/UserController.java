/**
 * 
 */
package com.plataformawebtthh.controladores;

import java.security.Principal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.dto.ChangePasswordRequest;
import com.plataformawebtthh.dto.ForgotPasswordRequest;
import com.plataformawebtthh.servicios.UserService;

import jakarta.validation.Valid;

/**
 * 
 */
@RestController
@RequestMapping("/api/v1/usuarios")
public class UserController {
	@Autowired
    private UserService usuarioService;

	@PutMapping("/cambiarPassword")
    public ResponseEntity<ApiResponse<String>> cambiarPassword(
    		@RequestHeader("X-Company-Id") Long cpersonacompania,
            @Valid @RequestBody ChangePasswordRequest request, // @Valid es fundamental aquí
            Principal principal) {
        
        usuarioService.actualizarPassword(principal.getName(), request, cpersonacompania);
        return ResponseEntity.ok(ApiResponse.success(null, "Contraseña actualizada exitosamente."));
    }
    
    @PostMapping("/forgotPassword")
    public ResponseEntity<ApiResponse<String>> forgotPassword(
            @Valid @RequestBody ForgotPasswordRequest request) {
        
        String resultado = usuarioService.recuperarAcceso(request);
        return ResponseEntity.ok(ApiResponse.success(resultado, "Validación correcta."));
    }
}
