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

@Entity
@Table(name = "co_plan_cuenta")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CoPlanCuenta implements Serializable, Versionable<CoPlanCuentaPK> {

	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private CoPlanCuentaPK id;

	@Column(name = "codigo_copcu")
	private String codigoCopcu;

	@Column(name = "nombre_copcu")
	private String nombreCopcu;

	@Column(name = "nivel_copcu")
	private Integer nivelCopcu;

	@Column(name = "tipo_copcu")
	private String tipoCopcu;

	@Column(name = "acepta_movimiento_copcu")
	private Boolean aceptaMovimientoCopcu;

	@Column(name = "id_padre_copcu")
	private Long idPadreCopcu;

	@Column(name = "fecha_desde")
	private Timestamp fechaDesde;

	@Column(name = "usu_creacion")
	private String usuCreacion;

	@Column(name = "fecha_creacion")
	private Timestamp fechaCreacion;

	@Column(name = "usu_modificacion")
	private String usuModificacion;

	@Column(name = "fecha_modificacion")
	private Timestamp fechaModificacion;

	@Override
    public void setFechaHasta(Timestamp fecha) {
        if (id != null) {
            id.setFechaHasta(fecha);
        }
    }
}
