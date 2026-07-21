package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolRubr;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolRubrPK;
import com.plataformawebtthh.dto.request.ResultadoEmpleadoNominaDTO;
import com.plataformawebtthh.dto.request.RubroCalculadoDTO;
import com.plataformawebtthh.repositorios.GeContactoNominaRepository;
import com.plataformawebtthh.repositorios.NoCabeceraRolRepository;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.repositorios.NoDetaRolRubrRepository;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional
public class NoDetaRolRubrGenerator {
	private final NoDetaRolRubrRepository nodrrRepository;
	public List<NoDetaRolRubr> generar(ResultadoEmpleadoNominaDTO resultado, NoDetaRolEmpl nodre, String usuario, Timestamp ahora) {
		List<NoDetaRolRubr> items = new ArrayList<>();
		
		for (RubroCalculadoDTO dto : resultado.getRubros()) {
			Long idNodrr =
			        nodrrRepository
			                .getNextSequenceValue(
			                        "seq_no_deta_rol_rubr");
			NoDetaRolRubr rubro = NoDetaRolRubr.builder()
			
					.id(NoDetaRolRubrPK.builder().idNodrr(idNodrr).idSicom(nodre.getId().getIdSicom())
							.fechaHasta(nodre.getId().getFechaHasta()).build())

					.idNodre(nodre.getId().getIdNodre())

					.idSisuc(nodre.getIdSisuc())
					
					.idNorub(dto.getIdRubro())

					.cantidadNodrr(dto.getCantidad())

					.valorNodrr(dto.getValorTotal())

					.tipoMovNodrr(dto.getTipoMovimiento())
					
					.usuCreacion(usuario)
					
					.fechaCreacion(ahora)
					
					.fechaDesde(ahora)

					.build();

			items.add(rubro);

		}
		return items;
	}
}
