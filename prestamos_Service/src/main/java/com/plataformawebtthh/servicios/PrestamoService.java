package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.excepciones.ResourceNotFoundException;
import com.plataformawebtthh.common.modelos.jpa.NoCabPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoCabPrestamoPK;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.request.AprobacionPrestamoRequest;
import com.plataformawebtthh.dto.request.PagoPrestamoRequest;
import com.plataformawebtthh.dto.request.PrestamoRequest;
import com.plataformawebtthh.dto.response.CuotaPrestamoResponse;
import com.plataformawebtthh.dto.response.PagoPrestamoResponse;
import com.plataformawebtthh.dto.response.PrestamoDetalleResponse;
import com.plataformawebtthh.dto.response.PrestamoResponse;
import com.plataformawebtthh.dto.response.PrestamoResumenResponse;
import com.plataformawebtthh.repositorios.CuotaPrestamoRepositorio;
import com.plataformawebtthh.repositorios.PagoPrestamoRepositorio;
import com.plataformawebtthh.repositorios.PrestamoRepositorio;

import com.plataformawebtthh.servicios.impl.PrestamoServiceImpl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Service
@RequiredArgsConstructor
@Slf4j
public class PrestamoService implements PrestamoServiceImpl {

    private final PrestamoRepositorio prestamoRepository;

    private final CuotaPrestamoRepositorio cuotaPrestamoRepository;
    
    private final PagoPrestamoRepositorio pagoPrestamoRepository;

    private final RepositoriosEntidades repositoriosEntidades;
    
    private final PrestamoAmortizacionService prestamoAmortizacionService;
    
    private final PrestamoPagoService prestamoPagoService;
    
    @PersistenceContext
    private EntityManager entityManager;


    @Override
    public ApiResponse<List<PrestamoResponse>> listarPrestamos(Integer idSicom) {

        return ApiResponse.success(
                prestamoRepository.findPrestamosActivos(idSicom),
                "ok");
    }

