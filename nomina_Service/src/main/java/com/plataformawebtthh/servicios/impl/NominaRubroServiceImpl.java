/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import com.plataformawebtthh.dto.request.NominaContextoDTO;
import com.plataformawebtthh.dto.request.ResultadoEmpleadoNominaDTO;

/**
 * 
 */
public interface NominaRubroServiceImpl {

    ResultadoEmpleadoNominaDTO calcular(
            NominaContextoDTO contexto);

}
