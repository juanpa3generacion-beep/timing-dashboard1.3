@echo off
echo Iniciando Sistema de Cronometraje...
echo.

:: Obtener IP local
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)

:found
:: Limpiar espacios
set IP=%IP: =%

echo Tu IP local es: %IP%
echo.
echo Para acceder desde tu celular:
echo http://%IP%:3000
echo.
echo Asegurate de que tu celular esta en la misma red WiFi
echo.
echo Presiona Ctrl+C para detener el servidor
echo ================================================
echo.

:: Iniciar Next.js
npm run dev
