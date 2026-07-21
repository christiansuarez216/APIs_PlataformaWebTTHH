/**
 * 
 */
package com.plataformawebtthh.dto.response;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Data
@Builder
public class SaldoVacacionDTO {

    private Long idRhsav;
    private Integer idGecon;

    private BigDecimal diasGenerados;
    private BigDecimal diasTomados;
    private BigDecimal saldoDias;
}
