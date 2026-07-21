package com.plataformawebtthh.dto.Response;

import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class EmpleadoResponse {
	private Integer idGecon;
    private Integer idSicom;
    private String identificacion;
    private String nombreCompleto;
    private String cargo;
    private String departamento;
    private String estado;
    private String foto;
    private Date fechaIngreso;

    public EmpleadoResponse(Integer idGecon, Integer idSicom, String identificacion, String nombreCompleto, 
                            String cargo, String departamento, String estado, Date fechaIngreso, String foto) {
        this.idGecon = idGecon;
        this.idSicom = idSicom;
        this.identificacion = identificacion;
        this.nombreCompleto = nombreCompleto;
        this.cargo = cargo;
        this.departamento = departamento;
        this.estado = estado;
        this.fechaIngreso = fechaIngreso;
        this.foto = foto;
    }
}
