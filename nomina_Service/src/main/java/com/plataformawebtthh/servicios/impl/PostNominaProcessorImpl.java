/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.sql.Timestamp;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;

/**
 * 
 */
public interface PostNominaProcessorImpl {

	void ejecutar(
            NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion);

}
