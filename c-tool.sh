#!/bin/bash

# =====================
# Configuración
# =====================
LOG_FILE="/tmp/c_tool.log"
VERBOSE=false

# =====================
# Colores ANSI
# =====================
RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[0;33m"
BLUE="\033[0;34m"
NC="\033[0m"

# =====================
# Utilidades
# =====================
clear_line() {
    printf "\r\033[K"
}

timestamp() {
    date +%s%N
}

elapsed() {
    local start=$1
    local end=$2
    awk "BEGIN { printf \"%.2f\", ($end-$start)/1000000000 }"
}

spinner() {
    local pid=$1
    local label=$2
    local spin='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'
    local i=0

    while kill -0 "$pid" 2>/dev/null; do
        printf "\r${BLUE}[%s]${NC} %s %s" "$label" "${spin:i++%${#spin}:1}" "Procesando…"
        sleep 0.1
    done
}

run_with_spinner() {
    local label=$1
    shift

    local start=$(timestamp)

    if $VERBOSE || [ "$label" = "RUN" ]; then
        "$@" &
    else
        "$@" > "$LOG_FILE" 2>&1 &
    fi

    local pid=$!
    spinner "$pid" "$label"
    wait "$pid"
    local status=$?
    local end=$(timestamp)

    clear_line

    if [ $status -eq 0 ]; then
        echo -e "${GREEN}[$label] ✔ Completado en $(elapsed $start $end)s${NC}"
        # si NO es verbose y NO es run, no mostramos nada
        if ! $VERBOSE && [ "$label" != "RUN" ]; then
            : # nada
        fi
    else
        echo -e "${RED}[$label] ✖ Error${NC}"
        echo -e "${YELLOW}--- salida ---${NC}"
        cat "$LOG_FILE"
        rm -f "$LOG_FILE"
        exit $status
    fi

    rm -f "$LOG_FILE"
}

# =====================
# Argumentos
# =====================
if [[ "$*" == *"--verbose"* ]]; then
    VERBOSE=true
fi

# =====================
# Comandos
# =====================
case "$1" in
    build)
        run_with_spinner BUILD make --no-print-directory
        ;;
    run)
        run_with_spinner RUN make --no-print-directory run
        ;;
    clean)
        echo -e "${YELLOW}[CLEAN] limpiando…${NC}"
        make clean
        ;;
    debug)
        run_with_spinner DEBUG make --no-print-directory \
            CFLAGS="-g -Wall -Wextra -std=c11"
        ;;
    *)
        echo "uso: c {build|run|clean|debug} [--verbose]"
        ;;
esac
