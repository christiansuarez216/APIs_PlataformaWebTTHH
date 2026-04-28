package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.util.Date;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad RhAusentismo.
 * Gestiona la cabecera de faltas, permisos y vacaciones de los empleados.
 */
@Entity
@Table(name="rh_ausentismo")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhAusentismo implements Serializable, Versionable<RhAusentismoPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhAusentismoPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_gecon") private Integer idGecon;
    @Column(name="id_rhmau") private Integer idRhmau;

    @Temporal(TemporalType.DATE)
    @Column(name="fecha_inici_rhaus", nullable = false)
    private Date fechaIniciRhaus;

    @Temporal(TemporalType.DATE)
    @Column(name="fecha_final_rhaus", nullable = false)
    private Date fechaFinalRhaus;

    @Column(name="hora_inici_rhaus")
    private LocalTime horaIniciRhaus;

    @Column(name="hora_final_rhaus")
    private LocalTime horaFinalRhaus;

    @Column(name="observacion_rhaus", length = 250)
    private String observacionRhaus;

    @Column(name="documento_rhaus", columnDefinition = "TEXT")
    private String documentoRhaus;

    @Column(name="estado_rhaus", length = 3)
    private String estadoRhaus; // 'PEN', 'APR', 'NEG'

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
    // RELACIONES (MAPEADAS CON LAZY LOADING)
    // =========================================================================

    // Relación con el empleado
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_gecon", referencedColumnName="id_gecon", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeContacto geContacto;

    // Relación con el motivo del ausentismo
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_rhmau", referencedColumnName="id_rhmau", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhMotivoAusent rhMotivoAusent;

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

    // Relación bi-direccional con el detalle de rubros afectados
    @OneToMany(mappedBy="rhAusentismo", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<RhDetallAusent> rhDetallAusents;

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addRhDetallAusent(RhDetallAusent rhDetallAusent) {
        if (this.rhDetallAusents == null) {
            this.rhDetallAusents = new ArrayList<>();
        }
        this.rhDetallAusents.add(rhDetallAusent);
        rhDetallAusent.setRhAusentismo(this);
    }

    public void removeRhDetallAusent(RhDetallAusent rhDetallAusent) {
        if (this.rhDetallAusents != null) {
            this.rhDetallAusents.remove(rhDetallAusent);
            rhDetallAusent.setRhAusentismo(null);
        }
    }

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (id != null) id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (fechaCreacion == null) fechaCreacion = ahora;
        if (fechaDesde == null) fechaDesde = ahora;
        if (estadoRhaus == null) estadoRhaus = "PEN";
        
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
            }
        }
    }
}