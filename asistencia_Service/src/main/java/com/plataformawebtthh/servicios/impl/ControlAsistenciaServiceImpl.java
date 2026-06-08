package com.plataformawebtthh.servicios.impl;

import java.time.LocalDate;
import java.util.List;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.AsAsistencia;
import com.plataformawebtthh.common.modelos.jpa.AsAsistenciaPK;

public interface ControlAsistenciaServiceImpl {
	List<AsAsistencia> listaAsistencia (Integer idSicom, LocalDate inicio, LocalDate fin);
	ApiResponse<AsAsistencia> guardarOModificarAsistencia(AsAsistencia datos, String usuario);
	void eliminarAsistencias(AsAsistenciaPK idOriginal, String usuario);
}
