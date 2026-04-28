package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;
import jakarta.persistence.*;
import lombok.*;

@Embeddable
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@EqualsAndHashCode
@Builder
public class AsEstadoAsistenPK implements Serializable {
    
    private static final long serialVersionUID = 1L;

    @Column(name="id_aseas")
    private Integer idAseas;

    @Column(name="id_sicom")
    private Integer idSicom;

    @Column(name="fecha_hasta")
    private Timestamp fechaHasta;
}