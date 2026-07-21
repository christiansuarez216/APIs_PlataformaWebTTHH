/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.List;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PostNominaService {

	private final List<PostNominaProcessorImpl> processors;

	public void ejecutar(NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		for (PostNominaProcessorImpl processor : processors) {

			try {

				processor.ejecutar(rol, usuario, fechaEjecucion);

			} catch (Exception e) {
				throw e;
			}
		}
	}
}
