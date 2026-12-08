package cr.ac.funeraria;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http.authorizeHttpRequests(auth -> auth
                .requestMatchers("/login", "/css/**", "/error").permitAll()
                .anyRequest().authenticated())
                .formLogin(login -> login.loginPage("/login")
                        .defaultSuccessUrl("/", true).permitAll())
                .logout(logout -> logout.logoutSuccessUrl("/login?logout"));
        return http.build();
    }

    @Bean
    public UserDetailsService userDetailsService(JdbcTemplate jdbc) {
        return nombre -> jdbc.query("""
                SELECT U.NOMBRE_USUARIO, U.CONTRASENA, U.ESTADO, R.NOMBRE_ROL
                FROM FIDE_USUARIOS_TB U
                JOIN FIDE_ROLES_TB R ON R.ID_ROL = U.ID_ROL
                WHERE U.NOMBRE_USUARIO = ?
                """, (rs, i) -> User.withUsername(rs.getString("NOMBRE_USUARIO"))
                .password(rs.getString("CONTRASENA"))
                .authorities("ROLE_" + rs.getString("NOMBRE_ROL"))
                .disabled(!"ACTIVO".equalsIgnoreCase(rs.getString("ESTADO")))
                .build(), nombre).stream().findFirst()
                .orElseThrow(() -> new UsernameNotFoundException("Usuario no encontrado"));
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

}
