/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.NoVariableFormula;
import com.plataformawebtthh.common.modelos.jpa.NoVariableFormulaPK;

@Repository
public interface NoVariableFormulaRepository
        extends JpaRepository<
                NoVariableFormula,
                NoVariableFormulaPK> {

    Optional<NoVariableFormula>
            findByCodigoNovafAndIdIdSicomAndIdFechaHasta(
                    String codigoNovaf,
                    Integer idSicom,
                    Timestamp fechaHasta);
    
    boolean existsByCodigoNovaf(String codigoNovaf);

}
