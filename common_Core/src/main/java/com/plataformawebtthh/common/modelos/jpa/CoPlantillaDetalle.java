/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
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
@Table(name = "co_plantilla_detalle")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CoPlantillaDetalle implements Serializable, Versionable<CoPlantillaDetallePK> {

	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private CoPlantillaDetallePK id;

	@Column(name = "id_copla")
	private Long idCopla;

	@Column(name = "id_norub")
	private Integer idNorub;

	@Column(name = "id_cuenta_debe")
	private Long idCuentaDebe;

	@Column(name = "id_cuenta_haber")
	private Long idCuentaHaber;

	@Column(name = "id_cocco")
	private Long idCocco;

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
