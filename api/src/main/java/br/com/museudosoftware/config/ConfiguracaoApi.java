package br.com.museudosoftware.config;

import java.time.Clock;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class ConfiguracaoApi implements WebMvcConfigurer {

    @Bean
    public Clock relogio() {
        return Clock.systemDefaultZone();
    }

    /** Libera o app (Expo web, outra porta) a chamar a API durante o desenvolvimento. */
    @Override
    public void addCorsMappings(CorsRegistry registry) {
        registry.addMapping("/api/**")
                .allowedOrigins("*")
                .allowedMethods("GET", "POST", "OPTIONS")
                .allowedHeaders("*");
    }
}
