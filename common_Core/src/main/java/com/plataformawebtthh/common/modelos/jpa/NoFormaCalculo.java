package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.modelos.emunerados.FormaCalculoEnum;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad NoFormaCalculo.
 * Define la metodología aplicada para obtener el valor de un rubro 
 * (ej: ingreso manual, cálculo automático por fórmula, etc.).
 */
@Entity
@Table(name="no_forma_calculo")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoFormaCalculo extends BaseCatalogoAuditoria implements Serializable, Versionable<NoFormaCalculoPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoFormaCalculoPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DE LA FORMA ---
    @Column(name="nombre_nofca", nullable = false, length = 100)
    private String nombreNofca;

    @Column(name="codigo_tecnico_nofca", nullable = false, length = 20)
    private String codigoTecnicoNofca; // Ejemplo: FIXED, FORMULA, PCT_SALARY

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
    
    @Column(name = "codigo_nofca", length = 30)
    private String codigoNofca;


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

    // Relación bi-direccional con los Rubros que usan esta forma de cálculo
    @OneToMany(mappedBy="noFormaCalculo", cascade = CascadeType.ALL)
    private List<NoRubro> noRubros;

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addNoRubro(NoRubro noRubro) {
        if (this.noRubros == null) {
            this.noRubros = new ArrayList<>();
        }
        this.noRubros.add(noRubro);
        noRubro.setNoFormaCalculo(this);
    }

    public void removeNoRubro(NoRubro noRubro) {
        if (this.noRubros != null) {
            this.noRubros.remove(noRubro);
            noRubro.setNoFormaCalculo(null);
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

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
	
	@Transient
	public FormaCalculoEnum getTipo() {

	    if (codigoNofca == null || codigoNofca.isBlank()) {
	        return FormaCalculoEnum.MANUAL;
	    }

	    try {
	        return FormaCalculoEnum.valueOf(
	                codigoNofca.toUpperCase());
	    }
	    catch (Exception ex) {

	        return FormaCalculoEnum.MANUAL;
	    }
	}
}