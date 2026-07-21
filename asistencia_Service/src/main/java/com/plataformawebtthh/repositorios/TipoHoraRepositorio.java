/**
 * 
 */
package com.plataformawebtthh.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.AsTipoHora;
import com.plataformawebtthh.common.modelos.jpa.AsTipoHoraPK;

/**
 * 
 */
@Repository
public interface TipoHoraRepositorio extends JpaRepository<AsTipoHora, AsTipoHoraPK> {
}
