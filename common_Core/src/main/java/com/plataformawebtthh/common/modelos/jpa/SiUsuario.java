package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.util.Collection;
import java.util.List;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import com.plataformawebtthh.common.interfaces.Versionable;

import lombok.*;

@Entity
@Table(name="si_usuario")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiUsuario implements Serializable, UserDetails, Versionable<SiUsuarioPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private SiUsuarioPK id;
    
    @Column(name = "id_sisuc")
    private Integer idSisuc;
    
    @Column(name = "id_siper")
    private Integer idSiper;

    @Column(name="username_siusu")
    private String usernameSiusu;

    @Column(name="password_siusu")
    private String passwordSiusu;

    @Column(name="email_siusu")
    private String email;
    
    @Column(name="nombr_compl_siusu")
    private String nombrComplSiusu;

    @Column(name="estado_siusu")
    private Integer estadoSiusu;

    @Column(name="requiere_cambio_siusu")
    private Boolean requiereCambioSiusu;
    
    @Column(name="intentos_fallidos_siusu")
    private Integer intentosFallidosSiusu;

    // --- ATRIBUTOS DE AUDITORÍA Y TOKENS ---
    @Column(name="usu_creacion", nullable = false, updatable = false)
    private String usuCreacion;

    @Column(name="fecha_creacion", nullable = false, updatable = false)
    private Timestamp fechaCreacion;

    @Column(name="usu_modificacion")
    private String usuModificacion;

    @Column(name="fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name="fecha_desde", nullable = false)
    private Timestamp fechaDesde;

    @Column(name="fecha_token_siusu")
    private Timestamp fechaTokenSiusu;

    @Column(name="token_recupera_siusu")
    private String tokenRecuperaSiusu;

    // --- RELACIONES ---

    @OneToMany(mappedBy="siUsuario")
    private List<SiPerfilProce> siPerfilProces;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_siper", referencedColumnName="id_siper", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiPerfil siPerfil;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiCompania siCompania;

    // --- MÉTODOS DE USERDETAILS (SPRING SECURITY) ---

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        String role = (siPerfil != null && siPerfil.getNombreSiper() != null) 
                      ? siPerfil.getNombreSiper() : "GUEST";
        return List.of(new SimpleGrantedAuthority("ROLE_" + role.toUpperCase().replace(" ", "_")));
    }

    @Override public String getPassword() { return this.passwordSiusu; }
    @Override public String getUsername() { return this.usernameSiusu; }
    @Override public boolean isAccountNonExpired() { return true; }
    @Override public boolean isCredentialsNonExpired() { return true; }
    
    @Override
    public boolean isAccountNonLocked() {
        return Integer.valueOf(1).equals(this.estadoSiusu);
    }

    @Override
    public boolean isEnabled() {
        return Integer.valueOf(1).equals(this.estadoSiusu);
    }

    // Métodos Helper para relaciones bidireccionales
    public SiPerfilProce addSiPerfilProce(SiPerfilProce siPerfilProce) {
        getSiPerfilProces().add(siPerfilProce);
        siPerfilProce.setSiUsuario(this);
        return siPerfilProce;
    }

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null) {
            this.id.setFechaHasta(fecha);
        }
		
	}
}