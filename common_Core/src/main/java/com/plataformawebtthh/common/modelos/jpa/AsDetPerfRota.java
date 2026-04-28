package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad AsDetPerfRota.
 * Define el detalle de los perfiles de rotación horaria.
 * Vincula una secuencia de turnos con los horarios específicos configurados.
 */
@Entity
@Table(name="as_det_perf_rota")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsDetPerfRota implements Serializable, Versionable<AsDetPerfRotaPK> {
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private AsDetPerfRotaPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- RELACIÓN CON EMPLEADO (Temporal hasta crear RH) ---
    @Column(name="id_rhemp", nullable = false)
    private Integer idRhemp;

    // --- LÓGICA DE CONTROL ---
    @Column(name="orden_aschr")
    private Integer ordenAschr; // Secuencia en el ciclo de rotación

    @Column(name="es_lider_grupo")
    private Boolean esLiderGrupo;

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
	// RELACIONES @ManyToOne (Configuración de Turnos)
	// =========================================================================

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_aschr", referencedColumnName="id_aschr", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
	})
	private AsCabHoraRota asCabHoraRota;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	private SiCompania siCompania;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	private SiSucursal siSucursal;

	// =========================================================================
	// COLECCIONES @OneToMany (Asignaciones de Empleados)
	// =========================================================================

	@OneToMany(mappedBy="asDetPerfRota", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<AsDetEmplRota> asDetEmplRotas = new ArrayList<>();

	// =========================================================================
	// MÉTODOS HELPER (Integridad Bidireccional)
	// =========================================================================

	public void addAsDetEmplRota(AsDetEmplRota item) {
		this.asDetEmplRotas.add(item);
		item.setAsDetPerfRota(this);
	}

	public void removeAsDetEmplRota(AsDetEmplRota item) {
		this.asDetEmplRotas.remove(item);
		item.setAsDetPerfRota(null);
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
        
        // Defaults
        if (this.ordenAschr == null) this.ordenAschr = 1;
        if (this.esLiderGrupo == null) this.esLiderGrupo = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}