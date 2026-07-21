/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;

import com.plataformawebtthh.common.interfaces.Versionable;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "rh_indicador_mensual")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RhIndicadorMensual implements Serializable, Versionable<RhIndicadorMensualPK> {

	@EmbeddedId
	private RhIndicadorMensualPK id;

	@Column(name = "anio_rhind")
	private Integer anioRhind;

	@Column(name = "mes_rhind")
	private Integer mesRhind;

	@Column(name = "empleados_rhind")
	private Integer empleadosRhind;

	@Column(name = "ingresos_rhind")
	private BigDecimal ingresosRhind;

	@Column(name = "egresos_rhind")
	private BigDecimal egresosRhind;

	@Column(name = "neto_rhind")
	private BigDecimal netoRhind;

	@Column(name = "horas_extra_rhind")
	private BigDecimal horasExtraRhind;

	@Column(name = "horas_atraso_rhind")
	private BigDecimal horasAtrasoRhind;

	@Column(name = "provisiones_rhind")
	private BigDecimal provisionesRhind;

	// --- AUDITORÍA Y VERSIONES ---
    @Column(name="usu_creacion", nullable = false, updatable = false)
    private String usuCreacion;

    @Column(name="fecha_creacion", nullable = false, updatable = false)
    private Timestamp fechaCreacion;

    @Column(name="usu_modificacion")
    private String usuModificacion;

    @Column(name="fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name="fecha_desde", nullable = false)
    private Timestamp fechaDesde;

	@Override
	public void setFechaHasta(Timestamp fecha) {

		if (id != null) {
			id.setFechaHasta(fecha);
		}
	}
}
