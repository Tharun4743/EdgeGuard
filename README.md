# 🛡️ EdgeGuard

**Offline Edge-AI intrusion detection system and National Security Operations Centre (NSOC) portal for zero-day cyberattack detection on automotive CAN networks.**

[![Java](https://img.shields.io/badge/Backend-Java_17_Spring_Boot_3.3.5-6DB33F?style=flat-square&logo=springboot&logoColor=white)](https://spring.io/projects/spring-boot)
[![ONNX Runtime](https://img.shields.io/badge/Inference-ONNX_Runtime_1.17.1-005CED?style=flat-square&logo=onnx&logoColor=white)](https://onnxruntime.ai/)
[![React](https://img.shields.io/badge/Frontend-React_19_%2B_Vite-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)
[![TypeScript](https://img.shields.io/badge/Language-TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![Electron](https://img.shields.io/badge/Desktop-Electron_45-47848F?style=flat-square&logo=electron&logoColor=white)](https://www.electronjs.org/)
[![Python](https://img.shields.io/badge/ML_Sidecar-Python_%2B_Scikit--Learn-3776AB?style=flat-square&logo=python&logoColor=white)](https://scikit-learn.org/)
[![License](https://img.shields.io/badge/License-Proprietary-DC2626?style=flat-square)](LICENSE.md)

📄 **[Technical Report (PDF)](REPORT.pdf)** · 🏗️ **[Architecture Docs](docs/ARCHITECTURE.md)** · 📊 **[Benchmarks](docs/BENCHMARKS.md)**

---

## 🖥️ Visual & Architecture Preview

> **System Topology Note:** EdgeGuard operates offline without external cloud dependencies—combining a Python ML training and ONNX export sidecar, an embedded Java Spring Boot + ONNX Runtime inference engine, and a real-time React 19 NSOC dashboard packaged for standalone desktop use with Electron 45.

```mermaid
graph LR
    ML["Python ML Sidecar (ml-sidecar/)<br/>Scikit-Learn RandomForest + SMOTE<br/>13 Canonical CAN Features -> model.onnx"] -->|ONNX Export + Top-5 ID Config| BE["Java 17 Spring Boot 3.3.5 (backend/)<br/>OnnxInferenceService (ONNX Runtime 1.17.1)<br/>SimulationService + REST /api/predict"]
    BE -->|STOMP WebSocket /ws/alerts -> /topic/alerts| FE["React 19 + Recharts NSOC UI (frontend/)<br/>Live KPI Strip, 60s Traffic Timeline,<br/>Incident Register & Raw Packet Table"]
    FE -.->|Packaged Runtime| EL["Electron 45 Desktop App (desktop/)<br/>Offline Standalone Execution"]
```

---

## ✨ Key Features

- **Embedded ONNX Edge-AI Inference**: Runs a `RandomForestClassifier` exported via `skl2onnx` directly inside the Java 17 / Spring Boot 3.3.5 backend using Microsoft ONNX Runtime (`1.17.1`), classifying automotive CAN frames across `Normal`, `DoS`, `Fuzzy`, and `Spoofing` classes with sub-millisecond evaluation (`0.11 ms` average ML inference latency; `0.21 ms` mean end-to-end ingestion latency).
- **13-Feature Streaming Extraction with Cross-Language Parity**: Extracts 13 canonical CAN features in real time—`CAN_ID_INT`, `DLC`, `Time_Delta`, Shannon `Payload_Entropy`, `Byte_Variance`, `Hamming_Weight`, sliding-window `ID_Freq_50`, `Inter_Arrival_Var`, and top-5 CAN ID indicators—verified for numerical parity between Python (`ml-sidecar/features.py`) and Java (`OnnxInferenceService.java`).
- **Real-Time STOMP Telemetry & Validated REST API**: Broadcasts classified CAN frames and anomaly scores over STOMP WebSockets (`/ws/alerts` -> `/topic/alerts`) via `SimulationService` (supporting dataset CSV replay with automatic synthetic CAN traffic fallback), alongside strict hex/DLC-validated `POST /api/predict` inference.
- **NSOC Monitoring Console**: Built with React 19, TypeScript, Tailwind CSS v4, and Recharts, providing live operational status escalation (`OPERATIONAL`, `ELEVATED`, `CRITICAL`, `INACTIVE`), KPI telemetry, a 60-second normal-vs-attack traffic timeline, threat breakdowns, an incident register, and a live raw packet inspection table.
- **Offline Desktop Packaging & Chronological Evaluation**: Bundles the React console and Spring Boot JAR inside an Electron 45 desktop shell (`desktop/`), trained and audited with strict chronological splitting to eliminate temporal leakage (`70.08%` multi-class accuracy, `0.7585` macro F1, `0.9679` Normal F1) and backed by JUnit/MockMvc, Vitest, parity, secret-scan, and 54-case E2E integration suites.

---

## 🛠️ Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Backend & Inference** | Java 17, Spring Boot 3.3.5, Spring WebSocket (STOMP), Microsoft ONNX Runtime 1.17.1, Jackson, Maven |
| **Frontend Dashboard** | React 19, TypeScript, Vite 8, Tailwind CSS v4, Recharts 3, `@stomp/stompjs`, Lucide React |
| **Desktop Packaging** | Electron 45, Electron Builder |
| **ML & Feature Pipeline** | Python, scikit-learn, `skl2onnx`, ONNX Runtime, imbalanced-learn (SMOTE), NumPy, Pandas, Joblib |
| **Testing & QA** | JUnit 5 & Spring MockMvc, Vitest & React Testing Library, Python Parity / E2E / Secret-Scan Suites |

---

## 👤 Author & Links

<table border="0" itemscope itemtype="https://schema.org/Person">
  <tr>
    <td width="130" align="center" valign="middle">
      <img src="https://github.com/Tharun4743.png" width="105" style="border-radius: 6px;" alt="Tharunkumar K — Full Stack Developer & AI Systems Engineer at V.S.B. Engineering College" title="Tharunkumar K — V.S.B. Engineering College (VSBEC)" itemprop="image" />
    </td>
    <td>
      <h3 itemprop="name">Tharunkumar K</h3>
      <p>
        <b itemprop="jobTitle">Full-Stack Systems Engineer &amp; AI/ML Developer</b> | <b>V.S.B. Engineering College (VSBEC)</b><br/>
        🎓 <b>B.Tech in Information Technology</b> — <b>V.S.B. Engineering College, Karur</b> (Batch 2024–2028)<br/>
        💼 <b>Full-Stack Engineering Intern</b> — <b>Neura Global</b> (Certificate ID: <code>NG/SIP/2026/015</code>) · <b>Software Intern</b> — <b>Infosys Springboard</b><br/>
        🏆 <b>1st Place Winner</b> — <b>Code Thugs 2K26</b> | 🥉 <b>3rd Prize</b> — <b>Neural Minds AI/ML Hackathon</b><br/>
        🇮🇳 <b>National Finalist</b> — <b>Odoo × NMIT 2026 &amp; India Innovates 2026</b> | 🚀 <b>SIH 2025 &amp; 2026 Top 50 Nominee</b>
      </p>
      <p>
        🚀 <b>Flagship Engineering Systems:</b><br/>
        • ⚡ <b>GOAT Code Editor (GOAT-CE)</b> — Real-Time Collaborative Web IDE, WebRTC Voice Mesh &amp; AI &nbsp;<a href="https://github.com/Tharun4743/GOAT-CE"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://goatcode-editor.onrender.com"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🏛️ <b>VSBEC IT Vault (TaskManager)</b> — Institutional Task Governance, Coding Sandbox &amp; LeetCode/GitHub Sync &nbsp;<a href="https://github.com/Tharun4743/taskmanager"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://taskmanagervsbec.vercel.app/"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        <a href="https://tharunkumark4743.netlify.app/"><img src="https://img.shields.io/badge/Portfolio-0284c7?style=flat-square&logo=googlechrome&logoColor=white" alt="Portfolio" /></a>&nbsp;
        <a href="https://github.com/Tharun4743"><img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" /></a>&nbsp;
        <a href="https://www.linkedin.com/in/tharunkumark4743"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>&nbsp;
        <a href="https://leetcode.com/u/Tharunkumar__K/"><img src="https://img.shields.io/badge/LeetCode-FFA116?style=flat-square&logo=leetcode&logoColor=white" alt="LeetCode" /></a>&nbsp;
        <a href="mailto:tharunkumark42007@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email" /></a>
      </p>
    </td>
  </tr>
</table>

---

## 🔒 License

This project is proprietary software governed by [LICENSE.md](LICENSE.md). All rights reserved by **Tharunkumar K**.

<!--
SEO & Recruiter Metadata — EdgeGuard
Project: EdgeGuard — Offline Edge-AI Intrusion Detection System & NSOC Portal for Automotive CAN Networks
Author: Tharunkumar K (Full-Stack Systems Engineer & AI/ML Developer, V.S.B. Engineering College, Karur)
Domain: Automotive Cybersecurity, Controller Area Network (CAN Bus) IDS, Edge AI, Embedded Machine Learning, Real-Time Telemetry
Core Stack: Java 17, Spring Boot 3.3.5, ONNX Runtime 1.17.1, STOMP WebSockets, React 19, TypeScript, Tailwind CSS v4, Recharts, Electron 45, Python, Scikit-Learn, skl2onnx
Capabilities: Sub-millisecond ONNX inference, 13-feature streaming CAN extraction with Python-Java numerical parity, DoS/Fuzzy/Spoofing detection, NSOC live dashboard, offline desktop packaging
-->