/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;
import java.time.LocalDate;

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

/**
 * 
 */
@Entity
@Table(name = "co_periodo")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CoPeriodo implements Serializable, Versionable<CoPeriodoPK> {

	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private CoPeriodoPK id;

	@Column(name = "anio_coper")
	private Integer anioCoper;

	@Column(name = "mes_coper")
	private Integer mesCoper;

	@Column(name = "estado_coper")
	private String estadoCoper;

	@Column(name = "fecha_inicio_coper")
	private LocalDate fechaInicioCoper;

	@Column(name = "fecha_fin_coper")
	private LocalDate fechaFinCoper;

	// =========================================================================
    // AUDITORÍA (SCD TIPO 2)
    // =========================================================================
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
