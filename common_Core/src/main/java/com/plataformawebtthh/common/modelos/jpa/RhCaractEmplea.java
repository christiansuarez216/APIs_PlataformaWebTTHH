package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad RhCaractEmplea.
 * Define los tipos de características configurables para el perfil del empleado.
 */
@Entity
@Table(name="rh_caract_emplea")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhCaractEmplea extends BaseCatalogoAuditoria implements Serializable, Versionable<RhCaractEmpleaPK> {
	
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private RhCaractEmpleaPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="nombre_rhcem", nullable = false, length = 100)
    private String nombreRhcem;

    @Column(name="descripcion_rhcem", length = 255)
    private String descripcionRhcem;

    @Column(name="tipo_dato_rhcem")
    private Integer tipoDatoRhcem; // 1: Texto, 2: Numérico, 3: Fecha, 4: Booleano

    @Column(name="tiene_val_rhcem") // Corregido según lógica SQL
    private Boolean tieneValorRhcem;

    @Column(name="grupo_rhcem", length = 50)
    private String grupoRhcem;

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

	// =========================================================================
	// RELACIONES (MAPEADAS CON LAZY LOADING)
	// =========================================================================

	// Relación multi-tenant con la Compañía
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	private SiCompania siCompania;

	// Relación con la Sucursal
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	private SiSucursal siSucursal;

	// Relación bi-direccional con los valores asignados a los empleados
	@OneToMany(mappedBy="rhCaractEmplea", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<RhDetCaraEmpl> rhDetCaraEmpls;

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public void addRhDetCaraEmpl(RhDetCaraEmpl rhDetCaraEmpl) {
		if (this.rhDetCaraEmpls == null) {
			this.rhDetCaraEmpls = new ArrayList<>();
		}
		this.rhDetCaraEmpls.add(rhDetCaraEmpl);
		rhDetCaraEmpl.setRhCaractEmplea(this);
	}

	public void removeRhDetCaraEmpl(RhDetCaraEmpl rhDetCaraEmpl) {
		if (this.rhDetCaraEmpls != null) {
			this.rhDetCaraEmpls.remove(rhDetCaraEmpl);
			rhDetCaraEmpl.setRhCaractEmplea(null);
		}
	}

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null) this.id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        if (this.tipoDatoRhcem == null) this.tipoDatoRhcem = 1;
        if (this.tieneValorRhcem == null) this.tieneValorRhcem = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}