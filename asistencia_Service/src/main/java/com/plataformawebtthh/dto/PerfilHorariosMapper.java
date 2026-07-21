package com.plataformawebtthh.dto;

import java.sql.Timestamp;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.plataformawebtthh.common.modelos.jpa.*;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.PerfilHorariosRepositorio; // Repositorio con acceso a secuencias
import com.plataformawebtthh.repositorios.SemanasRepositorio;
import com.plataformawebtthh.repositorios.TipoHoraRepositorio;

@Component
public class PerfilHorariosMapper {

    @Autowired private TipoHoraRepositorio tipoHoraRepositorio;
    @Autowired private SemanasRepositorio semanaRepositorio;
    @Autowired private PerfilHorariosRepositorio perfilRepositorio;

    public AsCabPerfHora toEntity(PerfilHorarioDTO dto, String usuario, Timestamp ahora) {
        // 1. Maestro
        AsCabPerfHoraPK pk = new AsCabPerfHoraPK(dto.getIdAscph(), dto.getIdSicom(), CoreUtils.FECHA_MAXIMA);
        
        AsCabPerfHora entidad = AsCabPerfHora.builder()
                .id(pk)
                .idSisuc(dto.getIdSisuc())
                .nombreAscph(dto.getNombreJornada())
                .generaHorasExtraAscph(dto.getGeneraHorasExtra())
                .pagaNocturnidadAscph(dto.getPagaNocturnidad())
                .minutosMinimoExtraAscph(dto.getMinutosMinimoExtra())
                .usuCreacion(usuario)
                .fechaCreacion(ahora)
                .fechaDesde(ahora)
                .build();

        // 2. Detalles Horas
        if (dto.getIntervalos() != null) {
            for (IntervaloDTO i : dto.getIntervalos()) {
                Long idD = (i.getIdAsdhp() != null) ? i.getIdAsdhp().longValue() 
                           : perfilRepositorio.getNextSequenceValue("seq_as_det_hora_perf").longValue();
                
                AsDetHoraPerf det = AsDetHoraPerf.builder()
                        .id(new AsDetHoraPerfPK(idD, dto.getIdSicom(), CoreUtils.FECHA_MAXIMA))
                        .asCabPerfHora(entidad)
                        .idAscph(entidad.getId().getIdAscph())
                        .asTipoHora(tipoHoraRepositorio.findById(new AsTipoHoraPK(i.getIdTipoHora(), dto.getIdSicom(), CoreUtils.FECHA_MAXIMA)).orElse(null))
                        .idAstho(i.getIdTipoHora())
                        .horaIniciaAsdhp(java.time.LocalTime.parse(i.getHoraInicia()))
                        .horaFinalAsdhp(java.time.LocalTime.parse(i.getHoraFinal()))
                        .prioridadAsdhp(i.getPrioridad())
                        .idSisuc(dto.getIdSisuc())
                        .usuCreacion(usuario) // Auditoría hijo
                        .fechaCreacion(ahora)
                        .fechaDesde(ahora)
                        .build();
                entidad.addAsDetHoraPerf(det);
            }
        }

        // 3. Detalles Días
        if (dto.getDiasLaborales() != null) {
            for (DiaLaboralDTO d : dto.getDiasLaborales()) {
                Long idDia = (d.getIdAsddp() != null) ? d.getIdAsddp().longValue() 
                             : perfilRepositorio.getNextSequenceValue("seq_as_deta_dia_perf").longValue();

                AsDetaDiaPerf dia = AsDetaDiaPerf.builder()
                        .id(new AsDetaDiaPerfPK(idDia.intValue(), dto.getIdSicom(), CoreUtils.FECHA_MAXIMA))
                        .asCabPerfHora(entidad)
                        .idAscph(entidad.getId().getIdAscph())
                        .geDiaSemana(semanaRepositorio.findById(new GeDiaSemanaPK(d.getIdGedse(), dto.getIdSicom(), CoreUtils.FECHA_MAXIMA)).orElse(null))
                        .idGedse(d.getIdGedse())
                        .esDiaLaboralAsddp(d.getEsLaboral())
                        .aplicaRecargoNoctAsddp(d.getAplicaRecargoNocturno())
                        .idSisuc(dto.getIdSisuc())
                        .usuCreacion(usuario) // Auditoría hijo
                        .fechaCreacion(ahora)
                        .fechaDesde(ahora)
                        .build();
                entidad.addAsDetaDiaPerf(dia);
            }
        }
        return entidad;
    }

    public PerfilHorarioDTO toDto(AsCabPerfHora entity) {
        return PerfilHorarioDTO.builder()
            .idAscph(entity.getId().getIdAscph())
            .idSicom(entity.getId().getIdSicom())
            .idSisuc(entity.getIdSisuc())
            .nombreJornada(entity.getNombreAscph())
            .generaHorasExtra(entity.getGeneraHorasExtraAscph())
            .pagaNocturnidad(entity.getPagaNocturnidadAscph())
            .minutosMinimoExtra(entity.getMinutosMinimoExtraAscph())
            .intervalos(entity.getAsDetHoraPerfs().stream().map(d -> IntervaloDTO.builder()
                .idAsdhp(d.getId().getIdAsdhp().intValue())
                .idCabPerfilHora(entity.getId().getIdAscph())
                .idTipoHora(d.getAsTipoHora() != null ? d.getAsTipoHora().getId().getIdAstho() : null)
                .nombreTipoHora(d.getAsTipoHora().getNombreAstho())
                .horaInicia(d.getHoraIniciaAsdhp().toString())
                .horaFinal(d.getHoraFinalAsdhp().toString())
                .prioridad(d.getPrioridadAsdhp())
                .build()).collect(Collectors.toList()))
            .diasLaborales(entity.getAsDetaDiaPerfs().stream().map(d -> DiaLaboralDTO.builder()
                .idAsddp(d.getId().getIdAsddp().intValue())
                .idGedse(d.getGeDiaSemana().getId().getIdGedse())
                .nombreDia(d.getGeDiaSemana().getNombreGedse())
                .esLaboral(d.getEsDiaLaboralAsddp())
                .aplicaRecargoNocturno(d.getAplicaRecargoNoctAsddp())
                .build()).collect(Collectors.toList()))
            .build();
    }
}