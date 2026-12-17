FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# 1. Dipendenze base di sistema
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    git \
    bash \
    python3 \
    python3-pip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 2. Installazione Node.js 20
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*

# 3. Installazione Trivy Security Scanner
RUN curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b /usr/local/bin

# 4. Installazione Playwright (senza browser pesanti)
RUN npm install -g playwright

# 5. Installazione OpenHands CLI
RUN pip install --no-cache-dir openhands-ai --break-system-packages

# 6. Copia degli script centralizzati nella cartella standard del runner
COPY scripts/validate.sh /opt/scripts/validate.sh
COPY scripts/run-ai-qa.sh /opt/scripts/run-ai-qa.sh
COPY scripts/run-trivy.sh /opt/scripts/run-trivy.sh

# 7. Configurazione Entrypoint e permessi di esecuzione
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh /opt/scripts/*.sh

WORKDIR /workspace

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]