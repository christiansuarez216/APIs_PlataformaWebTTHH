/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.modelos.jpa.CoCabComprobante;
import com.plataformawebtthh.common.modelos.jpa.CoCabComprobantePK;
import com.plataformawebtthh.common.modelos.jpa.CoDetComprobante;
import com.plataformawebtthh.common.modelos.jpa.CoDetComprobantePK;
import com.plataformawebtthh.common.modelos.jpa.CoPeriodo;
import com.plataformawebtthh.common.modelos.jpa.CoPlantillaDetalle;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolRubr;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.request.MovimientoContableDTO;
import com.plataformawebtthh.repositorios.CoCabComprobanteRepository;
import com.plataformawebtthh.repositorios.CoDetComprobanteRepository;
import com.plataformawebtthh.repositorios.CoPeriodoRepository;
import com.plataformawebtthh.repositorios.CoPlantillaDetalleRepository;
import com.plataformawebtthh.repositorios.NoCabeceraRolRepository;
import com.plataformawebtthh.repositorios.NoDetaRolRubrRepository;
import com.plataformawebtthh.servicios.impl.NominaContabilidadServiceImpl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional
public class NominaContabilidadService
        implements NominaContabilidadServiceImpl {

	private final NoCabeceraRolRepository rolRepository;

	private final NoDetaRolRubrRepository rubroRepository;

	private final CoPlantillaDetalleRepository plantillaRepository;

	private final CoCabComprobanteRepository cabRepository;

	private final CoDetComprobanteRepository detRepository;
	
	private final CoPeriodoRepository periodoRepository;

	@Override
	public void generarComprobante(
	        NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		if (rol.getIdCocom() > 0) {

		    throw new BusinessException(
		        "Rol ya contabilizado");
		}
		
		validarPeriodo(rol);
		
	    Map<String, MovimientoContableDTO> movimientos =
	            new HashMap<>();

	    List<NoDetaRolRubr> rubros =
	            rubroRepository.obtenerRubrosRol(
	                    rol.getId().getIdNocro(),
	                    rol.getId().getIdSicom(),
	                    rol.getId().getFechaHasta());

	    CoCabComprobante cabecera =
	            crearCabecera(rol, usuario, fechaEjecucion);

	    BigDecimal totalDebe =
	            BigDecimal.ZERO;

	    BigDecimal totalHaber =
	            BigDecimal.ZERO;

	    for (NoDetaRolRubr rubro : rubros) {

	        Optional<CoPlantillaDetalle> plantilla =
	                plantillaRepository.obtenerPorRubro(
	                        rubro.getIdNorub(),
	                        rol.getId().getIdSicom(),
	                        rol.getId().getFechaHasta());

	        if (plantilla.isEmpty()) {
	            continue;
	        }

	        BigDecimal valor =
	                rubro.getValorNodrr();

	        acumularDebe(
	                movimientos,
	                plantilla.get(),
	                valor);

	        acumularHaber(
	                movimientos,
	                plantilla.get(),
	                valor);

	        totalDebe =
	                totalDebe.add(valor);

	        totalHaber =
	                totalHaber.add(valor);
	    }

	    if (totalDebe.compareTo(totalHaber) != 0) {

	        throw new BusinessException(
	                "Comprobante desbalanceado. Debe="
	                        + totalDebe
	                        + " Haber="
	                        + totalHaber);
	    }

	    guardarMovimientosAgrupados(
	            movimientos,
	            cabecera, 
	            usuario,
	            fechaEjecucion);

	    cabecera.setTotalDebeCocom(
	            totalDebe);

	    cabecera.setTotalHaberCocom(
	            totalHaber);

	    cabRepository.save(cabecera);

	    rol.setIdCocom(
	            cabecera.getId().getIdCocom());
	    
	    rol.setEstadoContableNocro("C");

	    rolRepository.save(rol);
	}
    
    private String generarClave(
            Long cuenta,
            Long centroCosto,
            String tipo) {

        return cuenta + "|"
                + centroCosto + "|"
                + tipo;
    }
    
    private CoCabComprobante crearCabecera(
            NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

        Long id =
                cabRepository
                        .obtenerSiguienteId();

        CoCabComprobante cabecera =
                CoCabComprobante.builder()

                .id(
                    CoCabComprobantePK.builder()
                        .idCocom(id)
                        .idSicom(
                            rol.getId().getIdSicom())
                        .fechaHasta(CoreUtils.FECHA_MAXIMA)
                        .build())

                .numeroCocom(
                        "NOM-"
                        + rol.getId()
                             .getIdNocro())

                .fechaCocom(
                        rol.getFechaFinalNocro()
                           .toInstant()
                           .atZone(
                               java.time.ZoneId.systemDefault())
                           .toLocalDate())

                .estadoCocom("C")

                .origenCocom("NOMINA")

                .idOrigen(
                        rol.getId()
                           .getIdNocro())

                .conceptoCocom(
                        "ROL "
                        + rol.getId()
                             .getIdNocro())
                
                .usuCreacion(usuario)
                .fechaCreacion(fechaEjecucion)
                .fechaDesde(fechaEjecucion)

                .build();

        return cabRepository.save(
                cabecera);
    }
    
    private void acumularDebe(
            Map<String, MovimientoContableDTO> movimientos,
            CoPlantillaDetalle plantilla,
            BigDecimal valor) {

        String clave =
                generarClave(
                        plantilla.getIdCuentaDebe(),
                        plantilla.getIdCocco(),
                        "D");

        MovimientoContableDTO mov =
                movimientos.computeIfAbsent(
                        clave,
                        k -> MovimientoContableDTO.builder()
                                .idCuenta(
                                        plantilla.getIdCuentaDebe())
                                .idCentroCosto(
                                        plantilla.getIdCocco())
                                .debe(BigDecimal.ZERO)
                                .haber(BigDecimal.ZERO)
                                .build());

        mov.setDebe(
                mov.getDebe().add(valor));
    }
    
    private void acumularHaber(
            Map<String, MovimientoContableDTO> movimientos,
            CoPlantillaDetalle plantilla,
            BigDecimal valor) {

        String clave =
                generarClave(
                        plantilla.getIdCuentaHaber(),
                        plantilla.getIdCocco(),
                        "H");

        MovimientoContableDTO mov =
                movimientos.computeIfAbsent(
                        clave,
                        k -> MovimientoContableDTO.builder()
                                .idCuenta(
                                        plantilla.getIdCuentaHaber())
                                .idCentroCosto(
                                        plantilla.getIdCocco())
                                .debe(BigDecimal.ZERO)
                                .haber(BigDecimal.ZERO)
                                .build());

        mov.setHaber(
                mov.getHaber().add(valor));
    }
    
    private void guardarMovimientosAgrupados(
            Map<String, MovimientoContableDTO> movimientos,
            CoCabComprobante cabecera, String usuario, Timestamp fechaEjecucion) {

        for (MovimientoContableDTO mov
                : movimientos.values()) {

            detRepository.save(

                    CoDetComprobante.builder()

                    .id(
                            CoDetComprobantePK.builder()
                                    .idCodco(
                                            detRepository
                                                    .obtenerSiguienteId())
                                    .idSicom(
                                            cabecera.getId()
                                                    .getIdSicom())
                                    .fechaHasta(CoreUtils.FECHA_MAXIMA)
                                    .build())

                    .idCocom(
                            cabecera.getId()
                                    .getIdCocom())

                    .idCopcu(
                            mov.getIdCuenta())

                    .idCocco(
                            mov.getIdCentroCosto())

                    .debeCodco(
                            mov.getDebe())

                    .haberCodco(
                            mov.getHaber())
                    
                    .usuCreacion(usuario)
                    .fechaCreacion(fechaEjecucion)
                    .fechaDesde(fechaEjecucion)

                    .build());
        }
    }
    
    private void validarPeriodo(
	        NoCabeceraRol rol) {

	    LocalDate fecha =
	            rol.getFechaFinalNocro()
	               .toInstant()
	               .atZone(
	                    ZoneId.systemDefault())
	               .toLocalDate();

	    CoPeriodo periodo =
	            periodoRepository
	                    .obtenerPeriodo(
	                            fecha.getYear(),
	                            fecha.getMonthValue(),
	                            rol.getId().getIdSicom(),
	                            rol.getId().getFechaHasta())
	                    .orElseThrow(() ->
	                            new BusinessException(
	                                    "No existe periodo contable"));

	    if (!"A".equals(
	            periodo.getEstadoCoper())) {

	        throw new BusinessException(
	                "Periodo contable cerrado");
	    }
	}
    
}