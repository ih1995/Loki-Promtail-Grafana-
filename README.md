# Loki-Promtail-Grafana (LPG)

## Overview
The **Loki-Promtail-Grafana (LPG)** project provides a fully automated logging stack deployment built with **Docker Compose**. It launches three core services — **Grafana**, **Loki**, and **Promtail** — that together deliver centralized log collection, visualization, and analysis. The setup is designed for fast deployment, minimal manual setup, and full compatibility with Ubuntu 24.04 (Noble).

The project uses a dedicated Bash installation script (`Loki-Promtail-Grafana.sh`) to validate environment prerequisites, install dependencies if required, and finally launch all containers through Docker Compose. With one script execution, the full logging stack is brought online.

---

## Architecture
This stack is composed of three main services:

### 1. Grafana
- **Image:** `registry.homayouni.info/grafana/grafana:11.5.0-ubuntu`
- **Description:** Web-based analytics and monitoring dashboard used for data visualization.
- **Access:** Routed through Traefik, under a configured domain (e.g., `grafana.homayouni.info`).



### 2. Loki
- **Image:** `registry.homayouni.info/grafana/loki:latest`
- **Description:** Log aggregation system optimized for Grafana. Collects and indexes logs received from Promtail.
- **Access:** Routed via Traefik under `loki.homayouni.info`.



### 3. Promtail
- **Image:** `registry.homayouni.info/grafana/promtail:latest`
- **Description:** An agent that collects logs from local files (e.g., `/var/log`) and ships them to Loki.

---

## Requirements
- **Operating System:** Ubuntu 24.04 LTS (Noble)
- **Privileges:** Script must be run as the `root` user.
- **Components:**
  - Docker Engine
  - Docker Compose Plugin (auto-installed by script if missing)

The Bash script validates both root privileges and OS version automatically.

---

## Installation and Usage
1. **Clone or Obtain the Project Files:**
   ```bash
   git clone https://gitlab.homayouni.info/homayouni/loki-promtail-grafana -b main
   cd loki-promtail-grafana
   ```

2. **Run the Setup Script:**
   ```bash
   bash Loki-Promtail-Grafana.sh
   ```
   The script will:
   - Verify root privileges
   - Confirm that Ubuntu 24.04 (Noble) is installed
   - Check and install Docker if missing
   - Deploy all containers using the appropriate Docker Compose binary (`docker compose` or `docker-compose`)

Once finished, the three services will be running in the background.

---

## Configuration Notes
Before running the script or starting the stack manually, update `docker-compose.yml` to match your own domain names and configuration. Default routes are:
- Grafana → `grafana.homayouni.info`
- Loki → `loki.homayouni.info`

Each service is labeled with **Traefik routing rules**, enabling automatic reverse proxy discovery when used with Nginx-RP or other load balancers.

---

## Networking and Volumes
Two primary Docker networks are defined:
- **http_network** → Used for Traefik and external service exposure.
- **services_network** → Internal communication between Loki, Promtail, and Grafana.

Persistent volumes:
- **grafana** → Stores dashboards, configuration, and plugins.
- **loki** → Persists indexes and log chunks.

---

## Reverse Proxy Integration (Nginx-RP)
The LPG setup is designed to work behind your **Nginx Reverse Proxy project** (`nginx-rp`). The reverse proxy manages domain routing and HTTPS certificates. Ensure that the defined hostnames in the Docker Compose file align with domains configured in your Nginx setup.

---

## Maintenance and Upgrading
- To stop all services:
  ```bash
  docker compose -f docker-compose.yml down
  ```
- To update containers:
  ```bash
  docker compose -f docker-compose.yml pull
  docker compose -f docker-compose.yml up -d
  ```
- To view logs:
  ```bash
  docker compose logs -f
  ```

---

## 🧾 License

The Hand Project is licensed under the GNU General Public License v3.0 (GPL‑3.0).

You are free to use, modify, and distribute this software, provided that:
- All redistributions must include the same license and attribution.
- Any derivative work must be released under GPL‑3.0 as well.
- There is no warranty; this software is provided “as is”.

For full license terms, see: [https://www.gnu.org/licenses/gpl-3.0.txt](https://www.gnu.org/licenses/gpl-3.0.txt)

---

## 💡 Author Notes
This script is part of the **Homayouni.info Infrastructure Toolkit**, a collection of deployment and observability automation utilities designed for reliability and minimal user intervention.

---

## Credits
- **Developed and maintained** – *Iman Homayouni*  
- **Documentation** – *ChatGPT (OpenAI)*  
© 2025 Homayouni.info
