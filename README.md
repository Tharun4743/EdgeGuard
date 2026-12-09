# EdgeGuard — Spring Boot + ONNX Runtime + React Telemetry Platform

[![Java](https://img.shields.io/badge/Backend-Java_17_Spring_Boot_3.3-6DB33F?style=flat-square&logo=springboot&logoColor=white)](https://spring.io/projects/spring-boot)
[![React](https://img.shields.io/badge/Frontend-React_19_%2B_Vite-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)

A multi-service telemetry and anomaly-detection platform combining a **Java 17 Spring Boot 3.3.5** backend (`backend/pom.xml` with WebSocket + ONNX Runtime), a **React 19 + Vite + Tailwind v4 + Recharts + STOMP** dashboard (`frontend/`), and Python ML training scripts (`ml-sidecar/`).

---

## ⚙️ Technical Approach & System Architecture

```mermaid
graph TD
    FE["React 19 + Recharts + STOMP (frontend/)"] --> BE["Spring Boot 3.3.5 + WebSocket + ONNX (backend/)"]
    ML["Python ML Training Scripts (ml-sidecar/)"] --> BE
```

---

## 🔒 License

Governed by [LICENSE.md](LICENSE.md). • [Technical Report](REPORT.pdf)
