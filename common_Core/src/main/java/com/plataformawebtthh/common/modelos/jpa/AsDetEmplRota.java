package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import lombok.*;

/**
 * Entidad AsDetEmplRota.
 * Representa la asignación efectiva de un empleado a un ciclo de rotación horaria.
 * Permite que el sistema proyecte el calendario laboral individual de cada trabajador.
 */
@Entity
@Table(name="as_det_empl_rota")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsDetEmplRota implements Serializable, Versionable<AsDetEmplRotaPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private AsDetEmplRotaPK id;

    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_asdpr") private Long idAsdpr; // Detalle del Perfil Rotativo
    @Column(name="id_gecon") private Integer idGecon; // Empleado
    
    @Column(name="prioridad_asder")
    private Integer prioridadAsder;

    @Column(name="estado_asder", length = 3)
    private String estadoAsder; // 'ACT', 'INA'

    @Column(name="observacion_asder", length = 250)
    private String observacionAsder;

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

    // =========================================================================
    // RELACIONES @ManyToOne (Carga Perezosa para optimizar recursos)
    // =========================================================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_asdpr", referencedColumnName="id_asdpr", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private AsDetPerfRota asDetPerfRota;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_gecon", referencedColumnName="id_gecon", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeContacto geContacto;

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

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (id != null) id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (fechaCreacion == null) fechaCreacion = ahora;
        if (fechaDesde == null) fechaDesde = ahora;
        if (prioridadAsder == null) prioridadAsder = 1;
        if (estadoAsder == null) estadoAsder = "ACT";
        
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
            }
        }
    }
}