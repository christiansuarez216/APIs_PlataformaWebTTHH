package com.plataformawebtthh.scheduler;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.List;

import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.repositorios.CuotaPrestamoRepositorio;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Component
@RequiredArgsConstructor
@Slf4j
public class PrestamoScheduler {

    private final CuotaPrestamoRepositorio cuotaPrestamoRepository;

    /**
     * Ejecuta diariamente a la 1 AM.
     */
    @Scheduled(cron = "0 0 1 * * *")
    @Transactional
    public void actualizarCuotasVencidas() {

        LocalDate hoy = LocalDate.now();

        List<NoDetPrestamo> cuotasVencidas =
                cuotaPrestamoRepository.findCuotasVencidas(hoy);

        if (cuotasVencidas.isEmpty()) {

            log.info(
                    "[PRESTAMOS] No existen cuotas vencidas para actualizar");

            return;
        }

        log.info(
                "[PRESTAMOS] Se encontraron {} cuotas vencidas",
                cuotasVencidas.size());

        cuotasVencidas.forEach(cuota -> {

            cuota.setEstadoNodpr("VEN");

            cuota.setUsuModificacion("SCHEDULER");

            cuota.setFechaModificacion(
                    new Timestamp(System.currentTimeMillis()));
        });

        cuotaPrestamoRepository.saveAll(cuotasVencidas);

        log.info(
                "[PRESTAMOS] {} cuotas actualizadas a estado VEN",
                cuotasVencidas.size());
    }
    
    @Scheduled(cron = "0 30 1 * * *")
    public void validarCuotasPorVencer() {

        LocalDate hoy = LocalDate.now();

        LocalDate limite = hoy.plusDays(5);

        List<NoDetPrestamo> cuotas =
                cuotaPrestamoRepository.findProximasVencer(
                        hoy,
                        limite);

        log.info(
                "[PRESTAMOS] {} cuotas próximas a vencer",
                cuotas.size());
    }
}