package com.plataformawebtthh.common.repositorios;

import java.io.Serializable;
import java.sql.Timestamp;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import lombok.extern.slf4j.Slf4j;

@Service
@Slf4j
public class RepositoriosEntidades {
	@PersistenceContext
    private EntityManager entityManager;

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
        
        nuevaEntidad.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        nuevaEntidad.setFechaDesde(new Timestamp(System.currentTimeMillis()));
        
        return repository.save(nuevaEntidad);
    }
    
    @Transactional
    public <T> void caducarMasivo(Class<T> entidadClass, String idCampo, Object idValor, String usuario) {
        Timestamp ahora = new Timestamp(System.currentTimeMillis());
        
        // Usamos UPDATE masivo directo a BD para evitar el ciclo de vida de entidades de Hibernate
        String jpql = "UPDATE " + entidadClass.getSimpleName() + " e " +
                      "SET e.id.fechaHasta = :ahora, " +
                      "    e.usuModificacion = :usuario, " +
                      "    e.fechaModificacion = :ahora " +
                      "WHERE e." + idCampo + " = :idValor " +
                      "AND e.id.fechaHasta = :fechaEterna";

        entityManager.createQuery(jpql)
                .setParameter("ahora", ahora)
                .setParameter("usuario", usuario)
                .setParameter("idValor", idValor)
                .setParameter("fechaEterna", CoreUtils.FECHA_MAXIMA)
                .executeUpdate();
    }
}