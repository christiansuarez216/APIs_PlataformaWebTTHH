package com.plataformawebtthh.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class RegisterRequest {

    @NotBlank(message = "La identificación del empleado es obligatoria")
    private String identificacionEmpleado;

    @NotBlank(message = "El nombre de usuario es obligatorio")
    @Size(min = 4, max = 20, message = "El username debe tener entre 4 y 20 caracteres")
    private String usuario;

    @NotBlank(message = "La contraseña es obligatoria")
    @Size(min = 8, message = "La contraseña debe tener al menos 8 caracteres para ser segura")
    private String clave;

    @NotNull(message = "El ID del empleado es necesario")
    private Integer empleadoId; // Cambiado de Long a Integer

    @NotNull(message = "Debes asignar un rol")
    private String role;
    
    @NotBlank(message = "El nombre de usuario es obligatorio")
    @Size(min = 4, max = 20, message = "El username debe tener entre 4 y 20 caracteres")
    private String usuarioAplicativo;
    
    @NotBlank(message = "El email es obligatorio")
    private String email;
}