package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

import jakarta.persistence.*;
import lombok.*;

import com.plataformawebtthh.common.interfaces.Versionable;

@Entity
@Table(name = "no_det_prestamo")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoDetPrestamo implements Serializable, Versionable<NoDetPrestamoPK> {

    @EmbeddedId
    private NoDetPrestamoPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="id_nocpr")
    private Long idNocpr;

    @Column(name="numero_cuota_nodpr")
    private Integer numeroCuotaNodpr;

    @Column(name="fecha_vencimiento_nodpr")
    private LocalDate fechaVencimientoNodpr;

    @Column(name="valor_cuota_nodpr")
    private BigDecimal valorCuotaNodpr;

    @Column(name="valor_pagado_nodpr")
    private BigDecimal valorPagadoNodpr;

    @Column(name="saldo_nodpr")
    private BigDecimal saldoNodpr;

    @Column(name="fecha_pago_nodpr")
    private LocalDate fechaPagoNodpr;

    @Column(name="estado_nodpr")
    private String estadoNodpr;

    @Column(name="observacion_nodpr")
    private String observacionNodpr;

    @Column(name="usu_creacion")
    private String usuCreacion;

    @Column(name="fecha_creacion")
    private Timestamp fechaCreacion;

    @Column(name="usu_modificacion")
    private String usuModificacion;

    @Column(name="fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name="fecha_desde")
    private Timestamp fechaDesde;
    
    @Column(name = "id_nocro_proceso")
    private Long idNocroProceso;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_nocpr", referencedColumnName="id_nocpr", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoCabPrestamo noCabPrestamo;

    @Override
    public void setFechaHasta(Timestamp fecha) {
        if(id != null) {
            id.setFechaHasta(fecha);
        }
    }
}
