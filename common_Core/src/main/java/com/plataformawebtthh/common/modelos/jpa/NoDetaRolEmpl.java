package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;

import jakarta.persistence.*;
import java.sql.Timestamp;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad NoDetaRolEmpl.
 * Representa la cabecera individual de un empleado en un rol de pagos.
 * Vincula datos contractuales, organizacionales y personales.
 */
@Entity
@Table(name="no_deta_rol_empl")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoDetaRolEmpl implements Serializable, Versionable<NoDetaRolEmplPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoDetaRolEmplPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_nocro") private Long idNocro; // Cabecera General
    @Column(name="id_gecon") private Integer idGecon; // El Empleado

    @Column(name="id_rheor") private Integer idRheor; // Org/Departamento
    @Column(name="id_gefpg") private Integer idGefpg; // Forma Pago
    @Column(name="id_rheem") private Integer idRheem; // Estado Empl
    @Column(name="id_rhseg") private Integer idRhseg; // Seguro Social
    @Column(name="id_rhtem") private Integer idRhtem; // Tipo Empl
    @Column(name="id_rhtco") private Integer idRhtco; // Tipo Contrato

    // =========================================================================
    // TOTALES CALCULAODS (Ricardo's Engine Output)
    // =========================================================================
    @Column(name="total_ingresos_nodre", precision = 13, scale = 2)
    private BigDecimal totalIngresosNodre;

    @Column(name="total_egresos_nodre", precision = 13, scale = 2)
    private BigDecimal totalEgresosNodre;

    @Column(name="total_neto_nodre", precision = 13, scale = 2)
    private BigDecimal totalNetoNodre;

    // =========================================================================
    // AUDITORÍA SCD TIPO 2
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
    // RELACIONES @ManyToOne (FetchType.LAZY)
    // =========================================================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_gecon", referencedColumnName="id_gecon", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeContacto geContacto;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_nocro", referencedColumnName="id_nocro", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoCabeceraRol noCabeceraRol;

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
    // RELACIONES @OneToMany (Colección de Rubros Procesados)
    // =========================================================================

    @OneToMany(mappedBy="noDetaRolEmpl", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<NoDetaRolRubr> noDetaRolRubrs;

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addNoDetaRolRubr(NoDetaRolRubr rubro) {
        if (this.noDetaRolRubrs == null) {
            this.noDetaRolRubrs = new ArrayList<>();
        }
        this.noDetaRolRubrs.add(rubro);
        rubro.setNoDetaRolEmpl(this);
    }

    public void removeNoDetaRolRubr(NoDetaRolRubr rubro) {
        if (this.noDetaRolRubrs != null) {
            this.noDetaRolRubrs.remove(rubro);
            rubro.setNoDetaRolEmpl(null);
        }
    }

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (id != null) id.setFechaHasta(fecha);
	}
	
	
}