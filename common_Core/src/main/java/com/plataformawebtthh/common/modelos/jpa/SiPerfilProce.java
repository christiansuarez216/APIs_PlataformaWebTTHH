package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import lombok.*;

/**
 * Entidad SiPerfilProce optimizada.
 * Maneja múltiples relaciones ManyToOne compartiendo columnas de auditoría y Tenant.
 */
@Entity
@Table(name="si_perfil_proces")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiPerfilProce implements Serializable, Versionable<SiPerfilProcePK> {
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private SiPerfilProcePK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="id_siper")
    private Integer idSiper;

    @Column(name="id_siusu")
    private Integer idSiusu;

    // --- DATOS DEL PROCESO ---
    @Column(name="nombre_sipro", nullable = false, length = 100)
    private String nombreSipro;

    @Column(name="descripcion_sipro", length = 255)
    private String descripcionSipro;

    @Column(name="puede_ejecutar_sipro")
    private Boolean puedeEjecutarSipro;

    @Column(name="notificar_ejecucion_sipro")
    private Boolean notificarEjecucionSipro;

    // --- AUDITORÍA Y CONTROL DE VERSIONES ---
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

	// --- RELACIONES (Manejo de columnas compartidas) ---
	
	@ManyToOne
	@JoinColumns({
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
	})
	private SiCompania siCompania;

	@ManyToOne
	@JoinColumns({
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="id_siper", referencedColumnName="id_siper", insertable=false, updatable=false)
	})
	private SiPerfil siPerfil;

	@ManyToOne
	@JoinColumns({
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false)
	})
	private SiSucursal siSucursal;

	@ManyToOne
	@JoinColumns({
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="id_siusu", referencedColumnName="id_siusu", insertable=false, updatable=false)
	})
	private SiUsuario siUsuario;

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null) this.id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        
        if (this.puedeEjecutarSipro == null) this.puedeEjecutarSipro = true;
        if (this.notificarEjecucionSipro == null) this.notificarEjecucionSipro = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }

}