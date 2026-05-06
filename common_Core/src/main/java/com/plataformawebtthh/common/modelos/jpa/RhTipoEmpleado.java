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
 * Entidad RhTipoEmpleado.
 * Define las categorías de contratación (e.g., Planta, Contratado, Pasante) 
 * dentro del módulo de Recursos Humanos.
 */
@Entity
@Table(name="rh_tipo_empleado")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhTipoEmpleado extends BaseCatalogoAuditoria implements Serializable, Versionable<RhTipoEmpleadoPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhTipoEmpleadoPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL TIPO ---
    @Column(name="nombre_rhtem", nullable = false, length = 100)
    private String nombreRhtem;

    @Column(name="codigo_rhtem", length = 10)
    private String codigoRhtem;

    // --- LÓGICA DE PAGO ---
    @Column(name="frecuencia_pago_rhtem")
    private Integer frecuenciaPagoRhtem; // 1: Mensual, 2: Quincenal, 3: Semanal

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

    // Relación bi-direccional a GeContacto
    @OneToMany(mappedBy="rhTipoEmpleado", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<GeContacto> geContactos;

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

    public void addGeContacto(GeContacto geContacto) {
        if (this.geContactos == null) {
            this.geContactos = new ArrayList<>();
        }
        this.geContactos.add(geContacto);
        geContacto.setRhTipoEmpleado(this);
    }

    public void removeGeContacto(GeContacto geContacto) {
        if (this.geContactos != null) {
            this.geContactos.remove(geContacto);
            geContacto.setRhTipoEmpleado(null);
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
        if (this.frecuenciaPagoRhtem == null) this.frecuenciaPagoRhtem = 1;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}