/**
 * 
 */
package com.plataformawebtthh.servicios.impl;


import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.dto.request.NominaContextoDTO;

public interface NominaContextoBuilderServiceImpl {

    NominaContextoDTO construir(
            GeContacto empleado,
            NoCabeceraRol cabeceraRol);

}

