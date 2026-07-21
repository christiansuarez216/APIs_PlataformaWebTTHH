/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.*;

@Embeddable
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode
public class RhSaldoVacacionPK
        implements Serializable {

    private static final long serialVersionUID = 1L;

    @Column(name = "id_rhsav")
    private Long idRhsav;

    @Column(name = "id_sicom")
    private Integer idSicom;

    @Column(name = "fecha_hasta")
    private Timestamp fechaHasta;
}

