package com.plataformawebtthh.common.excepciones;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

/**
 * Excepción unificada para el ecosistema TTHH.
 * Maneja búsquedas fallidas por ID, Atributos de Negocio y Versiones Históricas.
 */
@ResponseStatus(HttpStatus.NOT_FOUND)
public class ResourceNotFoundException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    // 1. Constructor genérico para mensajes directos
    public ResourceNotFoundException(String mensaje) {
        super(mensaje);
    }

    /**
     * 2. Constructor para búsquedas estándar por campo.
     * Ej: "Empleado no encontrado con CEDULA: '0999999999'"
     */
    public ResourceNotFoundException(String recurso, String campo, Object valor) {
        super(String.format("%s no encontrado con %s: '%s'", recurso, campo, valor));
    }

    /**
     * 3. Constructor específico para el Modelo Histórico (Vigencia 2999).
     * Úsalo cuando el registro existe en el historial pero ya no está activo.
     * Ej: throw new ResourceNotFoundException("Contrato", "010203");
     */
    public ResourceNotFoundException(String recurso, String identificadorNegocio) {
        super(String.format("No existe una versión VIGENTE de %s para el identificador: '%s'. " + 
                            "Es posible que el registro esté histórico o inactivado.", 
                            recurso, identificadorNegocio));
    }
}