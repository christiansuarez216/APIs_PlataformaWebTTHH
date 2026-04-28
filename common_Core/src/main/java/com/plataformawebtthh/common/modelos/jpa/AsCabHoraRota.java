package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.util.Date;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad AsCabHoraRota.
 * Define la cabecera para los esquemas de horarios rotativos.
 * Permite orquestar ciclos de turnos que varían según fechas de vigencia.
 */
@Entity
@Table(name="as_cab_hora_rota")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsCabHoraRota implements Serializable, Versionable<AsCabHoraRotaPK> {
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private AsCabHoraRotaPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DE LA PLANIFICACIÓN ---
    @Column(name="observacion_aschr", length = 250)
    private String observacionAschr;

    @Temporal(TemporalType.DATE)
    @Column(name="fecha_inici_aschr", nullable = false)
    private Date fechaIniciAschr;

    @Temporal(TemporalType.DATE)
    @Column(name="fecha_final_aschr", nullable = false)
    private Date fechaFinalAschr;

    // --- LÓGICA DE CONTROL ---
    @Column(name="estado_aschr", length = 3)
    private String estadoAschr; // BOR, APR, CER

    @Column(name="es_plantilla_aschr")
    private Boolean esPlantillaAschr;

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
	// RELACIONES @ManyToOne
	// =========================================================================

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
	})
	private SiCompania siCompania;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false)
	})
	private SiSucursal siSucursal;

	// =========================================================================
	// COLECCIONES @OneToMany
	// =========================================================================

	@OneToMany(mappedBy="asCabHoraRota", cascade = CascadeType.ALL, orphanRemoval = true)
	@Builder.Default
	private List<AsDetPerfRota> asDetPerfRotas = new ArrayList<>();

	// =========================================================================
	// MÉTODOS HELPER (Integridad de la asociación)
	// =========================================================================

	public void addAsDetPerfRota(AsDetPerfRota detalle) {
		if (this.asDetPerfRotas == null) this.asDetPerfRotas = new ArrayList<>();
		this.asDetPerfRotas.add(detalle);
		detalle.setAsCabHoraRota(this);
	}

	public void removeAsDetPerfRota(AsDetPerfRota detalle) {
		if (this.asDetPerfRotas != null && detalle != null) {
			this.asDetPerfRotas.remove(detalle);
			detalle.setAsCabHoraRota(null);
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
        
        // Defaults técnicos
        if (this.estadoAschr == null) this.estadoAschr = "BOR";
        if (this.esPlantillaAschr == null) this.esPlantillaAschr = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}