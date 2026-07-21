/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.sql.Timestamp;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;

/**
 * 
 */
public interface NominaContabilidadServiceImpl {
	void generarComprobante(
            NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion);
}
