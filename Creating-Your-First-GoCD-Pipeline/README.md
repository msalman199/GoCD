<div align="center">

# 🚀 GoCD Pipeline-as-Code with REST API Automation

![GoCD](https://img.shields.io/badge/GoCD-94399E?style=for-the-badge&logo=gocd&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![YAML](https://img.shields.io/badge/YAML-CB171E?style=for-the-badge&logo=yaml&logoColor=white)
![REST API](https://img.shields.io/badge/REST%20API-009688?style=for-the-badge&logo=fastapi&logoColor=white)

</div>

---

## 📑 Table of Contents

- [📖 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🧠 Key Concepts](#-key-concepts)
- [🌍 Real-World Applications](#-real-world-applications)
- [🎯 Conclusion](#-conclusion)

---

## 📖 Overview

In this lab, you installed a **GoCD server and agent** from scratch, modeled a small **Python application** as a Git-based pipeline material, and defined a three-stage pipeline (**build → test → deploy**) using GoCD’s **YAML pipelines-as-code** format.

---

## 🏆 Key Accomplishments

- ✅ Installed a GoCD server and agent from scratch
- ✅ Modeled a Python application as a Git-based pipeline material
- ✅ Defined a three-stage build, test, and deploy pipeline in YAML
- ✅ Registered a config repository through the REST API
- ✅ Approved an agent and triggered a pipeline run
- ✅ Polled stage status and manually approved the gated deploy stage
- ✅ Diagnosed failures using server and agent logs and the agents/pipelines API endpoints

---

## 🧠 Key Concepts

| Term | Description |
|------|-------------|
| 🖥️ **GoCD Server** | Central component that schedules pipelines and serves the web UI and API |
| 🤖 **GoCD Agent** | Worker that executes the jobs assigned by the server |
| 📦 **Material** | Source, such as a Git repository, that a pipeline watches and fetches |
| 🧱 **Stage** | Ordered phase of a pipeline containing one or more jobs |
| ⚙️ **Job** | Set of tasks executed on a single agent |
| 🔧 **Task** | Individual command or action within a job |
| 📄 **Pipelines as Code** | Defining pipelines in version-controlled configuration files |
| 🗂️ **Config Repository** | Repository from which GoCD loads pipeline definitions |
| ✋ **Manual Approval** | Gate that holds a stage until someone releases it |

---

## 🌍 Real-World Applications

This workflow mirrors how real CI/CD systems separate **automated verification** from **controlled release** steps: build and test run as pipeline stages, while deployment waits for manual approval.

---

## 🎯 Conclusion

You have driven a complete GoCD pipeline lifecycle through the REST API. To extend this pipeline, consider:

- 📦 Adding a **fetch/artifact stage** that packages build output
- 🔔 Wiring in a **webhook** so commits to the `sample-app` repository trigger builds automatically
- 🗺️ Exploring the **Value Stream Map** in the web UI at `http://localhost:8153`

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Al%20Nafi-Cloud%20DevOps%20Labs-0A66C2?style=for-the-badge)

</div>
