# Cómo Instalar la App en tu Celular

Esta aplicación es una PWA (Progressive Web App) que puedes instalar en tu celular como si fuera una app nativa.

## Para Android (Chrome/Edge)

1. Abre la aplicación en Chrome o Edge
2. Busca el icono de "Instalar app" o tres puntos en la esquina superior derecha
3. Selecciona "Agregar a pantalla de inicio" o "Instalar app"
4. Confirma la instalación
5. La app aparecerá en tu pantalla de inicio como cualquier otra aplicación

**Alternativa:**
- En el menú del navegador (⋮), selecciona "Instalar aplicación"
- O busca el banner de instalación que aparece automáticamente

## Para iOS (Safari)

1. Abre la aplicación en Safari
2. Toca el botón de compartir (icono de cuadrado con flecha hacia arriba)
3. Desplázate y selecciona "Agregar a pantalla de inicio"
4. Personaliza el nombre si lo deseas
5. Toca "Agregar"
6. La app aparecerá en tu pantalla de inicio

## Ventajas de Instalar la App

- **Acceso directo**: Icono en tu pantalla de inicio
- **Pantalla completa**: Sin barras del navegador
- **Mejor rendimiento**: Optimizada para dispositivos móviles
- **Funciona sin conexión**: Los datos se guardan localmente
- **Notificaciones**: Preparada para recibir notificaciones (si se implementan)

## Requisitos

### Android
- Chrome 86+ o Edge 86+
- Android 5.0 o superior

### iOS
- Safari en iOS 16.4 o superior
- iPhone con iOS 16.4+

## Características PWA Implementadas

- ✅ Manifest.json configurado
- ✅ Service Worker para funcionamiento offline
- ✅ Iconos adaptativos 192x192 y 512x512
- ✅ Optimización para pantalla completa
- ✅ Tema personalizado
- ✅ Orientación portrait por defecto
- ✅ Almacenamiento local (localStorage)
- ✅ Web Bluetooth API para ESP32

## Desinstalar la App

### Android
- Mantén presionado el icono de la app
- Selecciona "Desinstalar" o "Información de la app" → "Desinstalar"

### iOS
- Mantén presionado el icono de la app
- Selecciona "Eliminar app"
- Confirma "Eliminar de pantalla de inicio"

## Solución de Problemas

**No aparece la opción de instalar:**
- Asegúrate de estar usando HTTPS (o localhost para desarrollo)
- Verifica que tu navegador soporte PWA
- Intenta recargar la página

**La app no funciona offline:**
- La primera vez necesitas conexión para cargar los recursos
- Los datos de atletas y carreras se guardan localmente

**Bluetooth no funciona:**
- Asegúrate de tener Bluetooth activado
- Otorga permisos de Bluetooth al navegador
- En iOS 16.4+, Safari ahora soporta Web Bluetooth

## Notas Técnicas

- Los datos se guardan en el navegador usando localStorage
- La exportación a Excel funciona en la versión instalada
- La conexión Bluetooth requiere HTTPS (excepto en localhost)
