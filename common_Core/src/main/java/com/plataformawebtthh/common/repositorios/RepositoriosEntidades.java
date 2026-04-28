package com.plataformawebtthh.common.repositorios;

import java.io.Serializable;
import java.sql.Timestamp;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.interfaces.Versionable;

import jakarta.transaction.Transactional;
import lombok.extern.slf4j.Slf4j;

@Service
@Slf4j
public class RepositoriosEntidades {
    public static final String FECHA_ETERNA = "2999-12-31 23:59:59";

    @Transactional
    public <T extends Versionable<PK>, PK extends Serializable> void caducarRegistro(
            JpaRepository<T, PK> repository, // Cambiado a ? para aceptar interfaces compuestas
            T entidad, 
            String usuarioEditor) {
        
        Timestamp ahora = new Timestamp(System.currentTimeMillis());
        
        log.info("[HISTORIAL] - Caducando versión anterior de: {}", entidad.getClass().getSimpleName());

        // 1. Borrado físico para liberar la PK compuesta en la DB
        repository.delete(entidad);
        repository.flush(); 

        // 2. Preparar el cierre de la versión
        entidad.setFechaHasta(ahora);
        entidad.setUsuModificacion(usuarioEditor);
        entidad.setFechaModificacion(ahora);

        // 3. Guardar como registro histórico
        repository.save(entidad);
    }

    @Transactional
    public <T extends Versionable<?>, PK extends Serializable> T registrarVersionVigente(
            JpaRepository<T, ?> repository, 
            T nuevaEntidad) {
        
        nuevaEntidad.setFechaHasta(Timestamp.valueOf(FECHA_ETERNA));
        nuevaEntidad.setFechaDesde(new Timestamp(System.currentTimeMillis()));
        
        return repository.save(nuevaEntidad);
    }
}