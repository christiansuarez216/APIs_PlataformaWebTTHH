package com.plataformawebtthh.servicios.impl;

import java.util.List;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.dto.Request.EmpleadoRequest;
import com.plataformawebtthh.dto.Response.EmpleadoDetalleResponse;
import com.plataformawebtthh.dto.Response.EmpleadoResponse;

public interface EmpleadoServiceImpl {

	// Para cargar la tabla de la izquierda
	ApiResponse<List<EmpleadoResponse>> listarEmpleadosActivos(Integer idSicom);
    
    // Para cargar el formulario de la derecha al hacer clic
    ApiResponse<EmpleadoDetalleResponse> obtenerDetalleEmpleado(Integer idGecon, Integer idSicom);
    
    // El método maestro para guardar/actualizar con historiado y roles
    ApiResponse<Integer> procesarEmpleado(EmpleadoRequest request, String usernameLogueado);
    
    ApiResponse<EmpleadoDetalleResponse> obtenerEmpleadosIdentificacion(String identificacion, Integer idSicom);
}