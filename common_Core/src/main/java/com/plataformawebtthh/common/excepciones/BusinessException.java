package com.plataformawebtthh.common.excepciones;

public class BusinessException extends RuntimeException {
	private static final long serialVersionUID = -4799892868244707352L;

	public BusinessException(String message) {
        super(message);
    }
}
