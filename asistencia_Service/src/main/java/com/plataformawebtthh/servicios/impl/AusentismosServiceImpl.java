/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.math.BigDecimal;
import java.util.List;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.dto.AusentismoDTO;

/**
 * 
 */
public interface AusentismosServiceImpl {
	ApiResponse<RhAusentismo> guardarAusentismo(AusentismoDTO dto, String usuario);
	ApiResponse<String> eliminarAusentismo(Long idRhaus, Integer idSicom, String usuario);
	ApiResponse<String> eliminarDetalleEspecifico(Long idRhdau, Integer idSicom, String usuario);
	ApiResponse<List<AusentismoDTO>> listarAusentismosVigentes(Integer idSicom, Integer idSisuc);
	ApiResponse<BigDecimal> calcularSaldoVacaciones(Integer idGecon, Integer idSicom);
	ApiResponse<RhAusentismo> cambiarEstadoAusentismo(Long idRhaus, Integer idSicom, String nuevoEstado, String usuario);
}
