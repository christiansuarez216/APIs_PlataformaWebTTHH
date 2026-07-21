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

/**
 * 
 */
@Entity
@Table(name = "co_det_comprobante")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CoDetComprobante implements Serializable, Versionable<CoDetComprobantePK> {

	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private CoDetComprobantePK id;

	@Column(name = "id_cocom")
	private Long idCocom;

	@Column(name = "id_copcu")
	private Long idCopcu;

	@Column(name = "id_cocco")
	private Long idCocco;

	@Column(name = "debe_codco")
	private BigDecimal debeCodco;

	@Column(name = "haber_codco")
	private BigDecimal haberCodco;

	@Column(name = "referencia_codco")
	private String referenciaCodco;
	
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
