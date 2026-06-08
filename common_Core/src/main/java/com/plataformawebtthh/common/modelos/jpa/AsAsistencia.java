package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;

import jakarta.persistence.*;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

import lombok.*;

/**
 * Entidad AsAsistencia.
 * Registra cada evento de marcación (Entrada, Salida, Almuerzo) de los empleados.
 * Es la tabla con mayor volumen transaccional del módulo de asistencia.
 */
@Entity
@Table(name="as_asistencia")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsAsistencia implements Serializable, Versionable<AsAsistenciaPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private AsAsistenciaPK id;

    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_gecon") private Integer idGecon;
    @Column(name="id_astas") private Integer idAstas;
    @Column(name="id_ascph") private Integer idAscph;
    
    @Temporal(TemporalType.DATE)
    @Column(name="fecha_asasi", nullable = false)
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "yyyy-MM-dd", timezone = "UTC")
    private LocalDate fechaAsasi;

    @Column(name="hora_asasi", nullable = false)
    private LocalTime horaAsasi; // LocalTime mapea perfectamente con TIME de Postgres

    @Column(name="latitud_asasi", precision = 12, scale = 9)
    private BigDecimal latitudAsasi;

    @Column(name="longitud_asasi", precision = 12, scale = 9)
    private BigDecimal longitudAsasi;

    @Column(name="id_dispositivo", length = 50)
    private String idDispositivo;

    @Column(name="ip_marca_asasi", length = 45)
    private String ipMarcaAsasi;

    @Column(name="es_procesada_asasi")
    private Boolean esProcesadaAsasi;

    @Column(name="observacion_asasi", length = 250)
    private String observacionAsasi;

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
    // RELACIONES @ManyToOne (Carga Obligatoria por Volumen)
    // =========================================================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_ascph", referencedColumnName="id_ascph", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private AsCabPerfHora asCabPerfHora;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_astas", referencedColumnName="id_astas", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private AsTipoAsistenc asTipoAsistenc;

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
        if (esProcesadaAsasi == null) esProcesadaAsasi = false;
        
        if (id != null && id.getFechaHasta() == null) {
            id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}