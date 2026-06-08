package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.excepciones.ResourceNotFoundException;
import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.GeContactoPK;
import com.plataformawebtthh.common.modelos.jpa.SiUsuario;
import com.plataformawebtthh.common.repositorios.RepositoriosCatalogos;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.repositorios.RepositoriosGenerales;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.Request.EmpleadoRequest;
import com.plataformawebtthh.dto.Response.EmpleadoDetalleResponse;
import com.plataformawebtthh.dto.Response.EmpleadoResponse;
import com.plataformawebtthh.repositorios.EmpleadoRepository;
import com.plataformawebtthh.servicios.impl.EmpleadoServiceImpl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Service
@RequiredArgsConstructor
@Slf4j
public class EmpleadoService implements EmpleadoServiceImpl {
	
	private final EmpleadoRepository empleadoRepository;
	private final RepositoriosGenerales repositoriosGenerales;
	private final RepositoriosEntidades repositoriosEntidades;
	private final RepositoriosCatalogos repositoriosCatalogos;
	private final CoreUtils coreUtils;

	@Override
	public ApiResponse<List<EmpleadoResponse>> listarEmpleadosActivos(Integer idSicom) {
		return ApiResponse.success(empleadoRepository.findActiveListByCompania(idSicom), "ok");
	}

	@Override
	public ApiResponse<EmpleadoDetalleResponse> obtenerDetalleEmpleado(Integer idGecon, Integer idSicom) {
		// 1. Buscamos la entidad vigente (Fecha Hasta = 2999)
	    GeContacto empleado = empleadoRepository.findVigenteById(idGecon, idSicom)
	            .orElseThrow(() -> new ResourceNotFoundException("Empleado", "ID", idGecon.toString()));

	    // 2. Mapeo automático de campos simples (IDs, Nombres, Identificación, etc.)
	    EmpleadoDetalleResponse response = new EmpleadoDetalleResponse();
	    BeanUtils.copyProperties(empleado, response);

	    // 3. Mapeo manual de la Llave Primaria Compuesta al DTO
	    response.setIdGecon(empleado.getId().getIdGecon());
	    response.setIdSicom(empleado.getId().getIdSicom());
	    response.setIdSisuc(empleado.getIdSisuc());
	    response.setIdAscph(empleado.getIdAscph());

	    // 4. Mapeo de LABELS (Sección Izquierda - Identidad)
	    if (empleado.getRhCondicion() != null) {
	        response.setCondicionLabel(empleado.getRhCondicion().getNombreRhcon());
	    }
	    if (empleado.getGeFormaPago() != null) {
	        response.setFormaPagoLabel(empleado.getGeFormaPago().getNombreGefpg());
	    }
	    // Nombre completo desde la entidad
	    response.setNombreCompleto(empleado.getNombrComplGecon());

	    // 5. Mapeo de LABELS (Sección Central - Datos Personales)
	    if (empleado.getGeEstadoCivil() != null) {
	        response.setEstadoCivilLabel(empleado.getGeEstadoCivil().getNombreGeeci());
	    }
	    
	    if (empleado.getAsCabPerfHora() != null) {
	    	response.setAsistenciaPerfilHora(empleado.getAsCabPerfHora().getNombreAscph());
	    }
	    if (empleado.getGeLugarGeogra() != null) {
	        response.setLugarGeograficoLabel(empleado.getGeLugarGeogra().getNombreGelge());
	    }
	    // La foto ya se copia por BeanUtils (fotoGecon -> foto) si los nombres coinciden
	    
	    // 6. Mapeo de LABELS (Sección Derecha - Datos Laborales)
	    if (empleado.getRhCargo() != null) {
	        response.setCargoLabel(empleado.getRhCargo().getNombreRhcar());
	    }
	    if (empleado.getRhEstrucOrgani() != null) {
	        response.setDepartamentoLabel(empleado.getRhEstrucOrgani().getNombreRheor());
	    }
	    if (empleado.getSiSucursal() != null) {
	        response.setSucursalLabel(empleado.getSiSucursal().getNombreSisuc());
	    }
	    if (empleado.getRhTitulo() != null) {
	        response.setTituloLabel(empleado.getRhTitulo().getNombreRhtit());
	    }
	    if (empleado.getRhEstadoEmplea() != null) {
	        response.setEstadoEmpleadoLabel(empleado.getRhEstadoEmplea().getNombreRheem());
	    }

	    // 7. Auditoría explícita
	    response.setUsuarioCreacion(empleado.getUsuCreacion());
	    response.setFechaCreacion(empleado.getFechaCreacion().toLocalDateTime());
	    response.setUsuarioModificacion(empleado.getUsuModificacion());
	    response.setFechaModificacion(Optional.ofNullable(empleado.getFechaModificacion())
	            .map(Timestamp::toLocalDateTime)
	            .orElse(null));

	    return ApiResponse.success(response, "ok");
	}

