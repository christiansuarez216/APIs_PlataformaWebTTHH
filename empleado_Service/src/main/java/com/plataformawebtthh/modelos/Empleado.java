package com.plataformawebtthh.modelos;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDate;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "empleados")
public class Empleado {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 20)
    private String identificacion; // Cedula

    @NotBlank(message = "El nombre es obligatorio")
    @Column(nullable = false, length = 100)
    private String nombre;

    @Column(nullable = false, length = 100)
    private String apellido;

    @Email(message = "El formato del correo es inválido")
    @NotBlank(message = "El correo es obligatorio")
    @Column(nullable = false, unique = true, length = 150)
    private String correo;

    @Column(nullable = false, length = 100)
    private String cargo;

    @Column(name = "fecha_contratacion", nullable = false)
    private LocalDate fechaContratacion;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal salario;

    @Column(nullable = false)
    private Boolean estado = true;
    
    /**
     * Este campo NO se crea en la base de datos (gracias a @Transient).
     * Se usa exclusivamente para validar en el EmpleadoService si el usuario 
     * actual tiene permiso para asignar el rol indicado (ADMIN, JEFE_TTHH, etc.)
     */
    // Campo logico para validacion de jerarquia (No se crea en la DB)
    @NotBlank(message = "Debe asignar un rol para la validación de jerarquía")
    @Transient
    private String rolAsignado;
}