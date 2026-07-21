/**
 * 
 */
package com.plataformawebtthh.controladores;

import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.servicios.ArchivosService;

@RestController
@RequestMapping("/api/v1/archivos")
public class ArchivosController {
	@Autowired
    private ArchivosService archivoService;

    @PostMapping("/upload")
    public ResponseEntity<ApiResponse<?>> subirDocumento(
            @RequestParam MultipartFile file,
            @RequestParam Long idEntidad,
            @RequestParam String tipoDocumento) {
        
        if (file.isEmpty() || !file.getContentType().equals("application/pdf")) {
            return ResponseEntity.badRequest().body(
            		ApiResponse.success(null, "El archivo debe ser un PDF válido."));
        }

        try {
            String nombreFinal = tipoDocumento + "_" + idEntidad + ".pdf";
            String ruta = archivoService.guardarArchivo(file, tipoDocumento, nombreFinal);
            
            // Aquí llamarías a tu lógica para actualizar la entidad RhAusentismo
            // con la ruta guardada.
            
            return ResponseEntity.ok(ApiResponse.success(ruta, "Archivo cargado exitosamente."));
        } catch (IOException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(
            		ApiResponse.success(null, "Error interno al guardar el archivo: " + e.getMessage()));
        }
    }
}