	@SuppressWarnings("static-access")
	@Override
	@Transactional
	public ApiResponse<Integer> procesarEmpleado(EmpleadoRequest request, String usernameLogueado) {
	    // 1. SEGURIDAD Y VALIDACIÓN DE OPERADOR
	    SiUsuario operador = repositoriosGenerales.findByUsernameCia(usernameLogueado, request.getIdSicom().longValue())
	            .orElseThrow(() -> new BusinessException("Usuario operador no encontrado."));

	    coreUtils.validarJerarquiaRoles(operador.getSiPerfil().getNombreSiper(), request.getEstadoEmpleadoLabel());

	    GeContacto empleado;
	    boolean esNuevo = (request.getIdGecon() == null);
	    Integer cia = request.getIdSicom();
	    Timestamp vigenciaMaxima = Timestamp.valueOf("2999-12-31 23:59:59");

	    if (esNuevo) {
	        // --- ESCENARIO A: NUEVO REGISTRO ---
	        empleado = new GeContacto();
	        GeContactoPK pk = new GeContactoPK();
	        pk.setIdGecon(empleadoRepository.getNextSequenceValue("seq_ge_contacto").intValue());
	        pk.setIdSicom(cia);
	        pk.setFechaHasta(vigenciaMaxima);
	        empleado.setId(pk);

	        empleado.setUsuCreacion(usernameLogueado);
	        empleado.setFechaCreacion(new Timestamp(System.currentTimeMillis()));
	    } else {
	        // --- ESCENARIO B: ACTUALIZACIÓN (SCD TIPO 2) ---
	        GeContacto registroActual = empleadoRepository.findVigenteById(request.getIdGecon(), cia)
	                .orElseThrow(() -> new ResourceNotFoundException("Registro no encontrado para actualizar."));

	        // Caducamos el registro anterior
	        repositoriosEntidades.caducarRegistro(empleadoRepository, registroActual, usernameLogueado);

	        // Creamos la nueva versión con la misma ID pero vigencia nueva
	        empleado = new GeContacto();
	        GeContactoPK nuevaPk = new GeContactoPK();
	        nuevaPk.setIdGecon(request.getIdGecon());
	        nuevaPk.setIdSicom(cia);
	        nuevaPk.setFechaHasta(vigenciaMaxima);
	        empleado.setId(nuevaPk);

	        empleado.setUsuCreacion(registroActual.getUsuCreacion());
	        empleado.setFechaCreacion(registroActual.getFechaCreacion());
	        empleado.setUsuModificacion(usernameLogueado);
	        empleado.setFechaModificacion(new Timestamp(System.currentTimeMillis()));
	    }

	    // 2. MAPEO DE CAMPOS BÁSICOS (Sincronizado con tu JSON)
	    empleado.setIdentificacGecon(request.getIdentificacion());
	    empleado.setNombreGecon(request.getNombre());
	    empleado.setApellidoGecon(request.getApellido());
	    empleado.setNombrComplGecon(request.getNombreCompleto());
	    empleado.setCorreoGecon(request.getCorreo());
	    empleado.setSueldoGecon(request.getSueldo());
	    empleado.setFechaIngreGecon(request.getFechaIngreso());
	    empleado.setFechaNacimGecon(request.getFechaNacimiento());
	    empleado.setFechaDesde(new Timestamp(System.currentTimeMillis()));
	    
	    // 3. MAPEO DE RELACIONES (Usando RepositoriosCatalogos)
	    // Se busca cada entidad por su ID para evitar el error de null en las FK
	    empleado.setSiSucursal(repositoriosCatalogos.findSucursalById(cia, request.getIdSisuc()));
	    empleado.setIdSisuc(request.getIdSisuc());
	    empleado.setRhCargo(repositoriosCatalogos.findCargoById(cia, request.getIdRhcar()));
	    empleado.setIdRhcar(request.getIdRhcar());
	    empleado.setRhEstrucOrgani(repositoriosCatalogos.findEstructuraById(cia, request.getIdRheor()));
	    empleado.setIdRheor(request.getIdRheor());
	    empleado.setRhEstadoEmplea(repositoriosCatalogos.findEstadoById(cia, request.getIdRheem()));
	    empleado.setIdRheem(request.getIdRheem());
	    empleado.setRhTitulo(repositoriosCatalogos.findTituloById(cia, request.getIdRhtit()));
	    empleado.setIdRhtit(request.getIdRhtit());
	    empleado.setGeGenero(repositoriosCatalogos.findGeneroById(cia, request.getIdGegen()));
	    empleado.setIdGegen(request.getIdGegen());
	    empleado.setGeEstadoCivil(repositoriosCatalogos.findEstadoCivilById(cia, request.getIdGeeci()));
	    empleado.setIdGeeci(request.getIdGeeci());
	    
	    // Relaciones adicionales para completar la tabla ge_contacto
	    empleado.setGeFormaPago(repositoriosCatalogos.findFormaPagoById(cia, request.getIdGefpg()));
	    empleado.setIdGefpg(request.getIdGefpg());
	    empleado.setRhTipoEmpleado(repositoriosCatalogos.findTipoEmpById(cia, request.getIdRhtem()));
	    empleado.setIdRhtem(request.getIdRhtem());
	    empleado.setRhTipoContrato(repositoriosCatalogos.findContratoById(cia, request.getIdRhtco()));
	    empleado.setIdRhtco(request.getIdRhtco());
	    empleado.setRhCondicion(repositoriosCatalogos.findCondicionById(cia, request.getIdRhcon()));
	    empleado.setIdRhcon(request.getIdRhcon());
	    empleado.setRhSeguro(repositoriosCatalogos.findSeguroById(cia, request.getIdRhseg()));
	    empleado.setIdRhseg(request.getIdRhseg());
	    empleado.setGeLugarGeogra(repositoriosCatalogos.findLugarById(cia, request.getIdGelge()));
	    empleado.setIdGelge(request.getIdGelge());

	    // 4. PERSISTENCIA FINAL
	    repositoriosEntidades.registrarVersionVigente(empleadoRepository, empleado);
	    
	    String mensaje = esNuevo ? "Empleado registrado exitosamente" : "Empleado actualizado correctamente";
	    
	    return ApiResponse.success(empleado.getId().getIdGecon(), mensaje);
	}
}
