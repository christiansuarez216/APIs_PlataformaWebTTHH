package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import lombok.*;

/**
 * Entidad AsDetResuAsi.
 * Representa el detalle calculado de asistencia por empleado y tipo de hora.
 * Es el insumo principal para la generación de rubros en el rol de pagos.
 */
@Entity
@Table(name="as_det_resu_asis")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsDetResuAsi implements Serializable, Versionable<AsDetResuAsiPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private AsDetResuAsiPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_ascra") private Long idAscra; // Relación con la cabecera
    @Column(name="id_gecon") private Integer idGecon; // Empleado
    @Column(name="id_astho") private Integer idAstho; // Tipo de hora (100%, 50%, etc)
    @Column(name="id_ascph") private Integer idAscph; // Perfil de horas
    @Column(name="id_rhcar") private Integer idRhcar; // Cargo al momento del cálculo
    @Column(name="id_aseas") private Integer idAseas; // Estado (Justificado/Pendiente)

    @Column(name="cantidad_hora_asdra", precision = 13, scale = 2)
    private BigDecimal cantidadHoraAsdra;

    @Column(name="valor_hora_asdra", precision = 13, scale = 4)
    private BigDecimal valorHoraAsdra;

    @Column(name="valor_total_asdra", precision = 13, scale = 2)
    private BigDecimal valorTotalAsdra;

    @Column(name="es_descuento_asdra")
    private Boolean esDescuentoAsdra;

    @Column(name="observacion_asdra", length = 250)
    private String observacionAsdra;

    // =========================================================================
    // AUDITORÍA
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
    
    @Column(name = "procesado_asrai")
    private Boolean procesadoAsrai;

    @Column(name = "id_nocro_asrai")
    private Long idNocroAsrai;
    
    @Column(name = "fecha_proceso_nomina")
    private Timestamp fechaProcesoNomina;

    // =========================================================================
    // RELACIONES @ManyToOne (Carga Perezosa para Rendimiento)
    // =========================================================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_ascra", referencedColumnName="id_ascra", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
    })
    private AsCabResuAsi asCabResuAsi;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_astho", referencedColumnName="id_astho", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
    })
    private AsTipoHora asTipoHora;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_gecon", referencedColumnName="id_gecon", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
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
        if (esDescuentoAsdra == null) esDescuentoAsdra = false;
        
        // Sincronizar campos espejo de la PK
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
            }
        }
    }
}