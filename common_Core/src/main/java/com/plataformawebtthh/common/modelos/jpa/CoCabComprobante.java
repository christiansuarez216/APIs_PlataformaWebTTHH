/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;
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
@Table(name = "co_cab_comprobante")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class CoCabComprobante implements Serializable, Versionable<CoCabComprobantePK> {

	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private CoCabComprobantePK id;

	@Column(name = "numero_cocom")
	private String numeroCocom;

	@Column(name = "fecha_cocom")
	private LocalDate fechaCocom;

	@Column(name = "concepto_cocom")
	private String conceptoCocom;

	@Column(name = "estado_cocom")
	private String estadoCocom;

	@Column(name = "origen_cocom")
	private String origenCocom;

	@Column(name = "id_origen")
	private Long idOrigen;

	@Column(name = "total_debe_cocom")
	private BigDecimal totalDebeCocom;

	@Column(name = "total_haber_cocom")
	private BigDecimal totalHaberCocom;
	
	@Column(name = "id_cocom_reverso")
	private Long idCocomReverso;

	@Column(name = "es_reverso_cocom")
	private Boolean esReversoCocom;
	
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
		if (id != null)
			id.setFechaHasta(fecha);
	}
}
