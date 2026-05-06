package com.plataformawebtthh.servicios.impl;

import java.util.List;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.dto.CatalogoDto;

public interface ConsultasServiceImpl {

	ApiResponse<List<CatalogoDto>> obtenerCatalogo(String beanName, Integer idSisuc);
}
