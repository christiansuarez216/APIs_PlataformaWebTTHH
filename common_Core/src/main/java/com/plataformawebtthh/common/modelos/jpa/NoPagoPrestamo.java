/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

import jakarta.persistence.*;
import lombok.*;

import com.plataformawebtthh.common.interfaces.Versionable;

@Entity
@Table(name = "no_pago_prestamo")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoPagoPrestamo implements Serializable, Versionable<NoPagoPrestamoPK> {

    /**
	 * 
	 */
	private static final long serialVersionUID = -6988223626664817384L;

	@EmbeddedId
    private NoPagoPrestamoPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="id_nodpr")
    private Long idNodpr;

    @Column(name="fecha_pago_noppr")
    private LocalDate fechaPagoNoppr;

    @Column(name="valor_pago_noppr")
    private BigDecimal valorPagoNoppr;

    @Column(name="observacion_noppr")
    private String observacionNoppr;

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
    
    @Column(name = "origen_noppr", length = 3)
    private String origenNoppr;

    @Column(name = "id_documento_origen")
    private Long idDocumentoOrigen;


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_nodpr", referencedColumnName="id_nodpr", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoDetPrestamo noDetPrestamo;

    @Override
    public void setFechaHasta(Timestamp fecha) {
        if(id != null) {
            id.setFechaHasta(fecha);
        }
    }
}