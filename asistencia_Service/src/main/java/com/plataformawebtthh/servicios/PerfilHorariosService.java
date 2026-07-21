/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.AsCabPerfHora;
import com.plataformawebtthh.common.modelos.jpa.AsCabPerfHoraPK;
import com.plataformawebtthh.common.modelos.jpa.AsDetHoraPerf;
import com.plataformawebtthh.common.modelos.jpa.AsDetaDiaPerf;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.PerfilHorarioDTO;
import com.plataformawebtthh.dto.PerfilHorariosMapper;
import com.plataformawebtthh.repositorios.PerfilHorariosRepositorio;
import com.plataformawebtthh.servicios.impl.PerfilHorariosServiceImpl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;

/**
 * 
 */
@Service
public class PerfilHorariosService implements PerfilHorariosServiceImpl {
	@Autowired
    private PerfilHorariosRepositorio repository;

    @Autowired
    private PerfilHorariosMapper mapper;

    @Autowired
    private RepositoriosEntidades repositoriosEntidades;
    
    @PersistenceContext
    private EntityManager entityManager;

    @Transactional
    public ApiResponse<AsCabPerfHora> guardarPerfil(PerfilHorarioDTO dto, String usuario) {
        Timestamp ahora = new Timestamp(System.currentTimeMillis());
        boolean esActualizacion = (dto.getIdAscph() != null && dto.getIdAscph() > 0);

        if (esActualizacion) {
            // 1. Caducidad masiva (SCD Tipo 2)
            // Caducamos hijos y padre usando nuestra función genérica centralizada
            repositoriosEntidades.caducarMasivo(AsDetHoraPerf.class, "idAscph", dto.getIdAscph(), usuario);
            repositoriosEntidades.caducarMasivo(AsDetaDiaPerf.class, "idAscph", dto.getIdAscph(), usuario);
            repositoriosEntidades.caducarMasivo(AsCabPerfHora.class, "id.idAscph", dto.getIdAscph(), usuario);
            
            // 2. Limpieza de sesión para evitar conflictos de "Unexpected row count"
            entityManager.flush();
            entityManager.clear();
        } else {
            // Asignar ID nuevo para una creación desde cero
            dto.setIdAscph(repository.getNextSequenceValue("seq_as_cab_perf_hora").intValue());
        }

        // 3. Mapeo: Genera la nueva versión (Nuevos IDs para hijos asegurados en Mapper)
        AsCabPerfHora nuevaEntidad = mapper.toEntity(dto, usuario, ahora);
        
        // 4. Registro: La versión vigente se registra como un nuevo bloque de registros
        repositoriosEntidades.registrarVersionVigente(repository, nuevaEntidad);
        
        return ApiResponse.success(null, esActualizacion ? "Perfil actualizado con éxito" : "Perfil guardado con éxito");
    }

    /**
     * Consulta un perfil específico
     */
    @Transactional
    public AsCabPerfHora obtenerPerfilVigente(Integer idAscph, Integer idSicom) {
        AsCabPerfHoraPK pk = new AsCabPerfHoraPK(idAscph, idSicom, CoreUtils.FECHA_MAXIMA);
        return repository.findById(pk).orElse(null);
    }
    
    // LISTAR: Retorna todos los activos
    @Transactional
    public List<PerfilHorarioDTO> listarPerfilesVigentes(Integer idSicom) {
        List<AsCabPerfHora> entidades = repository.findAllVigentes(idSicom, CoreUtils.FECHA_MAXIMA);
        
        // Transformamos la lista de entidades a lista de DTOs, rompiendo la recursividad
        return entidades.stream()
                        .map(mapper::toDto)
                        .collect(Collectors.toList());
    }

    // ELIMINAR: Cierre lógico de vigencia
    @Transactional
    public void eliminarPerfil(Integer idAscph, Integer idSicom, String usuario) {
        // Caducidad masiva (usa la función genérica que creamos antes)
        repositoriosEntidades.caducarMasivo(AsDetHoraPerf.class, "idAscph", idAscph, usuario);
        repositoriosEntidades.caducarMasivo(AsDetaDiaPerf.class, "idAscph", idAscph, usuario);
        repositoriosEntidades.caducarMasivo(AsCabPerfHora.class, "id.idAscph", idAscph, usuario);
        
        entityManager.flush();
        entityManager.clear();
    }

    @Transactional
    public void eliminarDetalle(String tipo, Integer idDetalle, Integer idSicom, String usuario) {
        // Caducidad específica para un detalle sin afectar al padre
        if ("HORA".equals(tipo)) {
            repositoriosEntidades.caducarMasivo(AsDetHoraPerf.class, "id.idAsdhp", idDetalle, usuario);
        } else if ("DIA".equals(tipo)) {
            repositoriosEntidades.caducarMasivo(AsDetaDiaPerf.class, "id.idAsddp", idDetalle, usuario);
        }
        entityManager.flush();
        entityManager.clear();
    }
}