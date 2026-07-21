package com.plataformawebtthh.servicios;

import java.util.HashSet;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.repositorios.NoVariableFormulaRepository;
import com.plataformawebtthh.servicios.impl.FormulaValidatorServiceImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class FormulaValidatorService implements FormulaValidatorServiceImpl {

	private final NoVariableFormulaRepository variableRepository;

	private static final Pattern PATRON_VARIABLES = Pattern.compile("\\b[A-Z_][A-Z0-9_]*\\b");

	@Override
	public void validarFormula(String formula) {

		if (formula == null || formula.isBlank()) {

			return;
		}

		Set<String> variables = extraerVariables(formula);

		for (String variable : variables) {

			validarVariable(variable);
		}
	}

	private Set<String> extraerVariables(String formula) {

		Set<String> variables = new HashSet<>();

		Matcher matcher = PATRON_VARIABLES.matcher(formula.toUpperCase());

		while (matcher.find()) {

			variables.add(matcher.group());
		}

		return variables;
	}

	private void validarVariable(String variable) {

		boolean existe = variableRepository.existsByCodigoNovaf(variable);

		if (!existe) {

			throw new IllegalArgumentException("Variable no registrada: " + variable);
		}
	}
}