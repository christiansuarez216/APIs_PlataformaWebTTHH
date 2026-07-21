/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.util.List;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.dto.response.ComprobanteDetalleResponse;
import com.plataformawebtthh.dto.response.CorridaNominaDetalleResponse;
import com.plataformawebtthh.dto.response.CorridaNominaResponse;
import com.plataformawebtthh.dto.response.NominaEmpleadoDetalleResponse;
import com.plataformawebtthh.dto.response.NominaEmpleadoResponse;

/**
 * 
 */
public interface NominaCalculoServiceImpl {

	void procesarRol(Long idNocro, Integer idSicom, String usuario);

	Long crearRol(Integer idSicom, Integer idSisuc, Integer anio, Integer mes, String usuario);

	ApiResponse<List<CorridaNominaResponse>> listarCorridas(Integer idSicom);

	ApiResponse<CorridaNominaDetalleResponse> obtenerDetalleCorrida(Long idNocro, Integer idSicom);

	ApiResponse<List<NominaEmpleadoResponse>> listarEmpleadosCorrida(Long idNocro, Integer idSicom);

	ApiResponse<List<NominaEmpleadoDetalleResponse>> obtenerDetalleEmpleado(Long idNodre, Integer idSicom);

	ApiResponse<List<ComprobanteDetalleResponse>> obtenerDetalleComprobante(Long idCocom, Integer idSicom);

}
