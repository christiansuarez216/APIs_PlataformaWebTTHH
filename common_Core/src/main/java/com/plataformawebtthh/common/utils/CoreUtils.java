package com.plataformawebtthh.common.utils;

import com.plataformawebtthh.common.excepciones.BusinessException;
import org.springframework.stereotype.Component;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class CoreUtils {

	/**
	 * Mapea los nombres de perfiles a niveles numéricos para facilitar la comparación.
	 */
	private static int obtenerNivel(String nombreRol) {
	    if (nombreRol == null) return 0;
	    
	    switch (nombreRol.toUpperCase().trim()) {
	        case "ADMIN":      return 4;
	        case "JEFE_TTHH":  return 3;
	        case "EMP_TTHH":   return 2;
	        case "USER":       return 1;
	        default:           return 0; // Sin nivel o rol desconocido
	    }
	}
	
	public static void validarJerarquiaRoles(String rolLogueado, String rolADarDeAlta) {
	    // 1. Definimos los niveles de poder (A mayor número, más poder)
	    int nivelOperador = obtenerNivel(rolLogueado);
	    int nivelObjetivo = obtenerNivel(rolADarDeAlta);

	    // 2. REGLA DE ORO: El operador solo puede crear/editar roles que estén 
	    // EXACTAMENTE un nivel por debajo de él.
	    // (O puedes cambiar a 'nivelOperador > nivelObjetivo' si quieres total libertad hacia abajo)
	    boolean esValido = (nivelOperador - 1 == nivelObjetivo);

	    if (!esValido) {
	        log.error("Fallo de seguridad: Usuario con rol {} intentó gestionar rol {}", rolLogueado, rolADarDeAlta);
	        throw new BusinessException("Restricción de Perfil: Un " + rolLogueado + 
	                                   " no tiene autoridad para gestionar el nivel " + rolADarDeAlta);
	    }
	}
}
