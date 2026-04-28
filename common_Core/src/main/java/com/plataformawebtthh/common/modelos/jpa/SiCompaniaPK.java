package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;
import jakarta.persistence.*;
import lombok.*;

/**
 * Llave primaria compuesta para la entidad SiCompania.
 * Soporta multi-tenancy y versionamiento histórico (SCD Tipo 2).
 */
@Embeddable
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@EqualsAndHashCode 
@Builder
public class SiCompaniaPK implements Serializable {
    
    private static final long serialVersionUID = 1L;

    @Column(name="id_sicom")
    private Integer idSicom;

    @Column(name="fecha_hasta")
    private Timestamp fechaHasta;
}