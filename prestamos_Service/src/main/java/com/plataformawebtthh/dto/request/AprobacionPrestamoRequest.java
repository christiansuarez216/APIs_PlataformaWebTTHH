package com.plataformawebtthh.dto.request;

import lombok.*;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AprobacionPrestamoRequest {

    private Long idPrestamo;

    private Integer idSicom;

    private String observacion;

    private String username;
}