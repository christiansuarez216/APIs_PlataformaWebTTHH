/**
 * 
 */
package com.plataformawebtthh.servicios.impl;


import java.math.BigDecimal;
import java.util.List;

import com.plataformawebtthh.dto.request.RubroCalculadoDTO;

public interface NominaBaseLegalServiceImpl {

    BigDecimal calcularBaseIess(
            List<RubroCalculadoDTO> rubros);

    BigDecimal calcularAporteIess(
            List<RubroCalculadoDTO> rubros);

    BigDecimal calcularBaseRenta(
            List<RubroCalculadoDTO> rubros);

    BigDecimal calcularImpuestoRenta(
            List<RubroCalculadoDTO> rubros);

    BigDecimal calcularProvisiones(
            List<RubroCalculadoDTO> rubros);

}

