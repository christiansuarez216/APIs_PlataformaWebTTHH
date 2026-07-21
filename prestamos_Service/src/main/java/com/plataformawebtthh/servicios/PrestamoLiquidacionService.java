package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.dto.response.ResultadoLiquidacionPrestamoResponse;
import com.plataformawebtthh.repositorios.CuotaPrestamoRepositorio;
import com.plataformawebtthh.repositorios.PrestamoRepositorio;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional
public class PrestamoLiquidacionService {

    private final PrestamoRepositorio prestamoRepository;

    private final CuotaPrestamoRepositorio cuotaPrestamoRepository;

    private final PrestamoPagoService prestamoPagoService;
    
    private final RepositoriosEntidades repositoriosEntidades;

    public ResultadoLiquidacionPrestamoResponse
            aplicarDescuentoPrestamos(
                    Integer idGecon,
                    Integer idSicom,
                    Integer idSisuc,
                    BigDecimal valorLiquidacion,
                    Long idLiquidacion,
                    String usuarioSistema) {

        BigDecimal liquidacionOriginal =
                valorLiquidacion;

        BigDecimal valorDescontado =
                BigDecimal.ZERO;

        List<NoCabPrestamo> prestamosActivos =
                prestamoRepository
                        .findPrestamosActivosEmpleado(
                                idGecon,
                                idSicom);

        for (NoCabPrestamo prestamo : prestamosActivos) {

            if (valorLiquidacion.compareTo(BigDecimal.ZERO) <= 0) {
                break;
            }

            List<NoDetPrestamo> cuotasPendientes =
                    cuotaPrestamoRepository.findCuotasPendientes(
                            prestamo.getId().getIdNocpr(),
                            idSicom);

            for (NoDetPrestamo cuota : cuotasPendientes) {

                if (valorLiquidacion.compareTo(BigDecimal.ZERO) <= 0) {
                    break;
                }

                BigDecimal saldoCuota =
                        cuota.getSaldoNodpr();

                if (saldoCuota == null ||
                    saldoCuota.compareTo(BigDecimal.ZERO) <= 0) {

                    continue;
                }

                BigDecimal valorAplicar =
                        saldoCuota.min(valorLiquidacion);

                prestamoPagoService.registrarPago(
                        cuota.getId().getIdNodpr(),
                        valorAplicar,
                        LocalDate.now(),
                        idSicom,
                        idSisuc,
                        "Descuento automático liquidación #" + idLiquidacion,
                        "LIQ",
                        usuarioSistema);

                valorLiquidacion =
                        valorLiquidacion.subtract(valorAplicar);

                valorDescontado =
                        valorDescontado.add(valorAplicar);
            }
        }

        BigDecimal saldoPendiente =
                calcularSaldoPendienteEmpleado(
                        idGecon,
                        idSicom);

        /*
         * Si todavía existe deuda
         * colocamos préstamo en COBRANZA
         */
        if (saldoPendiente.compareTo(BigDecimal.ZERO) > 0) {

            prestamosActivos.forEach(prestamo -> {

                prestamo.setEstadoNocpr("COB");

                prestamoRepository.save(prestamo);
                repositoriosEntidades.registrarVersionVigente(
                		prestamoRepository,
                		prestamo);
            });
        }

        return ResultadoLiquidacionPrestamoResponse
                .builder()
                .valorLiquidacionOriginal(
                        liquidacionOriginal)
                .valorDescuentoPrestamos(
                        valorDescontado)
                .valorLiquidacionFinal(
                        valorLiquidacion)
                .saldoPrestamosPendiente(
                        saldoPendiente)
                .build();
    }

    private BigDecimal calcularSaldoPendienteEmpleado(
            Integer idGecon,
            Integer idSicom) {

        List<NoCabPrestamo> prestamos =
                prestamoRepository
                        .findPrestamosActivosEmpleado(
                                idGecon,
                                idSicom);

        return prestamos.stream()
                .map(NoCabPrestamo::getSaldoPendienteNocpr)
                .filter(v -> v != null)
                .reduce(
                        BigDecimal.ZERO,
                        BigDecimal::add);
    }
}