    @Override
    public ApiResponse<PrestamoDetalleResponse> obtenerDetallePrestamo(
            Long idPrestamo,
            Integer idSicom) {

        NoCabPrestamo prestamo =
                prestamoRepository
                .findPrestamoVigente(idPrestamo, idSicom)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Prestamo",
                                "ID",
                                idPrestamo));

        PrestamoDetalleResponse response =
                new PrestamoDetalleResponse();

        BeanUtils.copyProperties(prestamo, response);
        
        response.setFechaPrestamo(
                prestamo.getFechaPrestamoNocpr());

        response.setValorPrestamo(
                prestamo.getValorPrestamoNocpr());

        response.setNumeroCuotas(
                prestamo.getNumeroCuotasNocpr());

        response.setValorCuota(
                prestamo.getValorCuotaNocpr());

        response.setSaldoPendiente(
                prestamo.getSaldoPendienteNocpr());

        response.setObservacion(
                prestamo.getObservacionNocpr());

        response.setEstado(
                prestamo.getEstadoNocpr());

        response.setDescontarEnNomina(
                prestamo.getDescontarEnNominaNocpr());

        response.setUsuarioCreacion(
                prestamo.getUsuCreacion());

        response.setUsuarioModificacion(
                prestamo.getUsuModificacion());

        response.setIdNocpr(
                prestamo.getId().getIdNocpr());

        response.setIdSicom(
                prestamo.getId().getIdSicom());

        if (prestamo.getGeContacto() != null) {

            response.setIdentificacion(
                    prestamo.getGeContacto()
                            .getIdentificacGecon());

            response.setNombreEmpleado(
                    prestamo.getGeContacto()
                            .getNombrComplGecon());
        }

        if (prestamo.getNoRubro() != null) {

            response.setNombreRubro(
                    prestamo.getNoRubro()
                            .getNombreNorub());
        }

        response.setFechaCreacion(
                Optional.ofNullable(
                        prestamo.getFechaCreacion())
                        .map(Timestamp::toLocalDateTime)
                        .orElse(null));

        response.setFechaModificacion(
                Optional.ofNullable(
                        prestamo.getFechaModificacion())
                        .map(Timestamp::toLocalDateTime)
                        .orElse(null));

        return ApiResponse.success(response, "ok");
    }

    @Override
    @Transactional
    public ApiResponse<Long> procesarPrestamo(
            PrestamoRequest request,
            String usernameLogueado) {

    	validarPrestamo(request);

		if (usernameLogueado == null ||
		    usernameLogueado.trim().isEmpty()) {
		
		    throw new BusinessException(
		            "Debe indicar el usuario que registra el préstamo");
		}

        boolean esNuevo =
                request.getIdNocpr() == null;

        NoCabPrestamo prestamo;

        Timestamp ahora =
        		new Timestamp(System.currentTimeMillis());

        if (esNuevo) {

            prestamo = new NoCabPrestamo();

            NoCabPrestamoPK pk =
                    new NoCabPrestamoPK();

            pk.setIdNocpr(
                    prestamoRepository
                    .getNextSequenceValue(
                            "seq_no_cab_prestamo"));

            pk.setIdSicom(
                    request.getIdSicom());

            pk.setFechaHasta(
                    CoreUtils.FECHA_MAXIMA);

            prestamo.setId(pk);
            
            prestamo.setUsuCreacion(
            		usernameLogueado);

            prestamo.setFechaCreacion(
            		ahora);

            prestamo.setFechaDesde(
            		ahora);


        } else {

            NoCabPrestamo vigente =
                    prestamoRepository
                    .findPrestamoVigente(
                            request.getIdNocpr(),
                            request.getIdSicom())
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "Prestamo",
                                    "ID",
                                    request.getIdNocpr()));

            if ("APR".equals(vigente.getEstadoAprobacionNocpr())) {
                throw new BusinessException(
                        "No puede modificarse un préstamo aprobado");
            }

            if ("REC".equals(vigente.getEstadoAprobacionNocpr())) {
                throw new BusinessException(
                        "No puede modificarse un préstamo rechazado");
            }

            Long idNocprOriginal =
                    vigente.getId().getIdNocpr();

            Integer idSicomOriginal =
                    vigente.getId().getIdSicom();

            String usuarioCreacionOriginal =
                    vigente.getUsuCreacion();

            Timestamp fechaCreacionOriginal =
                    vigente.getFechaCreacion();

            /*
             * Caducar versión anterior
             */
            repositoriosEntidades.caducarMasivo(
                    NoCabPrestamo.class,
                    "id.idNocpr",
                    request.getIdNocpr(),
                    usernameLogueado);

            entityManager.flush();
            entityManager.clear();

            /*
             * Construir nueva versión desde cero
             */
            prestamo = new NoCabPrestamo();

            NoCabPrestamoPK pk =
                    NoCabPrestamoPK.builder()
                            .idNocpr(idNocprOriginal)
                            .idSicom(idSicomOriginal)
                            .fechaHasta(CoreUtils.FECHA_MAXIMA)
                            .build();

            prestamo.setId(pk);

            prestamo.setUsuCreacion(
                    usuarioCreacionOriginal);

            prestamo.setFechaCreacion(
                    fechaCreacionOriginal);

            prestamo.setFechaDesde(
                    ahora);

            prestamo.setUsuModificacion(
                    usernameLogueado);

            prestamo.setFechaModificacion(
                    ahora);
        }

        prestamo.setIdSisuc(
                request.getIdSisuc());

        prestamo.setIdGecon(
                request.getIdGecon());

        prestamo.setIdNorub(
                request.getIdNorub());

        prestamo.setFechaPrestamoNocpr(
                request.getFechaPrestamo());

        prestamo.setValorPrestamoNocpr(
                request.getValorPrestamo());

        prestamo.setNumeroCuotasNocpr(
                request.getNumeroCuotas());

        prestamo.setValorCuotaNocpr(
                request.getValorPrestamo()
                        .divide(
                                BigDecimal.valueOf(
                                        request.getNumeroCuotas()),
                                2,
                                RoundingMode.HALF_UP));

        prestamo.setSaldoPendienteNocpr(
                request.getValorPrestamo());

        prestamo.setObservacionNocpr(
                request.getObservacion());


        prestamo.setEstadoNocpr("BOR");

        prestamo.setEstadoAprobacionNocpr("PEN");
        
        prestamo.setDescontarEnNominaNocpr(Boolean.TRUE);


        repositoriosEntidades.registrarVersionVigente(
        		prestamoRepository,
        		prestamo);


        if (esNuevo) {

            /*prestamoAmortizacionService
                    .generarTablaAmortizacion(
                            prestamo,
                            usernameLogueado);*/
        	/*
        	 * Las cuotas se generan
        	 * únicamente cuando el préstamo
        	 * es aprobado.
        	 */
        }

        return ApiResponse.success(
                prestamo.getId().getIdNocpr(),
                (esNuevo) ? "Prestamo procesado correctamente" :
                	        "Prestamo actualizado correctamente");
    }

    @Override
    public ApiResponse<List<CuotaPrestamoResponse>>
            obtenerCuotas(
                    Long idPrestamo,
                    Integer idSicom) {

        return ApiResponse.success(
                cuotaPrestamoRepository
                        .findCuotasPrestamo(
                                idPrestamo,
                                idSicom),
                "ok");
    }

    @Override
    @Transactional
    public ApiResponse<Long> registrarPagoCuota(
            PagoPrestamoRequest request,
            String usernameLogueado) {
    	
    	if (request.getFechaPago() == null) {

    	    throw new BusinessException(
    	            "La fecha del pago es obligatoria");
    	}

        prestamoPagoService.registrarPago(
                request.getIdNodpr(),
                request.getValorPago(),
                request.getFechaPago(),
                request.getIdSicom(),
                request.getIdSisuc(),
                request.getObservacion(),
                "MAN",
                usernameLogueado);

        return ApiResponse.success(
                request.getIdNodpr(),
                "Pago registrado correctamente");
    }


    @Override
    public ApiResponse<List<PagoPrestamoResponse>>
            obtenerPagosCuota(
                    Long idCuota,
                    Integer idSicom) {
    	
		if (idCuota == null) {
		    throw new BusinessException(
		            "Debe indicar la cuota");
		}

        List<PagoPrestamoResponse> pagos =
                pagoPrestamoRepository
                        .findPagosCuota(
                                idCuota,
                                idSicom)
                        .stream()
                        .map(pago -> PagoPrestamoResponse
                                .builder()
                                .idNoppr(
                                        pago.getId()
                                                .getIdNoppr())
                                .fechaPago(
                                        pago.getFechaPagoNoppr())
                                .valorPago(
                                        pago.getValorPagoNoppr())
                                .observacion(
                                        pago.getObservacionNoppr())
                                .usuarioRegistro(
                                        pago.getUsuCreacion())
                                .build())
                        .toList();

        return ApiResponse.success(
                pagos,
                "ok");
    }

    @Override
    public ApiResponse<PrestamoResumenResponse>
            obtenerResumenPrestamo(
                    Long idPrestamo,
                    Integer idSicom) {

        NoCabPrestamo prestamo =
                prestamoRepository
                        .findPrestamoVigente(
                                idPrestamo,
                                idSicom)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Prestamo",
                                        "ID",
                                        idPrestamo));

        List<CuotaPrestamoResponse> cuotas =
                cuotaPrestamoRepository
                        .findCuotasPrestamo(
                                idPrestamo,
                                idSicom);

        int totalCuotas = cuotas.size();

        int cuotasPagadas =
                (int) cuotas.stream()
                        .filter(c ->
                                "PAG".equals(
                                        c.getEstado()))
                        .count();

        int cuotasPendientes =
                totalCuotas - cuotasPagadas;

        BigDecimal saldoPendiente =
                cuotaPrestamoRepository
                        .sumSaldoPrestamo(
                                idPrestamo,
                                idSicom);

        BigDecimal valorPrestamo =
                prestamo.getValorPrestamoNocpr();

        BigDecimal valorPagado =
                pagoPrestamoRepository
                        .totalPagado(
                                idPrestamo,
                                idSicom);

        PrestamoResumenResponse response =
                PrestamoResumenResponse
                        .builder()
                        .idNocpr(idPrestamo)
                        .totalCuotas(totalCuotas)
                        .cuotasPagadas(cuotasPagadas)
                        .cuotasPendientes(cuotasPendientes)
                        .valorPrestamo(valorPrestamo)
                        .valorPagado(valorPagado)
                        .saldoPendiente(saldoPendiente)
                        .build();

        return ApiResponse.success(
                response,
                "ok");
    }
    
    private void validarPrestamo(PrestamoRequest request) {
    	
    	if (request.getFechaPrestamo() == null) {

    	    throw new BusinessException(
    	            "La fecha del préstamo es obligatoria");
    	}

        if (request.getIdGecon() == null) {
            throw new BusinessException(
                    "Debe seleccionar un empleado");
        }

        if (request.getIdNorub() == null) {
            throw new BusinessException(
                    "Debe seleccionar un rubro");
        }

        if (request.getValorPrestamo() == null ||
            request.getValorPrestamo().compareTo(BigDecimal.ZERO) <= 0) {

            throw new BusinessException(
                    "El valor del préstamo debe ser mayor a cero");
        }

        if (request.getNumeroCuotas() == null ||
            request.getNumeroCuotas() <= 0) {

            throw new BusinessException(
                    "El número de cuotas debe ser mayor a cero");
        }
    }
    
    @Override
    public ApiResponse<List<PrestamoResponse>> listarPrestamosEmpleado(
            Integer idGecon,
            Integer idSicom) {

        return ApiResponse.success(
                prestamoRepository.findPrestamosEmpleado(
                        idGecon,
                        idSicom),
                "ok");
    }
    
    @Override
    @Transactional
    public ApiResponse<Long> aprobarPrestamo(
            AprobacionPrestamoRequest request) {

        NoCabPrestamo prestamo =
                prestamoRepository
                .findPrestamoVigente(
                        request.getIdPrestamo(),
                        request.getIdSicom())
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                               "Prestamo",
                               "ID",
                               request.getIdPrestamo()));

         // VALIDACIONES
         validarAprobacionPrestamo(
                 prestamo,
                 request);

        prestamo.setEstadoAprobacionNocpr("APR");

        prestamo.setEstadoNocpr("ACT");

        prestamo.setUsuarioAprobacionNocpr(
                request.getUsername());

        prestamo.setFechaAprobacionNocpr(
                new Timestamp(System.currentTimeMillis()));
        prestamo.setObservacionAprobacionNocpr(
                request.getObservacion());

        repositoriosEntidades.registrarVersionVigente(
        		prestamoRepository,
        		prestamo);

        boolean existenCuotas =
                cuotaPrestamoRepository
                .countByIdNocpr(
                        prestamo.getId().getIdNocpr()) > 0;

        if (!existenCuotas) {

            prestamoAmortizacionService
                   .generarTablaAmortizacion(
                           prestamo,
                           request.getUsername());
        }

        return ApiResponse.success(
                prestamo.getId().getIdNocpr(),
                "Préstamo aprobado");
    }
    
    @Override
    @Transactional
    public ApiResponse<Long> rechazarPrestamo(
            AprobacionPrestamoRequest request) {

        NoCabPrestamo prestamo =
                prestamoRepository
                .findPrestamoVigente(
                       request.getIdPrestamo(),
                       request.getIdSicom())
                .orElseThrow(() ->
                       new ResourceNotFoundException(
                               "Prestamo",
                               "ID",
                               request.getIdPrestamo()));

        validarRechazoPrestamo(prestamo);
        
        prestamo.setEstadoAprobacionNocpr("REC");

        prestamo.setEstadoNocpr("CAN");

        prestamo.setUsuarioAprobacionNocpr(
                request.getUsername());

        prestamo.setFechaAprobacionNocpr(
                new Timestamp(System.currentTimeMillis()));

        prestamo.setObservacionAprobacionNocpr(
                request.getObservacion());

        repositoriosEntidades.registrarVersionVigente(
        		prestamoRepository,
        		prestamo);

        return ApiResponse.success(
               prestamo.getId().getIdNocpr(),
               "Préstamo rechazado");
    }
    
    private void validarAprobacionPrestamo(
            NoCabPrestamo prestamo,
            AprobacionPrestamoRequest request) {

        validarEstadoPrestamo(prestamo);

        validarEmpleadoPrestamo(prestamo);

        validarInformacionFinanciera(prestamo);

        validarPoliticasPrestamo(prestamo);

        validarAmortizacionNoGenerada(prestamo);

        validarUsuarioAprobador(request);
    }
    
    
    private void validarEstadoPrestamo(
            NoCabPrestamo prestamo) {

        if ("APR".equals(
                prestamo.getEstadoAprobacionNocpr())) {

            throw new BusinessException(
                    "El préstamo ya fue aprobado");
        }

        if ("REC".equals(
                prestamo.getEstadoAprobacionNocpr())) {

            throw new BusinessException(
                    "El préstamo fue rechazado");
        }

        if (!"PEN".equals(
                prestamo.getEstadoAprobacionNocpr())) {

            throw new BusinessException(
                    "Solo pueden aprobarse préstamos pendientes");
        }

        if ("CAN".equals(
                prestamo.getEstadoNocpr())) {

            throw new BusinessException(
                    "El préstamo se encuentra cancelado");
        }

        if ("PAG".equals(
                prestamo.getEstadoNocpr())) {

            throw new BusinessException(
                    "El préstamo ya se encuentra pagado");
        }
    }
    
    private void validarEmpleadoPrestamo(
            NoCabPrestamo prestamo) {

        if (prestamo.getGeContacto() == null) {

            throw new BusinessException(
                    "No existe información del empleado");
        }

        /*
         * Aquí posteriormente
         * validaremos:
         *
         * estado laboral
         * genera nómina
         * fecha salida
         * etc.
         */
    }
    
    private void validarInformacionFinanciera(
            NoCabPrestamo prestamo) {

    	if (prestamo.getFechaPrestamoNocpr() == null) {

    	    throw new BusinessException(
    	            "La fecha del préstamo es obligatoria");
    	}
    	
        if (prestamo.getValorPrestamoNocpr() == null ||
            prestamo.getValorPrestamoNocpr()
                    .compareTo(BigDecimal.ZERO) <= 0) {

            throw new BusinessException(
                    "El valor del préstamo es inválido");
        }

        if (prestamo.getNumeroCuotasNocpr() == null ||
            prestamo.getNumeroCuotasNocpr() <= 0) {

            throw new BusinessException(
                    "El número de cuotas es inválido");
        }

        if (prestamo.getValorCuotaNocpr() == null ||
            prestamo.getValorCuotaNocpr()
                    .compareTo(BigDecimal.ZERO) <= 0) {

            throw new BusinessException(
                    "El valor de la cuota es inválido");
        }

        if (prestamo.getSaldoPendienteNocpr() == null) {

            throw new BusinessException(
                    "El saldo pendiente es obligatorio");
        }

        if (prestamo.getSaldoPendienteNocpr()
                .compareTo(
                        prestamo.getValorPrestamoNocpr()) != 0) {

            throw new BusinessException(
                    "El saldo inicial debe coincidir con el valor del préstamo");
        }
    }
    
    private void validarPoliticasPrestamo(
            NoCabPrestamo prestamo) {

        boolean existePrestamoActivo =
                prestamoRepository.existePrestamoActivo(
                        prestamo.getIdGecon(),
                        prestamo.getId().getIdSicom());

        if (existePrestamoActivo) {

            throw new BusinessException(
                    "El empleado ya posee un préstamo activo");
        }
    }
    
    private void validarAmortizacionNoGenerada(
            NoCabPrestamo prestamo) {

        Long cantidad =
                cuotaPrestamoRepository.countByIdNocpr(
                        prestamo.getId().getIdNocpr());

        if (cantidad != null &&
            cantidad > 0) {

            throw new BusinessException(
                    "El préstamo ya posee cuotas generadas");
        }
    }
    
    private void validarUsuarioAprobador(
            AprobacionPrestamoRequest request) {

        if (request.getUsername() == null ||
            request.getUsername().trim().isEmpty()) {

            throw new BusinessException(
                    "Debe indicar el usuario aprobador");
        }
    }
    
    private void validarRechazoPrestamo(
            NoCabPrestamo prestamo) {

        if ("APR".equals(
                prestamo.getEstadoAprobacionNocpr())) {

            throw new BusinessException(
                    "No puede rechazarse un préstamo ya aprobado");
        }

        if ("REC".equals(
                prestamo.getEstadoAprobacionNocpr())) {

            throw new BusinessException(
                    "El préstamo ya fue rechazado");
        }

        if (!"PEN".equals(
                prestamo.getEstadoAprobacionNocpr())) {

            throw new BusinessException(
                    "Solo pueden rechazarse préstamos pendientes");
        }

        if ("PAG".equals(
                prestamo.getEstadoNocpr())) {

            throw new BusinessException(
                    "El préstamo ya se encuentra pagado");
        }

        if ("CAN".equals(
                prestamo.getEstadoNocpr())) {

            throw new BusinessException(
                    "El préstamo ya se encuentra cancelado");
        }
    }
}