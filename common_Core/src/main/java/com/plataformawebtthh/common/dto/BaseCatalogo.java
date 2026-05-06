package com.plataformawebtthh.common.dto;

import jakarta.persistence.Column;
import jakarta.persistence.MappedSuperclass;
import lombok.Getter;
import lombok.Setter;
import java.io.Serializable;
import java.sql.Timestamp; // Cambiamos a Timestamp

@Getter
@Setter
@MappedSuperclass
public abstract class BaseCatalogo implements Serializable {

    private static final long serialVersionUID = 1L;

    @Column(name = "id_sicom", nullable = false, insertable = false, updatable = false)
    private Integer idSicom;

    @Column(name = "id_sisuc", nullable = false, insertable = false, updatable = false)
    private Integer idSisuc;

    @Column(name = "usu_creacion", nullable = false, insertable = false, updatable = false, length = 50)
    protected String usuCreacion;

    @Column(name = "fecha_creacion", nullable = false, insertable = false, updatable = false)
    protected Timestamp fechaCreacion; // Ahora es compatible con Versionable

    @Column(name = "usu_modificacion", length = 50, insertable = false, updatable = false)
    protected String usuModificacion;

    @Column(name = "fecha_modificacion", insertable = false, updatable = false)
    protected Timestamp fechaModificacion;

    @Column(name = "fecha_desde", insertable = false, updatable = false)
    protected Timestamp fechaDesde;

    @Column(name = "fecha_hasta", insertable = false, updatable = false)
    protected Timestamp fechaHasta;
}