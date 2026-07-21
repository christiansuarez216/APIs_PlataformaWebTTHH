/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Map;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.servicios.impl.FormulaEngineServiceImpl;

import net.objecthunter.exp4j.Expression;
import net.objecthunter.exp4j.ExpressionBuilder;

@Service
public class FormulaEngineService
        implements FormulaEngineServiceImpl {

    @Override
    public BigDecimal evaluar(
            String formula,
            Map<String, BigDecimal> variables) {

        if (formula == null || formula.isBlank()) {
            return BigDecimal.ZERO;
        }

        Expression expression =
                new ExpressionBuilder(formula)
                        .variables(variables.keySet())
                        .build();

        variables.forEach(
                (k, v) ->
                        expression.setVariable(
                                k,
                                v.doubleValue()));

        try {

            double resultado =
                    expression.evaluate();

            return BigDecimal.valueOf(
                    resultado)
                    .setScale(
                            2,
                            RoundingMode.HALF_UP);

        } catch (Exception e) {

            throw new IllegalArgumentException(
                    "Error evaluando fórmula: "
                            + formula,
                    e);
        }
    }
}

