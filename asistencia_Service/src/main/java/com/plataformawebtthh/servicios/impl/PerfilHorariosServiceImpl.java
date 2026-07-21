/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.util.List;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.AsCabPerfHora;
import com.plataformawebtthh.dto.PerfilHorarioDTO;

/**
 * 
 */
public interface PerfilHorariosServiceImpl {
	ApiResponse<AsCabPerfHora> guardarPerfil(PerfilHorarioDTO dto, String usuario);
	AsCabPerfHora obtenerPerfilVigente(Integer idAscph, Integer idSicom);
	List<PerfilHorarioDTO> listarPerfilesVigentes(Integer idSicom);
	void eliminarPerfil(Integer idAscph, Integer idSicom, String usuario);
	void eliminarDetalle(String tipo, Integer idDetalle, Integer idSicom, String usuario);
}
