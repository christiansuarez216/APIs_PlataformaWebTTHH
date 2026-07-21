/**
 * 
 */
package com.plataformawebtthh.common.modelos.emunerados;

/**
 * 
 */
public enum EstadoContableEnum {

    P("PENDIENTE"),
    C("CONTABILIZADO"),
    R("REVERSADO");

    private final String descripcion;

    EstadoContableEnum(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getDescripcion() {
        return descripcion;
    }
}