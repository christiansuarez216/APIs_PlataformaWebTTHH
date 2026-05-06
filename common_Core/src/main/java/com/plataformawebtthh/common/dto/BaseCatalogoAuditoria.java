package com.plataformawebtthh.common.dto;

import jakarta.persistence.PrePersist;
import jakarta.persistence.PreUpdate;
import java.sql.Timestamp;
import java.time.LocalDateTime;

public abstract class BaseCatalogoAuditoria extends BaseCatalogo {

    @PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        if (this.usuCreacion == null) this.usuCreacion = "SYS_ADMIN"; 
    }

    @PreUpdate
    protected void onUpdate() {
        this.fechaModificacion = Timestamp.valueOf(LocalDateTime.now());
        if (this.usuModificacion == null) this.usuModificacion = "SYS_EDITOR";
    }
}