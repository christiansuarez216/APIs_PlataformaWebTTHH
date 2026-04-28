package com.plataformawebtthh.common.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.NoRepositoryBean;
import java.io.Serializable;

@NoRepositoryBean
public interface RepositorioSecuencias<T, ID extends Serializable> extends JpaRepository<T, ID> {

    // Método genérico para obtener el siguiente valor de una secuencia
    @Query(value = "SELECT nextval(:seqName)", nativeQuery = true)
    Long getNextSequenceValue(String seqName);

    // Aquí podrías añadir métodos genéricos de búsqueda por "activo" 
    // si logras estandarizar los nombres de los campos en las entidades.
}