package com.plataformawebtthh.controladores;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.dto.PerfilHorarioDTO;
import com.plataformawebtthh.dto.PerfilHorariosMapper;
import com.plataformawebtthh.servicios.PerfilHorariosService;

@RestController
@RequestMapping("/api/v1/asistencias/horarios")
public class PerfilHorariosController {
    
    @Autowired
    private PerfilHorariosService perfilHorarioService;
    
    @Autowired
    private PerfilHorariosMapper mapper;

    // 1. CONSULTAR: Devuelve PerfilHorarioDTO
    @GetMapping("/detalle")
    public ResponseEntity<ApiResponse<PerfilHorarioDTO>> obtener(@RequestParam Integer idAscph, @RequestParam Integer idSicom) {
        var entidad = perfilHorarioService.obtenerPerfilVigente(idAscph, idSicom);
        if (entidad == null) return ResponseEntity.notFound().build();
        
        return ResponseEntity.ok(ApiResponse.success(mapper.toDto(entidad), "ok"));
    }

    // 2. GUARDAR: Se mantiene igual
    @PostMapping("/guardar")
    public ResponseEntity<ApiResponse<?>> guardar(@RequestBody PerfilHorarioDTO dto, @RequestParam String usuario) {
        return ResponseEntity.ok(perfilHorarioService.guardarPerfil(dto, usuario));
    }
    
    // 3. LISTAR: Corregido el tipo de retorno a List<PerfilHorarioDTO>
    @GetMapping("/lista")
    public ResponseEntity<ApiResponse<List<PerfilHorarioDTO>>> listar(@RequestParam Integer idSicom) {
        // El servicio ya retorna List<PerfilHorarioDTO> gracias a la lógica que pusiste en el Service
        List<PerfilHorarioDTO> listaDto = perfilHorarioService.listarPerfilesVigentes(idSicom);
        
        return ResponseEntity.ok(ApiResponse.success(listaDto, "ok"));
    }

    // Eliminar todo el perfil
    @DeleteMapping("/eliminar")
    public ResponseEntity<ApiResponse<Void>> eliminar(@RequestParam Integer idAscph, @RequestParam Integer idSicom, @RequestParam String usuario) {
        perfilHorarioService.eliminarPerfil(idAscph, idSicom, usuario);
        return ResponseEntity.ok(ApiResponse.success(null, "Perfil eliminado correctamente"));
    }

    // Eliminar un detalle específico (Intervalo o Día)
    @DeleteMapping("/eliminarDetalle")
    public ResponseEntity<ApiResponse<Void>> eliminarDetalle(@RequestParam String tipo, @RequestParam Integer idDetalle, 
                                                             @RequestParam Integer idSicom, @RequestParam String usuario) {
        perfilHorarioService.eliminarDetalle(tipo, idDetalle, idSicom, usuario);
        return ResponseEntity.ok(ApiResponse.success(null, "Detalle eliminado correctamente"));
    }
}