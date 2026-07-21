/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

import com.plataformawebtthh.common.modelos.emunerados.EstadoRolEnum;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.Transient;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "no_estado_rol")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoEstadoRol {

	@EmbeddedId
	private NoEstadoRolPK id;

	@Column(name = "codigo_noesr", length = 30)
	private String codigoNoesr;

	@Column(name = "nombre_noesr", length = 100)
	private String nombreNoesr;
	
	@Transient
	public EstadoRolEnum getEstado() {

	    if (codigoNoesr == null) {
	        return EstadoRolEnum.BORRADOR;
	    }

	    try {
	        return EstadoRolEnum.valueOf(
	                codigoNoesr.toUpperCase());
	    } catch (Exception e) {
	        return EstadoRolEnum.BORRADOR;
	    }
	}
	
	@Transient
	public boolean esBorrador() {
	    return getEstado() == EstadoRolEnum.BORRADOR;
	}

	@Transient
	public boolean esCalculando() {
	    return getEstado() == EstadoRolEnum.CALCULANDO;
	}

	@Transient
	public boolean esCalculado() {
	    return getEstado() == EstadoRolEnum.CALCULADO;
	}

	@Transient
	public boolean esCerrado() {
	    return getEstado() == EstadoRolEnum.CERRADO;
	}

	@Transient
	public boolean esAnulado() {
	    return getEstado() == EstadoRolEnum.ANULADO;
	}
}
