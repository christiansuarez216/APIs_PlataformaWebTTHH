package com.plataformawebtthh.common.interfaces;

import java.sql.Timestamp;

public interface Versionable<PK> {
	PK getId();
    void setFechaHasta(Timestamp fecha);
    void setFechaDesde(Timestamp fecha);
    void setUsuModificacion(String usuario);
    void setFechaModificacion(Timestamp fecha);
    
    Timestamp getFechaCreacion();
    String getUsuCreacion();
}
