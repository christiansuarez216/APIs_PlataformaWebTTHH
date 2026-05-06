/**
 * 
 */
package com.plataformawebtthh.controladores;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.dto.CatalogoDto;
import com.plataformawebtthh.servicios.ConsultasService;

@RestController
@RequestMapping("/api/v1/consultas")
public class ConsultasController {

	@Autowired
    private ConsultasService consultaService;

    @GetMapping("/catalogo/{nombreCatalogo}")
    public ResponseEntity<ApiResponse<List<CatalogoDto>>> getCatalogo(
            @PathVariable String nombreCatalogo,
            @RequestParam Integer idSicom) {
        
        // El nombre del catálogo se traduce al nombre del bean del repositorio
        // Ej: "cargos" -> "rhCargoRepository"
        String beanName = nombreCatalogo + "Repositorio"; 
        return ResponseEntity.ok(consultaService.obtenerCatalogo(beanName, idSicom));
    }
}
