/**
 * 
 */
package com.plataformawebtthh.dto;

/**
 * 
 */
public record AuthResponse(Long cpersonacompania, String token, String username, String role,
		boolean requiereCambioPassword, Long sucursal, Long idGecon) {
}
