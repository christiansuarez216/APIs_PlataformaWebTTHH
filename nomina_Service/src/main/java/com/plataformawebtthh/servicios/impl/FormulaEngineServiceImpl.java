/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.math.BigDecimal;
import java.util.Map;

/**
 * 
 */
public interface FormulaEngineServiceImpl {

    BigDecimal evaluar(
            String formula,
            Map<String, BigDecimal> variables);

}
