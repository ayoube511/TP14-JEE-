package ma.ens.springbash.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;
import java.util.Map;

@RestController
public class HomeController {

    @GetMapping("/")
    public Map<String, Object> home() {
        return Map.of(
                "app", "SpringBash - TP14",
                "status", "✅ Application en cours d'exécution",
                "port", 8085,
                "time", LocalDateTime.now().toString(),
                "endpoints", Map.of(
                        "students", "/api/students",
                        "health", "/actuator/health",
                        "h2-console", "/h2-console"
                )
        );
    }
}
