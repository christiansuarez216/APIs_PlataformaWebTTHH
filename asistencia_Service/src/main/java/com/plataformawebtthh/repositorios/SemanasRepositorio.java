/**
 * 
 */
package com.plataformawebtthh.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;

import com.plataformawebtthh.common.modelos.jpa.GeDiaSemana;
import com.plataformawebtthh.common.modelos.jpa.GeDiaSemanaPK;

/**
 * 
 */
public interface SemanasRepositorio extends JpaRepository<GeDiaSemana, GeDiaSemanaPK> {

}
