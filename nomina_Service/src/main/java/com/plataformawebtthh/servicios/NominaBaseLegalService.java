/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.dto.request.RubroCalculadoDTO;
import com.plataformawebtthh.servicios.impl.NominaBaseLegalServiceImpl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

/**
 * 
 */
@Service
@RequiredArgsConstructor
@Transactional
public class NominaBaseLegalService implements NominaBaseLegalServiceImpl {

	@Override
	public BigDecimal calcularBaseIess(List<RubroCalculadoDTO> rubros) {
		
		    return rubros.stream()

            .filter(r ->
                    Boolean.TRUE.equals(
                            r.getAplicaIess()))

            .map(RubroCalculadoDTO::getValorTotal)

            .reduce(
                    BigDecimal.ZERO,
                    BigDecimal::add);

	}

	@Override
	public BigDecimal calcularAporteIess(
	        List<RubroCalculadoDTO> rubros) {

	    return rubros.stream()

	            .filter(r ->
	                    "IESS".equals(
	                            r.getCodigo()))

	            .map(RubroCalculadoDTO::getValorTotal)

	            .findFirst()

	            .orElse(BigDecimal.ZERO);
	}
	

	@Override
	public BigDecimal calcularBaseRenta(
	        List<RubroCalculadoDTO> rubros) {

	    return rubros.stream()

	            .filter(r ->
	                    Boolean.TRUE.equals(
	                            r.getAplicaRenta()))

	            .map(RubroCalculadoDTO::getValorTotal)

	            .reduce(
	                    BigDecimal.ZERO,
	                    BigDecimal::add);
	}

	@Override
	public BigDecimal calcularImpuestoRenta(
	        List<RubroCalculadoDTO> rubros) {

	    return rubros.stream()

	            .filter(r ->
	                    "RENTA".equals(
	                            r.getCodigo()))

	            .map(RubroCalculadoDTO::getValorTotal)

	            .findFirst()

	            .orElse(BigDecimal.ZERO);
	}

	@Override
	public BigDecimal calcularProvisiones(
	        List<RubroCalculadoDTO> rubros) {

	    return rubros.stream()

	            .filter(r ->
	                    Boolean.TRUE.equals(
	                            r.getEsProvision()))

	            .map(RubroCalculadoDTO::getValorTotal)

	            .reduce(
	                    BigDecimal.ZERO,
	                    BigDecimal::add);
	}

}
