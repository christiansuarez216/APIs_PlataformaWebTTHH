/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.plataformawebtthh.servicios.impl.ArchivosServiceImpl;

/**
 * 
 */
@Service
public class ArchivosService implements ArchivosServiceImpl {
	@Value("${app.ruta.documentos}")
    private String rutaBase;

    public String guardarArchivo(MultipartFile archivo, String carpeta, String nombreArchivo) throws IOException {
        // Crear la ruta completa
        Path pathCarpeta = Paths.get(rutaBase, carpeta);
        
        // Crear directorios si no existen
        if (!Files.exists(pathCarpeta)) {
            Files.createDirectories(pathCarpeta);
        }

        // Definir destino final
        Path pathDestino = pathCarpeta.resolve(nombreArchivo);
        
        // Guardar el archivo
        Files.copy(archivo.getInputStream(), pathDestino, StandardCopyOption.REPLACE_EXISTING);
        
        return pathDestino.toString(); // Retornamos la ruta para guardarla en BD
    }
}
