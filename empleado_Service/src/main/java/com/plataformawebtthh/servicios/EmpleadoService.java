package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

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
import com.plataformawebtthh.repositorios.NoCabRubrFijoRepository;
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
	private final NoCabRubrFijoRepository noCabRubrFijoRepository;

	@Override
	public ApiResponse<List<EmpleadoResponse>> listarEmpleadosActivos(Integer idSicom) {
		return ApiResponse.success(empleadoRepository.findActiveListByCompania(idSicom), "ok");
	}

	@Override
	public ApiResponse<EmpleadoDetalleResponse> obtenerDetalleEmpleado(
	        Integer idGecon,
	        Integer idSicom) {

	    GeContacto empleado = empleadoRepository
	            .findVigenteById(idGecon, idSicom)
	            .orElseThrow(() ->
	                    new ResourceNotFoundException(
	                            "Empleado",
	                            "ID",
	                            idGecon.toString()));

	    return ApiResponse.success(
	            mapearDetalleEmpleado(empleado),
	            "ok");
	}

	@Override
	@Transactional
	public ApiResponse<Integer> procesarEmpleado(EmpleadoRequest request, String usernameLogueado) {
		boolean tieneRubrosFijos = false;
		// 1. SEGURIDAD Y VALIDACIÓN DE OPERADOR
		SiUsuario operador = repositoriosGenerales.findByUsernameCia(usernameLogueado, request.getIdSicom().longValue())
				.orElseThrow(() -> new BusinessException("Usuario operador no encontrado."));

		//coreUtils.validarJerarquiaRoles(operador.getSiPerfil().getNombreSiper(), request.getEstadoEmpleadoLabel());
		String perfilOperador =
		        operador.getSiPerfil().getNombreSiper();

		if (!List.of(
		        "ADMIN",
		        "JEFE_TTHH",
		        "EMP_TTHH")
		        .contains(perfilOperador)) {

		    throw new BusinessException(
		            "No tiene permisos para registrar empleados.");
		}
		
		GeContacto empleado;
		boolean esNuevo = (request.getIdGecon() == null);
		Integer cia = request.getIdSicom();
		
		if (empleadoRepository.existsByIdentificacionVigente(
		        request.getIdentificacion(),
		        cia)
		        && esNuevo) {

		    throw new BusinessException(
		        "Ya existe un empleado activo con la identificación "
		                + request.getIdentificacion());
		}

		if (esNuevo) {
			// --- ESCENARIO A: NUEVO REGISTRO ---
			empleado = new GeContacto();
			GeContactoPK pk = new GeContactoPK();
			pk.setIdGecon(empleadoRepository.getNextSequenceValue("seq_ge_contacto").intValue());
			pk.setIdSicom(cia);
			pk.setFechaHasta(CoreUtils.FECHA_MAXIMA);
			empleado.setId(pk);

			empleado.setUsuCreacion(usernameLogueado);
			empleado.setFechaCreacion(new Timestamp(System.currentTimeMillis()));
		} else {
			// --- ESCENARIO B: ACTUALIZACIÓN (SCD TIPO 2) ---
			GeContacto registroActual = empleadoRepository.findVigenteById(request.getIdGecon(), cia)
					.orElseThrow(() -> new ResourceNotFoundException("Registro no encontrado para actualizar."));
			
			tieneRubrosFijos =
			        noCabRubrFijoRepository
			                .existeRubroFijoVigente(
			                        request.getIdGecon(),
			                        cia);

			if (tieneRubrosFijos) {

			    empleado = registroActual;

			    empleado.setUsuModificacion(
			            usernameLogueado);

			    empleado.setFechaModificacion(
			            new Timestamp(
			                    System.currentTimeMillis()));
			    
			    empleadoRepository.save(empleado);

			} else {

			    repositoriosEntidades.caducarRegistro(
			            empleadoRepository,
			            registroActual,
			            usernameLogueado);

			    empleado = new GeContacto();

			    GeContactoPK nuevaPk =
			            new GeContactoPK();

			    nuevaPk.setIdGecon(
			            request.getIdGecon());

			    nuevaPk.setIdSicom(cia);

			    nuevaPk.setFechaHasta(
			            CoreUtils.FECHA_MAXIMA);

			    empleado.setId(nuevaPk);

			    empleado.setUsuCreacion(
			            registroActual.getUsuCreacion());

			    empleado.setFechaCreacion(
			            registroActual.getFechaCreacion());

			    empleado.setUsuModificacion(
			            usernameLogueado);

			    empleado.setFechaModificacion(
			            new Timestamp(
			                    System.currentTimeMillis()));
			}
		}

		// 2. MAPEO DE CAMPOS BÁSICOS (Sincronizado con tu JSON)
		empleado.setIdentificacGecon(request.getIdentificacion());
		empleado.setNombreGecon(request.getNombre());
		empleado.setApellidoGecon(request.getApellido());
		// empleado.setNombrComplGecon(request.getNombreCompleto());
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
		empleado.setTelefonoGecon(request.getTelefono());
		empleado.setSectorGecon(request.getSector());
		empleado.setAlternoGecon(request.getCodigoBiometrico());
		empleado.setFotoGecon(request.getFoto());
		empleado.setPorceDiscaGecon(request.getPorcentajeDiscapacidad());
		empleado.setMovilGecon(request.getMovil());
		empleado.setCalleGecon(request.getCalle());
		empleado.setIdAscph(request.getIdAscph());
		empleado.setAsCabPerfHora(repositoriosCatalogos.findPerfilHorarioById(cia, request.getIdAscph()));
		empleado.setIdNotro(request.getIdNotro());
		empleado.setNoTipoRol(repositoriosCatalogos.findTipoRolById(cia, request.getIdNotro()));
		empleado.setFechaSalidGecon(request.getFechaSalida());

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

	@Override
	public ApiResponse<EmpleadoDetalleResponse> obtenerEmpleadosIdentificacion(
	        String identificacion,
	        Integer idSicom) {

	    GeContacto empleado = empleadoRepository
	            .findByIdentificacionVigente(
	                    identificacion,
	                    idSicom)
	            .orElseThrow(() ->
	                    new ResourceNotFoundException(
	                            "Empleado",
	                            "Identificacion",
	                            identificacion));

	    return ApiResponse.success(
	            mapearDetalleEmpleado(empleado),
	            "ok");
	}
	
	private EmpleadoDetalleResponse mapearDetalleEmpleado(GeContacto empleado) {

	    EmpleadoDetalleResponse response = new EmpleadoDetalleResponse();

	    response.setIdGecon(empleado.getId().getIdGecon());
	    response.setIdSicom(empleado.getId().getIdSicom());

	    // IDs
	    response.setIdSisuc(empleado.getIdSisuc());
	    response.setIdAscph(empleado.getIdAscph());
	    response.setIdNotro(empleado.getIdNotro());

	    // Datos personales
	    response.setNombre(empleado.getNombreGecon());
	    response.setApellido(empleado.getApellidoGecon());
	    response.setNombreCompleto(empleado.getNombrComplGecon());

	    response.setTelefono(empleado.getTelefonoGecon());
	    response.setMovil(empleado.getMovilGecon());

	    response.setCorreo(empleado.getCorreoGecon());

	    response.setSector(empleado.getSectorGecon());

	    response.setCalle(empleado.getCalleGecon());

	    response.setFoto(empleado.getFotoGecon());

	    response.setIdentificacion(
	            empleado.getIdentificacGecon());

	    response.setFechaNacimiento(
	            empleado.getFechaNacimGecon());

	    response.setFechaIngreso(
	            empleado.getFechaIngreGecon());

	    response.setCodigoBiometrico(
	            empleado.getAlternoGecon());

	    response.setSueldo(
	            empleado.getSueldoGecon());

	    response.setPorcentajeDiscapacidad(
	            empleado.getPorceDiscaGecon());

	    // Labels

	    if (empleado.getRhCondicion() != null) {
	        response.setCondicionLabel(
	                empleado.getRhCondicion().getNombreRhcon());
	    }

	    if (empleado.getGeFormaPago() != null) {
	        response.setFormaPagoLabel(
	                empleado.getGeFormaPago().getNombreGefpg());
	    }

	    if (empleado.getGeEstadoCivil() != null) {
	        response.setEstadoCivilLabel(
	                empleado.getGeEstadoCivil().getNombreGeeci());
	    }

	    if (empleado.getGeGenero() != null) {
	        response.setGeneroLabel(
	                empleado.getGeGenero().getNombreGegen());
	    }

	    if (empleado.getGeLugarGeogra() != null) {
	        response.setLugarGeograficoLabel(
	                empleado.getGeLugarGeogra().getNombreGelge());
	    }

	    if (empleado.getRhCargo() != null) {
	        response.setCargoLabel(
	                empleado.getRhCargo().getNombreRhcar());
	    }

	    if (empleado.getRhEstrucOrgani() != null) {
	        response.setDepartamentoLabel(
	                empleado.getRhEstrucOrgani().getNombreRheor());
	    }

	    if (empleado.getSiSucursal() != null) {
	        response.setSucursalLabel(
	                empleado.getSiSucursal().getNombreSisuc());
	    }

	    if (empleado.getRhSeguro() != null) {
	        response.setSeguroSocialLabel(
	                empleado.getRhSeguro().getNombreRhseg());
	    }

	    if (empleado.getRhTitulo() != null) {
	        response.setTituloLabel(
	                empleado.getRhTitulo().getNombreRhtit());
	    }

	    if (empleado.getRhEstadoEmplea() != null) {
	        response.setEstadoEmpleadoLabel(
	                empleado.getRhEstadoEmplea().getNombreRheem());
	    }

	    if (empleado.getRhTipoEmpleado() != null) {
	        response.setTipoEmpleadoLabel(
	                empleado.getRhTipoEmpleado().getNombreRhtem());
	    }

	    if (empleado.getRhTipoContrato() != null) {
	        response.setTipoContratoLabel(
	                empleado.getRhTipoContrato().getNombreRhtco());
	    }

	    if (empleado.getAsCabPerfHora() != null) {
	        response.setAsistenciaPerfilHora(
	                empleado.getAsCabPerfHora().getNombreAscph());
	    }

	    if (empleado.getNoTipoRol() != null) {
	        response.setTipoRolLabel(
	                empleado.getNoTipoRol().getNombreNotro());
	    }
	    
	    response.setIdRhcar(empleado.getIdRhcar());

	    response.setIdRheor(empleado.getIdRheor());

	    response.setIdRhseg(empleado.getIdRhseg());

	    response.setIdRhtit(empleado.getIdRhtit());

	    response.setIdRheem(empleado.getIdRheem());

	    response.setIdGegen(empleado.getIdGegen());

	    response.setIdGeeci(empleado.getIdGeeci());

	    response.setIdRhtem(empleado.getIdRhtem());

	    response.setIdRhtco(empleado.getIdRhtco());

	    response.setIdGefpg(empleado.getIdGefpg());

	    response.setIdRhcon(empleado.getIdRhcon());

	    response.setIdGelge(empleado.getIdGelge());

	    // Auditoría

	    response.setUsuarioCreacion(
	            empleado.getUsuCreacion());

	    response.setFechaCreacion(
	            empleado.getFechaCreacion().toLocalDateTime());

	    response.setUsuarioModificacion(
	            empleado.getUsuModificacion());

	    response.setFechaModificacion(
	            Optional.ofNullable(empleado.getFechaModificacion())
	                    .map(Timestamp::toLocalDateTime)
	                    .orElse(null));

	    return response;
	}
}
