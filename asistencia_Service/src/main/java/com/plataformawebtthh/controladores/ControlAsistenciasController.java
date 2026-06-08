/**
 * 
 */
package com.plataformawebtthh.controladores;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.AsAsistencia;
import com.plataformawebtthh.common.modelos.jpa.AsAsistenciaPK;
import com.plataformawebtthh.dto.AsistenciasResponse;
import com.plataformawebtthh.servicios.ControlAsistenciasService;

@RestController
@RequestMapping("/api/v1/asistencias/marcaciones")
public class ControlAsistenciasController {

    @Autowired
    private ControlAsistenciasService asistenciaService;

    @GetMapping("/consultarPanel")
    public ResponseEntity<ApiResponse<List<AsistenciasResponse>>> listarAsistencias(
            @RequestParam Integer idSicom,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fechaInicio,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fechaFin) {
        
        List<AsAsistencia> respuesta = asistenciaService.listaAsistencia(idSicom, fechaInicio, fechaFin);
        List<AsistenciasResponse> listaDto = respuesta.stream()
        	    .map((AsAsistencia a) -> {
        	        return AsistenciasResponse.builder()
        	            .idAsistencia(String.valueOf(a.getId().getIdAsasi()))
        	            .fecha(a.getFechaAsasi())
        	            .hora(a.getHoraAsasi())
        	            .nombreEstructura(a.getSiSucursal() != null ? a.getSiSucursal().getNombreSisuc() : "N/A")
        	            .nombreEmpleado(a.getGeContacto() != null ? a.getGeContacto().getNombrComplGecon() : "N/A")
        	            .cabPerfilHorario(a.getAsCabPerfHora() != null ? a.getAsCabPerfHora().getNombreAscph() : "N/A")
        	            .tipoAsistencias(a.getAsTipoAsistenc() != null ? a.getAsTipoAsistenc().getNombreAstas() : "N/A")
        	            .idAscph(a.getAsCabPerfHora().getId().getIdAscph())
        	            .idAsTas(a.getAsTipoAsistenc().getId().getIdAstas())
        	            .ipMarcaAsasi(a.getIpMarcaAsasi())
        	            .build(); // Asegúrate de que este build esté bien cerrado
        	    })
        	    .collect(Collectors.toList());
        
        return ResponseEntity.ok(ApiResponse.success(listaDto, "ok"));
    }

    /**
     * Endpoint Unificado (Upsert): Maneja inserciones y modificaciones bajo SCD Tipo 2
     */
    @PostMapping("/guardar")
    public ResponseEntity<ApiResponse<AsAsistencia>> guardarOModificar(
            @RequestBody AsAsistencia datos,
            @RequestParam String usuario) {
    	ApiResponse<AsAsistencia> respuesta = asistenciaService.guardarOModificarAsistencia(datos, usuario);
        return ResponseEntity.ok(respuesta);
    }

    @DeleteMapping("/eliminar")
    public ResponseEntity<ApiResponse<Void>> eliminar(
            @RequestParam Long idAsasi,
            @RequestParam Integer idSicom,
            @RequestParam String usuario) {
    	AsAsistenciaPK pk = new AsAsistenciaPK();
        pk.setIdAsasi(idAsasi);
        pk.setIdSicom(idSicom);
        
        asistenciaService.eliminarAsistencias(pk, usuario);
        return ResponseEntity.ok(ApiResponse.success(null, "Asistencia eliminada correctamente"));
    }
}