/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.excepciones.ResourceNotFoundException;
import com.plataformawebtthh.common.modelos.jpa.NoCabPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoPagoPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoPagoPrestamoPK;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.CuotaPrestamoRepositorio;
import com.plataformawebtthh.repositorios.PagoPrestamoRepositorio;
import com.plataformawebtthh.repositorios.PrestamoRepositorio;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional
public class PrestamoPagoService {

    private final PagoPrestamoRepositorio pagoPrestamoRepository;

    private final CuotaPrestamoRepositorio cuotaPrestamoRepository;

    private final PrestamoRepositorio prestamoRepository;

    private final RepositoriosEntidades repositoriosEntidades;

    /**
     * MAN = Manual
     * NOM = Nómina
     * LIQ = Liquidación
     */
    public void registrarPago(
            Long idNodpr,
            BigDecimal valorPago,
            LocalDate fechaPago,
            Integer idSicom,
            Integer idSisuc,
            String observacion,
            String origen,
            String usuario) {

        if (valorPago == null ||
                valorPago.compareTo(BigDecimal.ZERO) <= 0) {

            throw new BusinessException(
                    "El valor del pago debe ser mayor a cero");
        }

        NoDetPrestamo cuota =
                cuotaPrestamoRepository
                .findCuotaVigente(idNodpr, idSicom)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Cuota",
                                "ID",
                                idNodpr));

        if ("PAG".equals(cuota.getEstadoNodpr())) {

            throw new BusinessException(
                    "La cuota ya se encuentra pagada");
        }
        

		BigDecimal saldoCuota = cuota.getSaldoNodpr();
		
		if (valorPago.compareTo(saldoCuota) > 0) {
		    throw new BusinessException(
		        String.format(
		            "El valor del pago %.2f excede el saldo pendiente %.2f",
		            valorPago,
		            saldoCuota));
		}
		
        /*
         * Crear movimiento de pago
         */
        Long secuenciaPago =
                pagoPrestamoRepository
                .getNextSequenceValue(
                        "seq_no_pago_prestamo");

        NoPagoPrestamo pago =
                NoPagoPrestamo.builder()
                .id(
                        NoPagoPrestamoPK.builder()
                        .idNoppr(secuenciaPago)
                        .idSicom(idSicom)
                        .fechaHasta(CoreUtils.FECHA_MAXIMA)
                        .build())
                .idSisuc(idSisuc)
                .idNodpr(idNodpr)
                .fechaPagoNoppr(fechaPago)
                .valorPagoNoppr(valorPago)
                .observacionNoppr(observacion)
                .origenNoppr(origen)
                .usuCreacion(usuario)
                .fechaCreacion(
                        new Timestamp(System.currentTimeMillis()))
                .fechaDesde(
                        new Timestamp(System.currentTimeMillis()))
                .build();

        repositoriosEntidades.registrarVersionVigente(
                pagoPrestamoRepository,
                pago);

        actualizarEstadoCuota(cuota, usuario, observacion);

        actualizarEstadoPrestamo(
                cuota.getIdNocpr(),
                idSicom,
                usuario);
    }

    /**
     * Recalcula el estado completo de la cuota.
     */
    private void actualizarEstadoCuota(
            NoDetPrestamo cuota,
            String usuario,
            String observacionPago) {

        BigDecimal totalPagado =
                pagoPrestamoRepository.totalPagado(
                        cuota.getId().getIdNodpr(),
                        cuota.getId().getIdSicom());

        BigDecimal valorCuota =
                cuota.getValorCuotaNodpr();

        BigDecimal saldo =
                valorCuota.subtract(totalPagado);

        if (saldo.compareTo(BigDecimal.ZERO) < 0) {
            saldo = BigDecimal.ZERO;
        }

        cuota.setValorPagadoNodpr(totalPagado);
        cuota.setSaldoNodpr(saldo);
        cuota.setFechaPagoNodpr(LocalDate.now());
        cuota.setObservacionNodpr(observacionPago + " | Pago registrado por: " + usuario);

        if (saldo.compareTo(BigDecimal.ZERO) == 0) {

            cuota.setEstadoNodpr("PAG");

        } else if (saldo.compareTo(valorCuota) < 0) {

            cuota.setEstadoNodpr("PAR");

        } else {

            cuota.setEstadoNodpr("PEN");
        }

        cuota.setUsuModificacion(usuario);
        cuota.setFechaModificacion(
                new Timestamp(System.currentTimeMillis()));
        
        repositoriosEntidades.registrarVersionVigente(
        		cuotaPrestamoRepository,
        		cuota);
    }

    /**
     * Recalcula estado global préstamo.
     */
    private void actualizarEstadoPrestamo(
            Long idPrestamo,
            Integer idSicom,
            String usuario) {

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

        BigDecimal saldoPendiente =
                cuotaPrestamoRepository
                .sumSaldoPrestamo(
                        idPrestamo,
                        idSicom);

        if (saldoPendiente == null) {
            saldoPendiente = BigDecimal.ZERO;
        }

        prestamo.setSaldoPendienteNocpr(
                saldoPendiente);

        Long cuotasPendientes =
                cuotaPrestamoRepository
                .countPendientes(
                        idPrestamo,
                        idSicom);

        if (cuotasPendientes == 0) {

            prestamo.setEstadoNocpr("PAG");

        } else {

            prestamo.setEstadoNocpr("ACT");
        }

        prestamo.setUsuModificacion(usuario);

        prestamo.setFechaModificacion(
                new Timestamp(System.currentTimeMillis()));

        repositoriosEntidades.registrarVersionVigente(
        		prestamoRepository,
        		prestamo);
    }
}
