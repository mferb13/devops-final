
#!/bin/bash

# Proyecto final DevOps - estudiante34

set -u

CARPETA_REPORTES="reportes"
IMAGEN_API="est34_api"
URL_HEALTH="http://localhost:8034/health"

mkdir -p "$CARPETA_REPORTES"

echo "===================================="
echo "   ANALISIS DE SEGURIDAD DEVOPS"
echo "===================================="

# 1. GITLEAKS: detectar secretos
echo "[1/5] Ejecutando Gitleaks..."
docker run --rm \
  -v "$PWD:/repo" \
  ghcr.io/gitleaks/gitleaks:latest \
  detect --source=/repo --report-format=json \
  --report-path=/repo/reportes/gitleaks.json \
  --exit-code=0

# 2. SEMGREP: analisis estatico
echo "[2/5] Ejecutando Semgrep..."
docker run --rm \
  -v "$PWD:/src" \
  semgrep/semgrep:latest \
  semgrep scan --config auto /src \
  --json --output /src/reportes/semgrep.json

# 3. SYFT: inventario SBOM
echo "[3/5] Ejecutando Syft..."
if docker image inspect "$IMAGEN_API" >/dev/null 2>&1; then
  docker run --rm \
    -v /var/run/docker.sock:/var/run/docker.sock \
    anchore/syft:latest \
    "$IMAGEN_API" -o json > "$CARPETA_REPORTES/syft.json"
else
  echo "No existe la imagen $IMAGEN_API. Se omite Syft."
fi

# 4. TRIVY: vulnerabilidades
echo "[4/5] Ejecutando Trivy..."
if docker image inspect "$IMAGEN_API" >/dev/null 2>&1; then
  docker run --rm \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v "$HOME/.cache/trivy:/root/.cache/" \
    -v "$PWD/reportes:/reportes" \    
aquasec/trivy:latest \
    image --skip-db-update --format json \
    --output /reportes/trivy.json "$IMAGEN_API"
else
  echo "No existe la imagen $IMAGEN_API. Se omite Trivy."
fi

# 5. HADOLINT: revisar Dockerfile
echo "[5/5] Ejecutando Hadolint..."
docker run --rm \
  -i hadolint/hadolint:latest \
  < Dockerfile > "$CARPETA_REPORTES/hadolint.txt" || true

echo "Analisis de seguridad finalizado."

# MONITOREO
monitorear() {
  echo "===================================="
  echo "       MONITOREO DE LA API"
  echo "===================================="

  {
    echo "Fecha: $(date)"
    echo "Estado de /health:"
    curl -sS --max-time 5 "$URL_HEALTH" || echo "API no disponible"

    echo ""
    echo "Estado de contenedores:"
    docker ps -a --filter "name=est34"

    echo ""
    echo "Ultimos registros de la API:"
    docker logs --tail 10 est34_api 2>&1 || true

    echo "------------------------------------"
  } | tee -a monitoreo.log
}

# Ejecutar monitoreo cuando se indique como argumento

#!/bin/bash

# Proyecto final DevOps - estudiante34

set -u

CARPETA_REPORTES="reportes"
IMAGEN_API="est34_api"
URL_HEALTH="http://localhost:8034/health"

mkdir -p "$CARPETA_REPORTES"

echo "===================================="
echo "   ANALISIS DE SEGURIDAD DEVOPS"
echo "===================================="

# 1. GITLEAKS: detectar secretos
echo "[1/5] Ejecutando Gitleaks..."
docker run --rm \
  -v "$PWD:/repo" \
  ghcr.io/gitleaks/gitleaks:latest \
  detect --source=/repo --report-format=json \
  --report-path=/repo/reportes/gitleaks.json \
  --exit-code=0

# 2. SEMGREP: analisis estatico
echo "[2/5] Ejecutando Semgrep..."
docker run --rm \
  -v "$PWD:/src" \
  semgrep/semgrep:latest \
  semgrep scan --config auto /src \
  --json --output /src/reportes/semgrep.json

# 3. SYFT: inventario SBOM
echo "[3/5] Ejecutando Syft..."
if docker image inspect "$IMAGEN_API" >/dev/null 2>&1; then
  docker run --rm \
    -v /var/run/docker.sock:/var/run/docker.sock \
    anchore/syft:latest \
    "$IMAGEN_API" -o json > "$CARPETA_REPORTES/syft.json"
else
  echo "No existe la imagen $IMAGEN_API. Se omite Syft."
fi

# 4. TRIVY: vulnerabilidades
echo "[4/5] Ejecutando Trivy..."
if docker image inspect "$IMAGEN_API" >/dev/null 2>&1; then
  docker run --rm \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v "$HOME/.cache/trivy:/root/.cache/" \
    aquasec/trivy:latest \
    image --skip-db-update --format json \
    --output /reportes/trivy.json "$IMAGEN_API"
else
  echo "No existe la imagen $IMAGEN_API. Se omite Trivy."
fi

# 5. HADOLINT: revisar Dockerfile
echo "[5/5] Ejecutando Hadolint..."
docker run --rm \
  -i hadolint/hadolint:latest \
  < Dockerfile > "$CARPETA_REPORTES/hadolint.txt" || true

echo "Analisis de seguridad finalizado."

# MONITOREO
monitorear() {
  echo "===================================="
  echo "       MONITOREO DE LA API"
  echo "===================================="

  {
    echo "Fecha: $(date)"
    echo "Estado de /health:"
    curl -sS --max-time 5 "$URL_HEALTH" || echo "API no disponible"

    echo ""
    echo "Estado de contenedores:"
    docker ps -a --filter "name=est34"

    echo ""
    echo "Ultimos registros de la API:"
    docker logs --tail 10 est34_api 2>&1 || true

    echo "------------------------------------"
  } | tee -a monitoreo.log
}

# Ejecutar monitoreo cuando se indique como argumento
if [ "${1:-}" = "monitorear" ]; then
  monitorear
fi
if [ "${1:-}" = "monitorear" ]; then
  monitorear
fi
