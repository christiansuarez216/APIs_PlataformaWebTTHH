/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmplPK;
import com.plataformawebtthh.dto.request.ResultadoEmpleadoNominaDTO;

/**
 * 
 */
@Service
public class NoDetaRolEmplGenerator {

	public NoDetaRolEmpl generar(ResultadoEmpleadoNominaDTO resultado, NoCabeceraRol cabecera, Long idNodre,
			String usuario, Timestamp ahora) {
		
		GeContacto empleado = resultado.getEmpleado();

		return NoDetaRolEmpl.builder()

				.id(NoDetaRolEmplPK.builder().idNodre(idNodre).idSicom(empleado.getId().getIdSicom())
						.fechaHasta(empleado.getId().getFechaHasta()).build())

				.idGecon(empleado.getId().getIdGecon())

				.idNocro(cabecera.getId().getIdNocro())

				.idSisuc(empleado.getIdSisuc())

				.idRhtco(empleado.getIdRhtco())

				.idRhtem(empleado.getIdRhtem())

				.idRheem(empleado.getIdRheem())

				.idGefpg(empleado.getIdGefpg())

				.idRhseg(empleado.getIdRhseg())

				.totalIngresosNodre(resultado.getTotalIngresos())

				.totalEgresosNodre(resultado.getTotalEgresos())

				.totalNetoNodre(resultado.getTotalNeto())

				.baseIessNodre(resultado.getBaseIess())

				.aporteIessNodre(resultado.getAporteIess())

				.baseRentaNodre(resultado.getBaseRenta())

				.impuestoRentaNodre(resultado.getImpuestoRenta())

				.fondoReservaNodre(resultado.getFondoReserva())

				.decimoTerceroNodre(resultado.getDecimoTercero())

				.decimoCuartoNodre(resultado.getDecimoCuarto())

				.totalProvisionesNodre(resultado.getTotalProvisiones())

				.horasExtraNodre(Optional.ofNullable(resultado.getHorasExtras()).orElse(BigDecimal.ZERO))

				.horasAtrasoNodre(Optional.ofNullable(resultado.getHorasAtraso()).orElse(BigDecimal.ZERO))
				
				.usuCreacion(usuario)
				
				.fechaCreacion(ahora)
				
				.fechaDesde(ahora)

				.build();
	}

}
