/**
 * 
 */
package com.plataformawebtthh.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;

import com.plataformawebtthh.common.modelos.jpa.AsDetaDiaPerf;
import com.plataformawebtthh.common.modelos.jpa.AsDetaDiaPerfPK;

/**
 * 
 */
public interface DetalleDiaPerfilRepositorio extends JpaRepository<AsDetaDiaPerf, AsDetaDiaPerfPK> {

}
