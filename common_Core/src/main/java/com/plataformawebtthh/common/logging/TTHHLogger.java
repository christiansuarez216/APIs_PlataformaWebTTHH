package com.plataformawebtthh.common.logging;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class TTHHLogger {

    public static void info(Class<?> clazz, String mensaje) {
        Logger logger = LoggerFactory.getLogger(clazz);
        logger.info("[TTHH-INFO] - {}", mensaje);
    }

    public static void error(Class<?> clazz, String mensaje, Throwable throwable) {
        Logger logger = LoggerFactory.getLogger(clazz);
        logger.error("[TTHH-ERROR] - {} - Detalle: {}", mensaje, throwable.getMessage());
    }

    public static void debug(Class<?> clazz, String mensaje) {
        Logger logger = LoggerFactory.getLogger(clazz);
        logger.debug("[TTHH-DEBUG] - {}", mensaje);
    }
}