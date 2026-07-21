package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PagoCuotaRequest {

	private Long idNodpr;

	private BigDecimal valorPago;

	private Date fechaPago;

	private String observacion;

	private String username;
}
