/**
 * 
 */
package com.plataformawebtthh.dto;

/**
 * 
 */
public record AuthResponse(String token, String username, String role, boolean requiereCambioPassword) {}
