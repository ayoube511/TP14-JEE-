# 🚀 SpringBash — Spring Boot + Scripts Bash DevOps

> Automatisation du cycle de vie d'une application Spring Boot avec des **scripts Bash** — TP14 DevOps

![Java](https://img.shields.io/badge/Java-17+-orange?style=flat-square&logo=java)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.3-brightgreen?style=flat-square&logo=springboot)
![Bash](https://img.shields.io/badge/Bash-Scripts-black?style=flat-square&logo=gnubash)
![H2](https://img.shields.io/badge/H2-Database-blue?style=flat-square)
![Maven](https://img.shields.io/badge/Maven-3.x-red?style=flat-square)

---

## 📋 Description

Application Spring Boot démontrant l'**automatisation DevOps** via des scripts Bash.  
L'objectif est de gérer le cycle de vie complet d'une application sans IDE :
build, démarrage, arrêt, supervision et déploiement.

---

## 🏗️ Structure du projet
springbash/
├── src/
│   └── main/java/ma/ens/springbash/
│       ├── controller/
│       │   ├── HomeController.java
│       │   └── StudentController.java
│       ├── model/
│       │   └── Student.java
│       ├── repository/
│       │   └── StudentRepository.java
│       ├── service/
│       │   └── DataInitializer.java
│       └── SpringbashApplication.java
├── scripts/
│   ├── run.sh            # Démarrer l'application
│   ├── stop.sh           # Arrêter l'application
│   ├── logs.sh           # Afficher les logs
│   ├── deploy.sh         # Compiler et déployer le JAR
│   ├── healthcheck.sh    # Vérifier l'état de l'app
│   └── archive-logs.sh   # Archiver les logs
├── logs/
└── pom.xml

---

## ⚙️ Prérequis

- ✅ JDK 17+
- ✅ Maven 3.x
- ✅ Bash (Linux / macOS / Git Bash / WSL sur Windows)


## 🗄️ Console H2
<img width="1919" height="1028" alt="Capture d&#39;écran 2026-03-23 152635" src="https://github.com/user-attachments/assets/2e74656b-ca4d-4c2a-9c3a-669f8f8ba44d" />

---

## 🧪 Tests validés

| Test | Résultat |
|---|---|
| `localhost:8085` | ✅ Page d'accueil |
<img width="1919" height="531" alt="Capture d&#39;écran 2026-03-23 155739" src="https://github.com/user-attachments/assets/c1541575-0496-4e3e-9e0b-d52b0684c8a2" />

| `localhost:8085/api/students` | ✅ 3 étudiants |
<img width="1919" height="554" alt="Capture d&#39;écran 2026-03-23 155749" src="https://github.com/user-attachments/assets/534a9643-92be-4e65-b7dd-292821251221" />

| `localhost:8085/actuator/health` | ✅ UP |
<img width="1919" height="600" alt="Capture d&#39;écran 2026-03-23 155802" src="https://github.com/user-attachments/assets/c7dfab4d-f5fd-48f5-9a69-8660b51f109a" />

| `localhost:8085/h2-console` | ✅ Table STUDENTS |
<img width="1919" height="927" alt="Capture d&#39;écran 2026-03-23 155544" src="https://github.com/user-attachments/assets/5ed9b064-071f-40ed-b7d4-50fad44523f2" />


---

## 👨‍💻 Auteur

**Ayoub Moubssite**  
TP14 — Automatisation DevOps avec Spring Boot + Scripts Bash

---

> 💡 Ce TP prépare à la **conteneurisation Docker** et à l'**orchestration Kubernetes** — prochaines étapes DevOps.
