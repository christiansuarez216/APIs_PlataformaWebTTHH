/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;


import java.io.Serializable;
import java.sql.Timestamp;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Embeddable
@Data
@NoArgsConstructor
@AllArgsConstructor
public class NoVariableFormulaPK implements Serializable {

    private static final long serialVersionUID = 1L;

    @Column(name = "id_novaf")
    private Integer idNovaf;

    @Column(name = "id_sicom")
    private Integer idSicom;

    @Column(name = "fecha_hasta")
    private Timestamp fechaHasta;

}