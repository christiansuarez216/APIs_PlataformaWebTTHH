/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.modelos.emunerados.CategoriaVariableFormulaEnum;
import com.plataformawebtthh.common.utils.CoreUtils;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "no_variable_formula")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoVariableFormula
        implements Serializable, Versionable<NoVariableFormulaPK> {

    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoVariableFormulaPK id;

    @Column(name = "codigo_novaf", nullable = false, length = 50)
    private String codigoNovaf;

    @Column(name = "nombre_novaf", nullable = false, length = 150)
    private String nombreNovaf;

    @Column(name = "descripcion_novaf", length = 500)
    private String descripcionNovaf;

    @Column(name = "activa_novaf")
    private Boolean activaNovaf;
    
	@Enumerated(EnumType.STRING)
	@Column(name = "categoria_novaf", length = 30)
	private CategoriaVariableFormulaEnum categoriaNovaf;

    // =========================================================================
    // AUDITORÍA SCD TIPO 2
    // =========================================================================

    @Column(name = "usu_creacion", nullable = false, updatable = false)
    private String usuCreacion;

    @Column(name = "fecha_creacion", nullable = false, updatable = false)
    private Timestamp fechaCreacion;

    @Column(name = "usu_modificacion")
    private String usuModificacion;

    @Column(name = "fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name = "fecha_desde", nullable = false)
    private Timestamp fechaDesde;

    @Override
    public void setFechaHasta(Timestamp fecha) {

        if (id != null) {
            id.setFechaHasta(fecha);
        }
    }

    @PrePersist
    protected void onCreate() {

        Timestamp ahora =
                Timestamp.valueOf(LocalDateTime.now());

        if (fechaCreacion == null) {
            fechaCreacion = ahora;
        }

        if (fechaDesde == null) {
            fechaDesde = ahora;
        }

        if (activaNovaf == null) {
            activaNovaf = Boolean.TRUE;
        }

        if (id != null
                && id.getFechaHasta() == null) {

            id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
        
        if (categoriaNovaf == null) {
            categoriaNovaf =
                    CategoriaVariableFormulaEnum.TECNICA;
        }
    }

}