/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * 
 */
@Embeddable
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode
public class CoPlanCuentaPK implements Serializable {

    private static final long serialVersionUID = 1L;

    @Column(name = "id_copcu")
    private Long idCopcu;

    @Column(name = "id_sicom")
    private Integer idSicom;

    @Column(name = "fecha_hasta")
    private Timestamp fechaHasta;
}
