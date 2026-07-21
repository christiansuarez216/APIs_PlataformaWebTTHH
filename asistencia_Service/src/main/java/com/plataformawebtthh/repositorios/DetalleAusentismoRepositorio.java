/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.RhDetallAusent;
import com.plataformawebtthh.common.modelos.jpa.RhDetallAusentPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

@Repository
public interface DetalleAusentismoRepositorio extends JpaRepository<RhDetallAusent, RhDetallAusentPK>, RepositorioSecuencias<RhDetallAusent, RhDetallAusentPK> {

    // Buscar detalles por el ID de la cabecera
    List<RhDetallAusent> findByIdRhaus(Long idRhaus);
    
    // Buscar detalles que no han sido pagados aún
    List<RhDetallAusent> findByEsPagadoRhdauFalse();
    
    @Query("SELECT d FROM RhDetallAusent d " +
            "WHERE d.idRhaus = :idRhaus " +
            "AND d.id.fechaHasta = :fechaEterna")
     List<RhDetallAusent> findByAusentismoId(@Param("idRhaus") Long idRhaus, 
                                             @Param("fechaEterna") Timestamp fechaEterna);
    
    @Query("SELECT a FROM RhDetallAusent a " + "WHERE a.id.idRhdau = :idRhdau " + "AND a.id.idSicom = :idSicom "
			+ "AND a.id.fechaHasta = :fechaEterna")
	Optional<RhDetallAusent> findActivaEspecifica(@Param("idRhdau") Long idRhaus, @Param("idSicom") Integer idSicom,
			@Param("fechaEterna") Timestamp fechaEterna);
    
    boolean existsByIdRhausAndId_FechaHasta(Long idRhaus, Timestamp fechaHasta);
}
