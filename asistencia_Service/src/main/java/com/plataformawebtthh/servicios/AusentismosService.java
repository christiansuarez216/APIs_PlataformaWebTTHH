/**
 *
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismoPK;
import com.plataformawebtthh.common.modelos.jpa.RhDetallAusent;
import com.plataformawebtthh.common.modelos.jpa.RhDetallAusentPK;
import com.plataformawebtthh.common.modelos.jpa.RhMotivoAusent;
import com.plataformawebtthh.common.modelos.jpa.RhMotivoAusentPK;
import com.plataformawebtthh.common.repositorios.RepositoriosEmpleados;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.AusentismoDTO;
import com.plataformawebtthh.dto.DetalleAusentismoDTO;
import com.plataformawebtthh.repositorios.AusentismoRepositorio;
import com.plataformawebtthh.repositorios.DetalleAusentismoRepositorio;
import com.plataformawebtthh.repositorios.MotivoAusentismoRepositorio;
import com.plataformawebtthh.servicios.impl.AusentismosServiceImpl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;

@Service
public class AusentismosService implements AusentismosServiceImpl {

    @Autowired
    private AusentismoRepositorio repository;

    @Autowired
    private DetalleAusentismoRepositorio repositoryDetalle;

    @Autowired
    private RepositoriosEmpleados geContactoRepository;

    @Autowired
    private RepositoriosEntidades repositoriosEntidades;
    
    @Autowired
    private MotivoAusentismoRepositorio motivoRepository;

    @PersistenceContext
    private EntityManager entityManager;

    private static final Integer ID_MOTIVO_VACACIONES = 5;

    @Transactional
    public ApiResponse<RhAusentismo> guardarAusentismo(AusentismoDTO dto, String usuario) {
    	RhMotivoAusentPK pkMotivoAusentismo = new RhMotivoAusentPK();
        Timestamp ahora = new Timestamp(System.currentTimeMillis());
        boolean esActualizacion = dto.getIdRhaus() != null && dto.getIdRhaus() > 0;
        
        pkMotivoAusentismo.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        pkMotivoAusentismo.setIdRhmau(dto.getIdRhmau());
        pkMotivoAusentismo.setIdSicom(dto.getIdSicom());
        
        RhMotivoAusent motivo = motivoRepository.findById(pkMotivoAusentismo)
                .orElseThrow(() -> new RuntimeException("Motivo no encontrado"));
        
        if (motivo.getRequiereAdjuntoRhmau() && (dto.getDocumentoRhaus() == null || dto.getDocumentoRhaus().isEmpty())) {
            throw new RuntimeException("Este motivo (" + motivo.getNombreRhmau() + ") requiere obligatoriamente un documento adjunto.");
        }

        if (esActualizacion) {
            // 1. Caducar MASIVO por ID (sin cargar el objeto viejo)
            repositoriosEntidades.caducarMasivo(RhDetallAusent.class, "idRhaus", dto.getIdRhaus(), usuario);
            repositoriosEntidades.caducarMasivo(RhAusentismo.class, "id.idRhaus", dto.getIdRhaus(), usuario);
            
            // 2. Limpiar la sesión para que Hibernate no intente comparar nada viejo
            entityManager.flush();
            entityManager.clear();
        } else {
            dto.setIdRhaus(repository.getNextSequenceValue("seq_rh_ausentismo").longValue());
        }

        // 3. Crear nueva versión limpia
        RhAusentismo nuevaVersion = construirEntidad(dto, usuario, ahora);

        // 4. Persistir nueva cabecera
        repositoriosEntidades.registrarVersionVigente(repository, nuevaVersion);

        return ApiResponse.success(nuevaVersion, esActualizacion ? "Actualizado correctamente" : "Guardado correctamente");
    }

    private RhAusentismo construirEntidad(AusentismoDTO dto, String usuario, Timestamp ahora) {
        // 2. Construcción del Padre
        RhAusentismoPK pk = new RhAusentismoPK(dto.getIdRhaus().longValue(), dto.getIdSicom(), CoreUtils.FECHA_MAXIMA);

        RhAusentismo entidad = RhAusentismo.builder()
                .id(pk)
                .idSisuc(dto.getIdSisuc())
                .idGecon(dto.getIdGecon())
                .idRhmau(dto.getIdRhmau())
                .fechaIniciRhaus(java.sql.Date.valueOf(dto.getFechaIniciRhaus()))
                .fechaFinalRhaus(java.sql.Date.valueOf(dto.getFechaFinalRhaus()))
                .horaIniciRhaus(dto.getHoraIniciRhaus())
                .horaFinalRhaus(dto.getHoraFinalRhaus())
                .observacionRhaus(dto.getObservacionRhaus())
                .esDescontado(dto.getEsDescontado())
                .documentoRhaus(dto.getDocumentoRhaus())
                .usuCreacion(usuario)
                .fechaCreacion(ahora)
                .fechaDesde(ahora)
                .estadoRhaus(dto.getEstadoRhaus() != null ? dto.getEstadoRhaus() : "PEN") // Estado por defecto: Pendiente
                .build();

        // 3. Construcción de Hijos
        if (dto.getDetalles() != null) {
            for (DetalleAusentismoDTO d : dto.getDetalles()) {
                Long idDetalleNuevo = (d.getIdRhdau() != null) ? d.getIdRhdau().longValue() 
                        : repositoryDetalle.getNextSequenceValue("seq_rh_detall_ausent").longValue();
                RhDetallAusentPK detPk = new RhDetallAusentPK(idDetalleNuevo, dto.getIdSicom(), CoreUtils.FECHA_MAXIMA);

                RhDetallAusent detalle = RhDetallAusent.builder()
                        .id(detPk)
                        .idSisuc(dto.getIdSisuc())
                        .idRhaus(dto.getIdRhaus())
                        .rhAusentismo(entidad)
                        .idNorub(d.getIdNorub())
                        .cantidadRhdau(d.getCantidadRhdau())
                        .valorRhdau(d.getValorRhdau())
                        .esPagadoRhdau(d.getEsPagadoRhdau())
                        .idNocrp(d.getIdNocrp())
                        .usuCreacion(usuario)
                        .fechaCreacion(ahora) // Usamos el mismo 'ahora' del padre
                        .fechaDesde(ahora)    // Aseguramos fechaDesde para auditoría
                        .build();

                // Usamos el helper de la entidad para sincronizar
                entidad.addRhDetallAusent(detalle);
            }
        }
        return entidad;
    }

    /**
     * Elimina (caduca) un ausentismo completo, incluyendo todos sus detalles asociados.
     */
    @Transactional
    public ApiResponse<String> eliminarAusentismo(Long idRhaus, Integer idSicom, String usuario) {
        // 1. Caducamos primero los hijos (detalles) para mantener integridad
        repositoriosEntidades.caducarMasivo(RhDetallAusent.class, "idRhaus", idRhaus, usuario);

        // 2. Caducamos el padre (cabecera)
        repositoriosEntidades.caducarMasivo(RhAusentismo.class, "id.idRhaus", idRhaus, usuario);

        // 3. Limpieza para evitar conflictos de persistencia
        entityManager.flush();
        entityManager.clear();

        return ApiResponse.success(null, "Ausentismo y sus detalles eliminados correctamente.");
    }

    /**
     * Elimina (caduca) un detalle específico de un ausentismo sin afectar la cabecera.
     */
    @Transactional
    public ApiResponse<String> eliminarDetalleEspecifico(Long idDetalle, Integer idSicom, String usuario) {
        // Caducamos únicamente el registro de detalle específico
        // Asegúrate de que el campo sea la PK del detalle (ej: 'id.idRhdau')
        repositoriosEntidades.caducarMasivo(RhDetallAusent.class, "id.idRhdau", idDetalle, usuario);

        entityManager.flush();
        entityManager.clear();

        return ApiResponse.success(null, "Detalle de ausentismo eliminado correctamente.");
    }

    /**
     * Lista todos los ausentismos vigentes de una sucursal o compañía.
     */
    @Transactional
    public ApiResponse<List<AusentismoDTO>> listarAusentismosVigentes(Integer idSicom, Integer idSisuc) {
        // 1. Consultar registros vigentes (aquellos cuya fecha_hasta sea la fecha eterna)
        // Nota: Asegúrate de tener este método en tu AusentismoRepository
        List<RhAusentismo> cabeceras = repository.findAllVigentes(idSicom, idSisuc, CoreUtils.FECHA_MAXIMA);

        // 2. Mapear cada una
        List<AusentismoDTO> resultado = cabeceras.stream().map(cabecera -> {
            AusentismoDTO dto = entidadToDto(cabecera);

            if (dto == null) {
                System.err.println("Error procesando cabecera ID: " + cabecera.getId().getIdRhaus());
            }
            return dto;
        }).collect(Collectors.toList());

        return ApiResponse.success(resultado, "Consulta exitosa");
    }

    /**
     * Método helper para convertir Entidad a DTO (evitando recursividad infinita)
     */
    private AusentismoDTO entidadToDto(RhAusentismo entidad) {
    	var empleado = geContactoRepository.EmpleadobyId(entidad.getIdGecon(), entidad.getId().getIdSicom())
                .orElseThrow(() -> new RuntimeException("Empleado no encontrado"));
    	RhMotivoAusentPK pk = new RhMotivoAusentPK();
    	pk.setFechaHasta(CoreUtils.FECHA_MAXIMA);
    	pk.setIdRhmau(entidad.getIdRhmau());
    	pk.setIdSicom(entidad.getId().getIdSicom());
    	
    	var motivo = motivoRepository.findById(pk).orElseThrow(() -> new RuntimeException("Motivo no encontrado"));
    	
    	String descripcionEstado = "";
    	if("ING".equals(entidad.getEstadoRhaus())) {
    		descripcionEstado = "Ingresado";
    	} else if ("PEN".equals(entidad.getEstadoRhaus())) {
    		descripcionEstado = "Pendiente";
    	} else if ("APR".equals(entidad.getEstadoRhaus())) {
    		descripcionEstado = "Aprobado";
    	} else {
    		descripcionEstado = "Rechazado";
    	}
    	
        return AusentismoDTO.builder()
                .idRhaus(entidad.getId() != null ? entidad.getId().getIdRhaus() : null)
                .idSicom(entidad.getId() != null ? entidad.getId().getIdSicom() : null)
                .idSisuc(entidad.getIdSisuc())
                .idGecon(entidad.getIdGecon())
                .idRhmau(entidad.getIdRhmau())
                .nombreMotivoAusentismo(motivo.getNombreRhmau())
                .nombreEmpleado(empleado.getNombrComplGecon())
                .identificacion(empleado.getIdentificacGecon())
                .fechaIngreso(empleado.getFechaIngreGecon() != null ?
                        new java.sql.Date(empleado.getFechaIngreGecon().getTime()).toLocalDate() : null)

                // Conversión segura de fecha
                // Conversión segura de fecha que evita UnsupportedOperationException
                .fechaIniciRhaus(entidad.getFechaIniciRhaus() != null ?
                        new java.sql.Date(entidad.getFechaIniciRhaus().getTime()).toLocalDate() : null)
                .fechaFinalRhaus(entidad.getFechaFinalRhaus() != null ?
                        new java.sql.Date(entidad.getFechaFinalRhaus().getTime()).toLocalDate() : null)
                .horaFinalRhaus(entidad.getHoraFinalRhaus() != null ? entidad.getHoraFinalRhaus() : null)
                .horaIniciRhaus(entidad.getHoraIniciRhaus() != null ? entidad.getHoraIniciRhaus() : null)
                .observacionRhaus(entidad.getObservacionRhaus())
                .estadoRhaus(entidad.getEstadoRhaus())
                .descripcionEstado(descripcionEstado)
                .documentoRhaus(entidad.getDocumentoRhaus())
                .esDescontado(entidad.getEsDescontado())

                .detalles(entidad.getRhDetallAusents() == null ? new ArrayList<>() :
                        entidad.getRhDetallAusents().stream()
                                .map((RhDetallAusent d) -> DetalleAusentismoDTO.builder()
                                        .idRhdau(d.getId() != null ? d.getId().getIdRhdau() : null)
                                        .idNorub(d.getIdNorub())
                                        .cantidadRhdau(d.getCantidadRhdau())
                                        .valorRhdau(d.getValorRhdau())
                                        .esPagadoRhdau(d.getEsPagadoRhdau() != null ? d.getEsPagadoRhdau() : false)
                                        .build())
                                .collect(Collectors.toList()))
                .build();
    }

    private BigDecimal calcularDiasSegunAntiguedad(Integer idGecon, Integer idSicom) {
        // 1. Obtener fecha de ingreso del empleado
        // Ajusta 'findById' según cómo busques en tu repositorio de contactos/empleados
        var empleado = geContactoRepository.EmpleadobyId(idGecon, idSicom)
                .orElseThrow(() -> new RuntimeException("Empleado no encontrado"));

        java.util.Date fechaUtil = empleado.getFechaIngreGecon();
        java.time.LocalDate fechaIngreso = new java.sql.Date(fechaUtil.getTime()).toLocalDate();
        java.time.LocalDate hoy = java.time.LocalDate.now();

        // 2. Calcular años de antigüedad
        long years = java.time.temporal.ChronoUnit.YEARS.between(fechaIngreso, hoy);

        // 3. Lógica de días (Ejemplo: 15 días base + 1 día por cada año adicional)
        // ¡Ajusta esta lógica según la política de tu empresa!
        int diasBase = 15;
        long diasAdicionales = Math.max(0, years - 1);

        return BigDecimal.valueOf(diasBase + diasAdicionales);
    }

    @Transactional
    public ApiResponse<BigDecimal> calcularSaldoVacaciones(Integer idGecon, Integer idSicom) {
        BigDecimal saldo = BigDecimal.ZERO;
        try {
            BigDecimal diasGanados = calcularDiasSegunAntiguedad(idGecon, idSicom);
            BigDecimal diasGozados = repository.sumarDiasVacacionesUsados(idGecon, idSicom, ID_MOTIVO_VACACIONES);

            saldo = diasGanados.subtract(diasGozados != null ? diasGozados : BigDecimal.ZERO);

            return ApiResponse.success(saldo, "Saldo calculado correctamente");
        } catch (Exception e) {
            return ApiResponse.success(saldo, "Error al calcular el saldo: " + e.getMessage());
        }
    }

    @Transactional
    public ApiResponse<RhAusentismo> cambiarEstadoAusentismo(Long idRhaus, Integer idSicom, String nuevoEstado, String usuario) {
        Timestamp ahora = new Timestamp(System.currentTimeMillis());
        RhMotivoAusentPK pkMotivo = new RhMotivoAusentPK();

        // 1. Localizar la versión vigente
        RhAusentismo registroVigente = repository.findActivaEspecifica(idRhaus, idSicom, CoreUtils.FECHA_MAXIMA)
                .orElseThrow(() -> new RuntimeException("Ausentismo no encontrado o ya procesado."));
        
        pkMotivo.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        pkMotivo.setIdRhmau(registroVigente.getIdRhmau());
        pkMotivo.setIdSicom(idSicom);
        
        RhMotivoAusent motivo = motivoRepository.findById(pkMotivo)
                .orElseThrow(() -> new RuntimeException("Motivo no encontrado"));
        
        boolean aplicarDescuento = !motivo.getConGoceSueldoRhmau() || !motivo.getEsJustificadoRhmau();

        // 2. Caducar la versión anterior (aquí usamos tu método de repositoriosEntidades)
        repositoriosEntidades.caducarRegistro(repository, registroVigente, usuario);
        
        // 3. Limpiar contexto para evitar conflictos al insertar la nueva versión
        entityManager.flush();
        entityManager.clear();

        // 4. Convertir la entidad vigente a DTO para reutilizar 'construirEntidad'
        AusentismoDTO dto = entidadToDto(registroVigente);
        
        // 5. Modificar el DTO con el nuevo estado
        dto.setEstadoRhaus(nuevoEstado);
        dto.setEsDescontado(aplicarDescuento);
        dto.setDocumentoRhaus(registroVigente.getDocumentoRhaus());

        // 6. Usar la función maestra que ya tienes construida
        RhAusentismo nuevaVersion = construirEntidad(dto, usuario, ahora);
        nuevaVersion.setEstadoRhaus(nuevoEstado); // Aseguramos el estado

        //repositoriosEntidades.registrarVersionVigente(repository, nuevaVersion);
        
        if ("APR".equals(nuevoEstado) && aplicarDescuento) {
            generarDetalleFinanciero(nuevaVersion, motivo, usuario);
        }
        
		if ("REC".equals(nuevoEstado)) {
			// Si es rechazado, no generamos detalle financiero
			repositoriosEntidades.registrarVersionVigente(repository, nuevaVersion);
		}
        
        // 7. Registrar la nueva versión
        return ApiResponse.success(null,
                "Estado actualizado a " + nuevoEstado);
    }
    
    private void generarDetalleFinanciero(RhAusentismo cabecera, RhMotivoAusent motivo, String usuario) {
    	BigDecimal cantidad = BigDecimal.ZERO;
    	Long idDetalleNuevo = repositoryDetalle.getNextSequenceValue("seq_rh_detall_ausent").longValue();
        // Evitar duplicados (idempotencia)
    	boolean yaExiste = repositoryDetalle.existsByIdRhausAndId_FechaHasta(
                cabecera.getId().getIdRhaus(), 
                CoreUtils.FECHA_MAXIMA
        );
        
        if (yaExiste) return;

        RhDetallAusentPK pk = new RhDetallAusentPK();
        pk.setIdRhdau(idDetalleNuevo); 
        pk.setIdSicom(cabecera.getId().getIdSicom());
        pk.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        
        if (cabecera.getRhDetallAusents() != null && !cabecera.getRhDetallAusents().isEmpty()) {
            cantidad = cabecera.getRhDetallAusents().get(0).getCantidadRhdau();
        } else {
            // Aquí defines un comportamiento por defecto si no hay detalles en la lista
            cantidad = BigDecimal.ZERO;
        }

        // 3. Creación de la Entidad
        RhDetallAusent detalle = RhDetallAusent.builder()
                .id(pk)
                .idSisuc(cabecera.getIdSisuc())
                .idRhaus(cabecera.getId().getIdRhaus())
                .idNorub(motivo.getNoRubro().getId().getIdNorub())
                .cantidadRhdau(cantidad)
                .valorRhdau(calcularValor(cantidad))
                .esPagadoRhdau(false)
                .usuCreacion(usuario)
                .fechaCreacion(new Timestamp(System.currentTimeMillis()))
                .fechaDesde(new Timestamp(System.currentTimeMillis()))
                .build();
        
        cabecera.addRhDetallAusent(detalle);

        // 4. Registro usando tu lógica centralizada
        repositoriosEntidades.registrarVersionVigente(repository, cabecera);
    }
    
    private BigDecimal calcularValor(BigDecimal cantidad) {
        // 1. Obtener sueldo del empleado (Supongamos que tienes un servicio de nómina)
        // BigDecimal sueldoMensual = empleadoService.obtenerSueldo(cabecera.getIdEmpleado());
        
        // 2. Definir factor (por defecto 30 días si el ausentismo es por días)
        // BigDecimal valorDiario = sueldoMensual.divide(new BigDecimal("30"), 2, RoundingMode.HALF_UP);
        
        // 3. Multiplicar por la cantidad de días del ausentismo
        // return valorDiario.multiply(cabecera.getCantidadDias());
        
        // --- LÓGICA TEMPORAL PARA PRUEBAS ---
        // Si aún no tienes el servicio de nómina, retornamos un valor fijo o calculado simple
        return cantidad.multiply(new BigDecimal("20.00")); // Ej: 20 por día
    }
}
