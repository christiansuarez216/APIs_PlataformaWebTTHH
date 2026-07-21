package com.plataformawebtthh.dto;

import java.math.BigDecimal;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DetalleAusentismoDTO {
    
    private Long idRhdau;
    
    // Identificadores de Contexto para el detalle
    private Integer idSicom;
    private Integer idSisuc;
    
    @NotNull(message = "El rubro de nómina es obligatorio")
    private Integer idNorub;
    
    private BigDecimal cantidadRhdau;
    
    @Builder.Default
    private BigDecimal valorRhdau = BigDecimal.ZERO;
    
    private Boolean esPagadoRhdau;
    
    private Long idNocrp;
}