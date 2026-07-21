package com.plataformawebtthh.servicios;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.repositorios.CuotaPrestamoRepositorio;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional
public class PrestamoNominaService {

    private final CuotaPrestamoRepositorio cuotaPrestamoRepository;

    private final PrestamoPagoService prestamoPagoService;

    /**
     * Procesa los descuentos de préstamos al aprobar un rol.
     */
    public void procesarDescuentosNomina(
            Integer idGecon,
            Integer idSicom,
            Integer idSisuc,
            Long idRolPago,
            String usuarioSistema) {

        List<NoDetPrestamo> cuotasPendientes =
                cuotaPrestamoRepository.findCuotasDescontables(
                        idGecon,
                        idSicom);

        for (NoDetPrestamo cuota : cuotasPendientes) {

            /*
             * Nómina únicamente descuenta
             * cuotas vigentes o vencidas.
             */
            if (cuota.getSaldoNodpr() == null
                    || cuota.getSaldoNodpr().doubleValue() <= 0) {

                continue;
            }

            prestamoPagoService.registrarPago(
                    cuota.getId().getIdNodpr(),
                    cuota.getSaldoNodpr(),
                    LocalDate.now(),
                    idSicom,
                    idSisuc,
                    "Descuento automático rol #" + idRolPago,
                    "NOM",
                    usuarioSistema);
        }
    }
}
