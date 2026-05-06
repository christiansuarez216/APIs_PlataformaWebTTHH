/**
 * 
 */
package com.plataformawebtthh.servicios;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.dto.BaseCatalogo;
import com.plataformawebtthh.common.dto.CatalogoDto;
import com.plataformawebtthh.servicios.impl.CatalogoServiceImpl;
import com.plataformawebtthh.servicios.impl.ConsultasServiceImpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.stereotype.Service;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class ConsultasService implements ConsultasServiceImpl {
	@Autowired
    private ApplicationContext context;

    /**
     * Lista cualquier catálogo dinámicamente.
     * @param beanName El nombre del repositorio en Spring (ej: "rhCargoRepository")
     */
	@Override
	@SuppressWarnings({ "rawtypes", "unchecked" })
	public ApiResponse<List<CatalogoDto>> obtenerCatalogo(String beanName, Integer idSicom) {
	    // 1. CORRECCIÓN: Castear a la INTERFAZ del repositorio, no al servicio
	    CatalogoServiceImpl repository = (CatalogoServiceImpl) context.getBean(beanName);
	    
	    // 2. Filtro de vigencia usando tu constante o fecha actual
	    Timestamp fechaActual = Timestamp.valueOf(LocalDateTime.now());
	    
	    // 3. Ejecutar la consulta (ahora sí, desde el repositorio correcto)
	    List<BaseCatalogo> datos = repository.findByIdSicomAndFechaHastaGreaterThan(idSicom, fechaActual);

	    // 4. Mapeo dinámico al DTO
	    return ApiResponse.success(datos.stream().map(entidad -> {
	        return CatalogoDto.builder()
	            .id(extraerIdDePK(entidad)) // Luego implementaremos la extracción del ID de la PK
	            .nombre(extraerNombreDinamico(entidad)) 
	            .codigo(beanName)
	            .activo(extraerEstadoActivo(entidad))
	            .build();
	    }).collect(Collectors.toList()), "ok");
	}
	
	/**
	 * @param entidad
	 * @return
	 */
	private String extraerNombreDinamico(BaseCatalogo entidad) {
	    try {
	        // Buscamos cualquier campo que empiece con "nombre" (ignoring case)
	        return java.util.Arrays.stream(entidad.getClass().getDeclaredFields())
	            .filter(f -> f.getName().toLowerCase().startsWith("nombre"))
	            .findFirst()
	            .map(f -> {
	                f.setAccessible(true);
	                try { return (String) f.get(entidad); } 
	                catch (Exception e) { return "Error de lectura"; }
	            }).orElse("Campo 'nombre' no encontrado");
	    } catch (Exception e) {
	        return "N/A";
	    }
	}
	
	/**
	 * Extrae el ID numérico desde el @EmbeddedId usando Reflexión
	 */
	private Integer extraerIdDePK(BaseCatalogo entidad) {
	    try {
	        // 1. Obtenemos el objeto PK (ej: SiSucursalPK, RhCargoPK)
	        Object pk = entidad.getClass().getMethod("getId").invoke(entidad);
	        if (pk == null) return 0;

	        // 2. Buscamos el campo de identidad real
	        return java.util.Arrays.stream(pk.getClass().getDeclaredFields())
	            .filter(f -> {
	                String name = f.getName().toLowerCase();
	                // SOLO excluimos los campos de control organizacional y vigencia
	                return !name.equals("idsicom") && 
	                       !name.equals("fechahasta") &&
	                       !name.equals("serialversionuid");
	            })
	            // En SiSucursalPK, quedará "idSisuc". En RhCargoPK, quedará "idSisuc" e "idRhcar".
	            // Por seguridad, si hay más de uno (como en sucursal que tiene idSisuc), 
	            // buscamos el que NO sea idSisuc a menos que sea el único disponible.
	            .sorted((f1, f2) -> {
	                if (f1.getName().toLowerCase().equals("idsisuc")) return 1;
	                return -1;
	            })
	            .findFirst()
	            .map(f -> {
	                f.setAccessible(true);
	                try {
	                    Object valor = f.get(pk);
	                    return (valor instanceof Integer) ? (Integer) valor : 0;
	                } catch (Exception e) { return 0; }
	            }).orElse(0);
	    } catch (Exception e) {
	        return 0;
	    }
	}
	
	/**
	 * @param entidad
	 * @return
	 */
	private boolean extraerEstadoActivo(BaseCatalogo entidad) {
	    try {
	        // Buscamos campos que empiecen con "activo" (ej: activoRhcar, activoSisuc)
	        return java.util.Arrays.stream(entidad.getClass().getDeclaredFields())
	            .filter(f -> f.getName().toLowerCase().startsWith("activo"))
	            .findFirst()
	            .map(f -> {
	                f.setAccessible(true);
	                try {
	                    Object valor = f.get(entidad);
	                    if (valor == null) return false;
	                    
	                    // Manejo de diferentes tipos de datos en la DB:
	                    // Si es String (S/N, A/I), Integer (1/0) o Boolean
	                    String v = valor.toString().trim().toUpperCase();
	                    return v.equals("S") || v.equals("A") || v.equals("1") || v.equals("TRUE");
	                } catch (Exception e) {
	                    return false;
	                }
	            }).orElse(true); // Si no encuentra el campo, por defecto lo tratamos como activo
	    } catch (Exception e) {
	        return false;
	    }
	}
}
