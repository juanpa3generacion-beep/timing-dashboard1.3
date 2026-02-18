# Guía de Despliegue Web - Sistema de Cronometraje

Esta guía te ayudará a publicar tu aplicación en internet GRATIS para que esté disponible 24/7 desde cualquier dispositivo.

## 🌟 Opción 1: Netlify (MÁS FÁCIL - RECOMENDADA)

**Ventajas:** Configuración en 2 minutos, SSL gratis, dominio incluido, 100% gratuito

### Pasos:

1. **Crear cuenta en Netlify**
   - Ve a https://www.netlify.com
   - Haz clic en "Sign up" (Registrarse)
   - Puedes registrarte con email, GitHub, GitLab o Bitbucket

2. **Subir tu proyecto**
   
   **Método A - Arrastrar y soltar (sin Git):**
   - Descarga el código del proyecto como ZIP desde v0
   - Abre la terminal en la carpeta del proyecto
   - Ejecuta:
     ```bash
     npm install
     npm run build
     ```
   - En Netlify, haz clic en "Add new site" → "Deploy manually"
   - Arrastra la carpeta `.next` a Netlify
   - ¡Listo! Te dará una URL como `tu-app.netlify.app`

   **Método B - Con Git (recomendado):**
   - Sube tu código a GitHub (gratis en https://github.com)
   - En Netlify: "Add new site" → "Import from Git"
   - Conecta tu repositorio de GitHub
   - Configuración automática (ya está en `netlify.toml`)
   - Haz clic en "Deploy"
   - ¡Listo! URL automática

3. **Personalizar dominio (opcional)**
   - En Netlify: "Site settings" → "Domain management"
   - Puedes cambiar el subdominio: `tu-nombre.netlify.app`
   - O conectar tu propio dominio personalizado

4. **Acceder desde cualquier dispositivo**
   - Comparte la URL con quien quieras
   - Los usuarios pueden instalar la PWA desde esa URL
   - Funciona en celular, tablet, laptop, etc.

---

## 🚀 Opción 2: Render

**Ventajas:** 750 horas gratis al mes, SSL incluido, muy fácil

### Pasos:

1. **Crear cuenta**
   - Ve a https://render.com
   - Registrate gratis (con GitHub, GitLab o email)

2. **Desplegar**
   - Sube tu código a GitHub
   - En Render: "New +" → "Web Service"
   - Conecta tu repositorio
   - Render detecta automáticamente la configuración (`render.yaml`)
   - Haz clic en "Create Web Service"
   - Espera 2-3 minutos
   - ¡Listo! URL: `tu-app.onrender.com`

3. **Nota importante**
   - El plan gratuito "duerme" después de 15 minutos sin uso
   - La primera carga después de dormir toma 30-60 segundos
   - Luego funciona normal

---

## 🛤️ Opción 3: Railway

**Ventajas:** $5 de crédito gratis al mes, muy rápido, buena interfaz

### Pasos:

1. **Crear cuenta**
   - Ve a https://railway.app
   - Registrate con GitHub

2. **Desplegar**
   - Haz clic en "New Project"
   - Selecciona "Deploy from GitHub repo"
   - Conecta tu repositorio
   - Railway detecta Next.js automáticamente
   - Haz clic en "Deploy Now"
   - Te da una URL: `tu-app.up.railway.app`

3. **Configuración (opcional)**
   - Puedes agregar un dominio personalizado gratis
   - Monitoreo de recursos incluido

---

## ☁️ Opción 4: Cloudflare Pages

**Ventajas:** Red global CDN, ultra rápido, ilimitado gratis

### Pasos:

1. **Crear cuenta**
   - Ve a https://pages.cloudflare.com
   - Registrate gratis

2. **Desplegar**
   - Conecta tu repositorio de GitHub
   - Configuración de build:
     - Build command: `npm run build`
     - Build output directory: `.next`
     - Root directory: `/`
   - Haz clic en "Save and Deploy"
   - URL: `tu-app.pages.dev`

---

## 📋 Preparación del Código (Antes de Subir)

Si aún no has subido tu código a GitHub:

1. **Crear repositorio en GitHub**
   ```bash
   # En la carpeta de tu proyecto:
   git init
   git add .
   git commit -m "Initial commit - Sistema de Cronometraje"
   ```

2. **Subir a GitHub**
   - Ve a https://github.com/new
   - Crea un nuevo repositorio
   - Copia los comandos que te da GitHub:
   ```bash
   git remote add origin https://github.com/tu-usuario/tu-repo.git
   git branch -M main
   git push -u origin main
   ```

---

## 🔧 Configuración de Permisos de Bluetooth

**Importante:** Para que el Bluetooth funcione en la web app, necesitas:

1. **HTTPS obligatorio:** Todas las plataformas mencionadas dan HTTPS gratis ✅
2. **Permisos en el navegador:** Los usuarios deben dar permiso al Bluetooth
3. **Navegadores compatibles:**
   - ✅ Chrome (Android)
   - ✅ Edge (Android)
   - ✅ Safari 16.4+ (iOS/iPadOS)
   - ❌ Firefox (no soporta Web Bluetooth aún)

---

## 📱 Instalación como App (PWA)

Una vez desplegada:

1. **Android (Chrome/Edge):**
   - Abre la URL de tu app
   - Presiona el banner "Instalar Ahora" que aparece
   - O menú (⋮) → "Instalar app"

2. **iOS/iPad (Safari):**
   - Abre la URL de tu app
   - Presiona el botón de compartir
   - "Agregar a pantalla de inicio"

3. **Computadora:**
   - En Chrome: ícono de + en la barra de direcciones
   - "Instalar Sistema de Cronometraje"

---

## 🆘 Problemas Comunes

### "Build failed" en el despliegue
```bash
# Asegúrate de que estos archivos existan:
- package.json (con todas las dependencias)
- next.config.js
- tsconfig.json
```

### Bluetooth no funciona
- ✅ Verifica que estés usando HTTPS (no HTTP)
- ✅ Usa Chrome o Edge en Android
- ✅ Acepta los permisos cuando el navegador lo pida

### La app se ve en blanco
- Revisa la consola del navegador (F12 → Console)
- Verifica que el build se completó correctamente

---

## 🎯 Recomendación Final

**Para empezar rápido:** Netlify (Método A - arrastrar y soltar)
**Para producción seria:** Netlify con GitHub (actualizaciones automáticas)
**Si tienes GitHub ya:** Cualquiera de las opciones funciona excelente

Todas son GRATIS y te dan:
- ✅ URL pública permanente
- ✅ HTTPS incluido
- ✅ Disponible 24/7
- ✅ Acceso desde cualquier dispositivo
- ✅ Instalable como app (PWA)

---

## 📞 Compartir tu App

Una vez desplegada, simplemente comparte la URL:
- `https://tu-app.netlify.app`
- Los usuarios la abren en su navegador
- Pueden instalarla como app con un clic
- ¡Todos pueden usarla simultáneamente!
