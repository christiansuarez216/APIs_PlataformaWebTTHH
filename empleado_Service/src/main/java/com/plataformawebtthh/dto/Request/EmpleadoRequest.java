/**
 * 
 */
package com.plataformawebtthh.dto.Request;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class EmpleadoRequest {
	// --- IDENTIFICADORES Y CONTROL ---
    private Integer idGecon;
    private Integer idSicom;
    private String username;
    private LocalDateTime fechaDesde;
    private LocalDateTime fechaHasta; // Para saber si es el vigente (2999)

    // --- SECCIÓN IZQUIERDA (IDENTIDAD) ---
    private String identificacion;
    private String nombre;
    private String apellido;
    private String nombreCompleto;
    private Integer idRhcon;
    private String condicionLabel;    // "Normal", "Especial"
    private Integer idGefpg;
    private String formaPagoLabel;   // "Transferencia", "Efectivo"
    private BigDecimal sueldo;
    private Date fechaIngreso;
    private String codigoBiometrico; // alterno_gecon

    // --- SECCIÓN CENTRAL (DATOS PERSONALES/CONTACTO) ---
    private Integer idGeeci;
    private String estadoCivilLabel;
    private String telefono;
    private String movil;
    private Integer idGelge;         // Lugar Geográfico
    private String lugarGeograficoLabel; 
    private String sector;
    private String calle;
    private Date fechaNacimiento;
    private String foto;             // Base64 o URL para el visor de imagen

    // --- SECCIÓN DERECHA (DATOS LABORALES Y SEGURIDAD) ---
    private Integer idRhcar;
    private String cargoLabel;
    private Integer idRheor;
    private String departamentoLabel;
    private Integer idSisuc;
    private String sucursalLabel;
    private Integer idRhseg;
    private String seguroSocialLabel; // "IESS", "Privado"
    private Integer idRhtit;
    private String tituloLabel;       // "Ingeniero", "Licenciado"
    private String correo;
    private Integer idRheem;
    private String estadoEmpleadoLabel; // "Activo", "Pasante"
    private Integer idGegen;
    private String generoLabel;
    private Integer idRhtem;
    private String tipoEmpleadoLabel;
    private Integer idRhtco;
    private String tipoContratoLabel;
    private Integer idNotro;
    private Integer idAscph;
    private BigDecimal porcentajeDiscapacidad;
    private Date fechaSalida;
    
    // --- AUDITORÍA (Lo que se ve al pie de tu imagen) ---
    private String usuarioCreacion;
    private LocalDateTime fechaCreacion;
    private String usuarioModificacion;
    private LocalDateTime fechaModificacion;
}
