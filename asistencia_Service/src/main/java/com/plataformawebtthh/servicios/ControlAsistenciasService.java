/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.AsAsistencia;
import com.plataformawebtthh.common.modelos.jpa.AsAsistenciaPK;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.ControlAsistenciasRepositorio;
import com.plataformawebtthh.servicios.impl.ControlAsistenciaServiceImpl;

import jakarta.transaction.Transactional;

/**
 * 
 */
@Service
public class ControlAsistenciasService implements ControlAsistenciaServiceImpl {
	@Autowired
    private ControlAsistenciasRepositorio asistenciaRepo;
	
	@Autowired
    private RepositoriosEntidades repositoriosEntidades;
	
	public List<AsAsistencia> listaAsistencia (Integer idSicom, LocalDate inicio, LocalDate fin){
		return asistenciaRepo.findMarcacionesVigentesDashboard(idSicom, inicio, fin, CoreUtils.FECHA_MAXIMA);
	}
	
	/**
     * Procesa de forma unificada la persistencia (Upsert) de una marcación usando SCD Tipo 2.
     * Si el registro existe (Modificación), caduca la versión previa manteniendo el idAsasi original.
     * Si no existe (Inserción), genera un nuevo idAsasi mediante la secuencia de la base de datos.
     */
    @Transactional
    public ApiResponse<AsAsistencia> guardarOModificarAsistencia(AsAsistencia datos, String usuario) {
        if (datos.getId() == null) {
            throw new IllegalArgumentException("La estructura de la clave primaria (PK) es obligatoria.");
        }

        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        Integer idAsasi = datos.getId().getIdAsasi() != null ? datos.getId().getIdAsasi().intValue() : 0;
        Integer idSicom = datos.getId().getIdSicom();

        // 1. Intentar localizar una versión activa existente (solo si el ID de negocio es válido)
        Optional<AsAsistencia> registroVigenteOpt = Optional.empty();
        if (idAsasi > 0) {
            registroVigenteOpt = asistenciaRepo.findActivaEspecifica(idAsasi, idSicom, CoreUtils.FECHA_MAXIMA);
        }

        // 2. Orquestación lógica basada en la existencia del registro activo
        if (registroVigenteOpt.isPresent()) {
            // =========================================================================
            // CASO A: MODIFICACIÓN CON HISTÓRICO (SCD TIPO 2)
            // =========================================================================
            AsAsistencia registroVigente = registroVigenteOpt.get();

            // Caducamos físicamente la versión eterna previa usando tu método genérico (delete + flush)
            repositoriosEntidades.caducarRegistro(asistenciaRepo, registroVigente, usuario);

            // IMPORTANTE: Mantenemos el 'idAsasi' original del registro que estamos editando
            AsAsistenciaPK pk = new AsAsistenciaPK();
            pk.setIdAsasi(idAsasi.longValue()); 
            pk.setIdSicom(idSicom);
            pk.setFechaHasta(CoreUtils.FECHA_MAXIMA);

            // Construimos la nueva versión activa con los datos corregidos del Front
            AsAsistencia nuevaVersionActiva = AsAsistencia.builder()
                    .id(pk)
                    .idSisuc(datos.getIdSisuc())
                    .idGecon(datos.getIdGecon())
                    .idAstas(datos.getIdAstas())
                    .idAscph(datos.getIdAscph())
                    .fechaAsasi(datos.getFechaAsasi())
                    .horaAsasi(datos.getHoraAsasi())
                    .latitudAsasi(datos.getLatitudAsasi())
                    .longitudAsasi(datos.getLongitudAsasi())
                    .idDispositivo(datos.getIdDispositivo())
                    .ipMarcaAsasi(datos.getIpMarcaAsasi())
                    .esProcesadaAsasi(datos.getEsProcesadaAsasi() != null ? datos.getEsProcesadaAsasi() : false)
                    .observacionAsasi(datos.getObservacionAsasi())
                    .usuCreacion(registroVigente.getUsuCreacion()) // Preserva auditoría inicial
                    .fechaCreacion(registroVigente.getFechaCreacion()) 
                    .usuModificacion(usuario)
                    .fechaModificacion(ahora)
                    .build();

            // Insertamos la nueva versión usando tu método genérico de vigencia eterna
            return ApiResponse.success(repositoriosEntidades.registrarVersionVigente(asistenciaRepo, nuevaVersionActiva), "ok");
            
        } else {
            // =========================================================================
            // CASO B: REGISTRO COMPLETAMENTE NUEVO (INSERCIÓN)
            // =========================================================================
            // Si el ID viene vacío, nulo o en cero, es responsabilidad del sistema pedir el siguiente de la secuencia
            if (idAsasi == 0) {
                Long nuevoId = asistenciaRepo.getNextSequenceValue("seq_as_asistencia").longValue();
                datos.getId().setIdAsasi(nuevoId);
            }
            
            datos.getId().setFechaHasta(CoreUtils.FECHA_MAXIMA);
            datos.setUsuCreacion(usuario);
            datos.setFechaCreacion(ahora);
            
            if (datos.getEsProcesadaAsasi() == null) {
                datos.setEsProcesadaAsasi(false);
            }

            // Guardamos directo clavando la FECHA_ETERNA mediante tu método genérico
            return ApiResponse.success(repositoriosEntidades.registrarVersionVigente(asistenciaRepo, datos), "ok");
        }
    }
    
    @Transactional
    public void eliminarAsistencias(AsAsistenciaPK idOriginal, String usuario) {
        // Localizar la versión activa actual
        AsAsistencia registroVigente = asistenciaRepo.findActivaEspecifica(idOriginal.getIdAsasi().intValue(), idOriginal.getIdSicom(), CoreUtils.FECHA_MAXIMA)
                .orElseThrow(() -> new RuntimeException("El registro seleccionado ya se encuentra inactivo."));

        // Tu método genérico se encarga de eliminar la fila eterna y persistirla cerrada con 'fecha_hasta = ahora'
        repositoriosEntidades.caducarRegistro(asistenciaRepo, registroVigente, usuario);
    }
}
