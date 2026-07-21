package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.AsCabPerfHora;
import com.plataformawebtthh.common.modelos.jpa.AsCabPerfHoraPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

@Repository
public interface PerfilHorariosRepositorio extends JpaRepository<AsCabPerfHora, AsCabPerfHoraPK>, RepositorioSecuencias<AsCabPerfHora, AsCabPerfHoraPK> {
	// Búsqueda por compañía y sucursal (para filtrar perfiles en tu interfaz)
    @Query("SELECT c FROM AsCabPerfHora c WHERE c.id.idSicom = :idSicom AND c.idSisuc = :idSisuc")
    List<AsCabPerfHora> findBySicomAndSisuc(Integer idSicom, Integer idSisuc);
    
    // Método para obtener un perfil activo (por ejemplo, buscando por fecha eterna)
    @Query("SELECT c FROM AsCabPerfHora c WHERE c.id.idAscph = :idAscph AND c.id.fechaHasta = :fechaEterna")
    AsCabPerfHora findActiveById(Integer idAscph, Timestamp fechaEterna);
    
    @Query("SELECT DISTINCT c FROM AsCabPerfHora c " +
    	       "WHERE c.id.idSicom = :idSicom " +
    	       "AND c.id.fechaHasta = :fechaEterna")
    List<AsCabPerfHora> findAllVigentes(Integer idSicom, Timestamp fechaEterna);
}
