/**
 * 
 */
package com.plataformawebtthh.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;

import com.plataformawebtthh.common.modelos.jpa.AsDetHoraPerf;
import com.plataformawebtthh.common.modelos.jpa.AsDetHoraPerfPK;

/**
 * 
 */
public interface DetalleHoraPerfilRepositorio extends JpaRepository<AsDetHoraPerf, AsDetHoraPerfPK> {

}
