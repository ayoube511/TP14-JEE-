package ma.ens.springbash.service;

import ma.ens.springbash.model.Student;
import ma.ens.springbash.repository.StudentRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer {

    @Bean
    CommandLineRunner initData(StudentRepository repo) {
        return args -> {
            repo.save(new Student(null, "Ayoub Moubssite", "ayoub@ens.ma", "Informatique"));
            repo.save(new Student(null, "Sara El Amrani", "sara@ens.ma", "Mathématiques"));
            repo.save(new Student(null, "Youssef Alaoui", "youssef@ens.ma", "Data Science"));
            System.out.println("✅ Données initialisées — 3 étudiants ajoutés");
        };
    }
}
