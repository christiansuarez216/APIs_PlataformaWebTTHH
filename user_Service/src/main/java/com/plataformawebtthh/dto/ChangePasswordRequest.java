package com.plataformawebtthh.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ChangePasswordRequest {

    @NotBlank(message = "La contraseña actual es obligatoria para validar su identidad")
    private String passwordActual;

    @NotBlank(message = "La nueva contraseña no puede estar vacía")
    @Size(min = 8, message = "La nueva contraseña debe tener al menos 8 caracteres")
    // Opcional: Podrias usar @Pattern para forzar mayusculas o numeros
    private String nuevoPassword;
    
    // Opcional: Agregar un campo de confirmacion para validar en el frontend/backend
    // private String confirmarPassword;
}