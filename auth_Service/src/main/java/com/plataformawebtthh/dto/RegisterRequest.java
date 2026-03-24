package com.plataformawebtthh.dto;

import com.plataformawebtthh.model.Role;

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
    private String username;

    @NotBlank(message = "La contraseña es obligatoria")
    @Size(min = 8, message = "La contraseña debe tener al menos 8 caracteres para ser segura")
    private String password;

    @NotNull(message = "El ID del empleado es necesario para la vinculación")
    private Long empleadoId;

    @NotNull(message = "Debes asignar un rol (ADMIN, USER, TTHH, etc.)")
    private Role role; 
}