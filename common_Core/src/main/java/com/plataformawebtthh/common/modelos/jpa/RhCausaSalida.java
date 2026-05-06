package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import lombok.*;

/**
 * Entidad RhCausaSalida.
 * Define las razones legales o administrativas por las que un empleado finaliza su relación laboral.
 */
@Entity
@Table(name="rh_causa_salida")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhCausaSalida extends BaseCatalogoAuditoria implements Serializable, Versionable<RhCausaSalidaPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhCausaSalidaPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DE LA CAUSA ---
    @Column(name="nombre_rhcsa", nullable = false, length = 100)
    private String nombreRhcsa;

    @Column(name="codigo_legal_rhcsa", length = 10)
    private String codigoLegalRhcsa;

    // --- LÓGICA DE NEGOCIO ---
    @Column(name="paga_indemnizacion_rhcsa")
    private Boolean pagaIndemnizacionRhcsa;

    @Column(name="permite_recontratar_rhcsa")
    private Boolean permiteRecontratarRhcsa;

    @Column(name="requiere_soporte_rhcsa")
    private Boolean requiereSoporteRhcsa;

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
        if (this.pagaIndemnizacionRhcsa == null) this.pagaIndemnizacionRhcsa = false;
        if (this.permiteRecontratarRhcsa == null) this.permiteRecontratarRhcsa = true;
        if (this.requiereSoporteRhcsa == null) this.requiereSoporteRhcsa = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}