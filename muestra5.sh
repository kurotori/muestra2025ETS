#!/bin/bash

clear

# 1. Ejecutar el comando en segundo plano y capturar su PID (Process ID)
bash -c duf
bash ./muestra7.sh &
PID=$! # Captura el PID del último comando ejecutado en segundo plano

# 2. Esperar el tiempo máximo
sleep 15

# 3. Verificar si el proceso sigue activo
# Usamos 'ps -p $PID' para verificar el PID. La salida se redirige a /dev/null
# y solo nos interesa el código de salida ($?).
if ps -p $PID > /dev/null; then
    echo "El comando no terminó. Matando proceso (PID: $PID)..."
    # Enviar la señal SIGTERM (15) para una terminación suave
    kill $PID 2>/dev/null
    # Esperar un poco para que el proceso termine
    sleep 1 
    
    # Verificar de nuevo por si SIGTERM falló, y si aún sigue activo, forzar el cierre (SIGKILL)
    if ps -p $PID > /dev/null; then
            echo "Terminación suave fallida. Matando forzosamente (SIGKILL)..."
            kill -9 $PID 2>/dev/null
    fi
fi

bash ./muestra6.sh