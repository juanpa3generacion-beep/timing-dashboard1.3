# Cómo Acceder a la App desde tu Celular

## Opción 1: Red Local WiFi (Más Fácil - Sin Internet)

Esta es la forma más rápida si tu celular y computadora están en la misma red WiFi.

### Paso 1: Ejecutar la app en tu computadora
```bash
npm install
npm run dev
```

### Paso 2: Obtener tu IP local

**En Windows:**
1. Abre CMD o PowerShell
2. Ejecuta: `ipconfig`
3. Busca "Dirección IPv4" (ejemplo: 192.168.1.10)

**En Mac/Linux:**
1. Abre Terminal
2. Ejecuta: `ifconfig` o `ip addr`
3. Busca tu IP local (ejemplo: 192.168.1.10)

**Forma fácil (cualquier sistema):**
Cuando ejecutes `npm run dev`, Next.js mostrará algo como:
```
- Local:        http://localhost:3000
- Network:      http://192.168.1.10:3000
```

### Paso 3: Acceder desde el celular
1. Asegúrate de que tu celular está conectado a la **misma red WiFi**
2. Abre el navegador en tu celular (Chrome o Safari)
3. Escribe la dirección que aparece en "Network" (ejemplo: `http://192.168.1.10:3000`)
4. ¡Listo! Ya puedes instalar la app desde el banner

---

## Opción 2: Netlify (Hosting Gratuito en Internet)

### Paso 1: Crear cuenta en Netlify
1. Ve a https://www.netlify.com
2. Regístrate gratis con email o GitHub

### Paso 2: Desplegar la app

**Método A: Drag & Drop (Más Fácil)**
1. En tu computadora, ejecuta:
```bash
npm install
npm run build
```
2. Se creará una carpeta llamada `.next`
3. Ve a https://app.netlify.com/drop
4. Arrastra la carpeta completa del proyecto
5. Netlify te dará una URL pública (ejemplo: `mi-app-123.netlify.app`)

**Método B: Netlify CLI**
```bash
npm install -g netlify-cli
netlify login
netlify deploy --prod
```

### Paso 3: Acceder desde celular
1. Abre la URL que te dio Netlify en tu celular
2. Instala la app con el botón "Instalar Ahora"

---

## Opción 3: GitHub Pages (Si tienes GitHub)

### Paso 1: Subir código a GitHub
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/TU_REPO.git
git push -u origin main
```

### Paso 2: Configurar GitHub Pages
1. Ve a tu repositorio en GitHub
2. Settings → Pages
3. Source: Deploy from branch
4. Branch: main → Save

### Paso 3: Acceder
Tu app estará en: `https://TU_USUARIO.github.io/TU_REPO`

---

## Opción 4: Usar ngrok (Túnel temporal)

Si solo necesitas probar rápidamente:

### Paso 1: Instalar ngrok
1. Ve a https://ngrok.com y regístrate gratis
2. Descarga ngrok
3. Descomprímelo

### Paso 2: Crear túnel
```bash
# Terminal 1: Ejecutar la app
npm run dev

# Terminal 2: Crear túnel
./ngrok http 3000
```

### Paso 3: Usar URL
ngrok te dará una URL pública (ejemplo: `https://abc123.ngrok.io`)
Abre esa URL en tu celular

**Nota:** La URL de ngrok cambia cada vez que lo ejecutas (en versión gratuita)

---

## ¿Cuál opción usar?

- **Para desarrollo/pruebas:** Opción 1 (Red Local WiFi) ✅ MÁS FÁCIL
- **Para compartir con otros o uso permanente:** Opción 2 (Netlify) ✅ RECOMENDADO
- **Si tienes GitHub:** Opción 3 (GitHub Pages)
- **Para pruebas rápidas sin configuración:** Opción 4 (ngrok)

---

## Solución de Problemas

### "No puedo acceder desde el celular (Opción 1)"
- Verifica que ambos dispositivos están en la misma red WiFi
- Desactiva el firewall temporalmente en tu computadora
- Asegúrate de usar la IP correcta (no localhost)

### "El banner de instalación no aparece"
- Usa Chrome en Android o Safari en iOS
- La app debe estar en HTTPS (todas las opciones excepto red local)
- Para red local, algunos navegadores no permiten PWA en HTTP

### "Bluetooth no funciona"
- Web Bluetooth requiere HTTPS o localhost
- En producción (Netlify), funcionará perfectamente
- En red local, usa `https://` con certificado autofirmado o localhost

---

## Recomendación Final

Para la mejor experiencia:
1. **Desarrollo/Pruebas:** Usa la Opción 1 (Red Local)
2. **Producción:** Despliega en Netlify (Opción 2) para tener una URL permanente con HTTPS

Con Netlify tendrás:
- ✅ URL permanente
- ✅ HTTPS automático
- ✅ Bluetooth funcionando
- ✅ PWA instalable
- ✅ Totalmente gratis
