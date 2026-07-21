/**
 * 
 */
package com.plataformawebtthh.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.RhMotivoAusent;
import com.plataformawebtthh.common.modelos.jpa.RhMotivoAusentPK;

/**
 * 
 */
@Repository
public interface MotivoAusentismoRepositorio extends JpaRepository<RhMotivoAusent, RhMotivoAusentPK> {

}
