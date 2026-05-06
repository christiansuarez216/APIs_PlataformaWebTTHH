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
 * Entidad RhMotivoAusent.
 * Define las razones de ausencia y su impacto en el cálculo de nómina.
 */
@Entity
@Table(name="rh_motivo_ausent")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhMotivoAusent extends BaseCatalogoAuditoria implements Serializable, Versionable<RhMotivoAusentPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhMotivoAusentPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL MOTIVO ---
    @Column(name="nombre_rhmau", nullable = false, length = 100)
    private String nombreRhmau;

    @Column(name="tipo_unidad_rhmau", length = 2)
    private String tipoUnidadRhmau; // DI: Días, HO: Horas

    @Column(name="es_justificado_rhmau")
    private Boolean esJustificadoRhmau;

    @Column(name="con_goce_sueldo_rhmau")
    private Boolean conGoceSueldoRhmau;

    @Column(name="requiere_adjunto_rhmau")
    private Boolean requiereAdjuntoRhmau;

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

    // Relación con los registros de ausentismo específicos
    @OneToMany(mappedBy="rhMotivoAusent", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<RhAusentismo> rhAusentismos;

    // Conexión con el rubro de Nómina para afectación contable
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_norub", referencedColumnName="id_norub", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoRubro noRubro;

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

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addRhAusentismo(RhAusentismo ausentismo) {
        if (this.rhAusentismos == null) {
            this.rhAusentismos = new ArrayList<>();
        }
        this.rhAusentismos.add(ausentismo);
        ausentismo.setRhMotivoAusent(this);
    }

    public void removeRhAusentismo(RhAusentismo ausentismo) {
        if (this.rhAusentismos != null) {
            this.rhAusentismos.remove(ausentismo);
            ausentismo.setRhMotivoAusent(null);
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
        
        // Defaults lógicos
        if (this.tipoUnidadRhmau == null) this.tipoUnidadRhmau = "DI";
        if (this.esJustificadoRhmau == null) this.esJustificadoRhmau = true;
        if (this.conGoceSueldoRhmau == null) this.conGoceSueldoRhmau = true;
        if (this.requiereAdjuntoRhmau == null) this.requiereAdjuntoRhmau = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}