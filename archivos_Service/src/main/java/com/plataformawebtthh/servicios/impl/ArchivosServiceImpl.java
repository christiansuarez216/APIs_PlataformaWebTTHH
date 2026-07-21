/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.io.IOException;

import org.springframework.web.multipart.MultipartFile;

/**
 * 
 */
public interface ArchivosServiceImpl {

	String guardarArchivo(MultipartFile archivo, String carpeta, String nombreArchivo) throws IOException ;
}
