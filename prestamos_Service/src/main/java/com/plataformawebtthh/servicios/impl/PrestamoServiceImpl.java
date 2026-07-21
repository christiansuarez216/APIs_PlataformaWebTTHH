package com.plataformawebtthh.servicios.impl;

import java.util.List;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.dto.request.AprobacionPrestamoRequest;
import com.plataformawebtthh.dto.request.PagoPrestamoRequest;
import com.plataformawebtthh.dto.request.PrestamoRequest;
import com.plataformawebtthh.dto.response.CuotaPrestamoResponse;
import com.plataformawebtthh.dto.response.PagoPrestamoResponse;
import com.plataformawebtthh.dto.response.PrestamoDetalleResponse;
import com.plataformawebtthh.dto.response.PrestamoResponse;
import com.plataformawebtthh.dto.response.PrestamoResumenResponse;

public interface PrestamoServiceImpl {

	ApiResponse<List<PrestamoResponse>> listarPrestamos(Integer idSicom);

	ApiResponse<List<PrestamoResponse>> listarPrestamosEmpleado(Integer idGecon, Integer idSicom);

	ApiResponse<PrestamoDetalleResponse> obtenerDetallePrestamo(Long idPrestamo, Integer idSicom);

	ApiResponse<Long> procesarPrestamo(PrestamoRequest request, String usernameLogueado);

	ApiResponse<List<CuotaPrestamoResponse>> obtenerCuotas(Long idPrestamo, Integer idSicom);

	ApiResponse<Long> registrarPagoCuota(PagoPrestamoRequest request, String usernameLogueado);

	ApiResponse<List<PagoPrestamoResponse>> obtenerPagosCuota(Long idCuota, Integer idSicom);

	ApiResponse<PrestamoResumenResponse> obtenerResumenPrestamo(Long idPrestamo, Integer idSicom);

	ApiResponse<Long> aprobarPrestamo(AprobacionPrestamoRequest request);

	ApiResponse<Long> rechazarPrestamo(AprobacionPrestamoRequest request);
}