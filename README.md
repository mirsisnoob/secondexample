# Word Slice — Android (APK)

Juego de mecanografía convertido en app Android con Capacitor. Funciona 100% sin internet.

## Obtener el APK (sin instalar nada en tu PC) — GitHub

1. Crea una cuenta gratis en https://github.com
2. Crea un repositorio nuevo, **Public** (público), por ejemplo `word-stack`.
3. En el repositorio pulsa **Add file → Upload files** y **arrastra todo el contenido de esta carpeta**
   (incluida la carpeta oculta `.github`; arrástrala desde el explorador, no uses el selector de archivos).
4. Pulsa **Commit changes**.
5. Ve a la pestaña **Actions**: verás "Build Android APK" ejecutándose (tarda ~5-8 min).
   Si no arranca solo: Actions → Build Android APK → **Run workflow**.
6. Al terminar, entra a **Releases** (columna derecha del repo) → descarga `WordSlice.apk`.
   Hazlo directamente desde el navegador de tu celular.
7. En el celular abre el archivo y acepta **"Instalar apps de orígenes desconocidos"** cuando Android lo pida.

## Alternativa: instalar sin APK (PWA)
Sube la carpeta `www` a Netlify/GitHub Pages, ábrela en Chrome del celular → menú ⋮ → **Instalar app**.

## Compilar en tu PC (opcional)
Requisitos: Node 22, JDK 21, Android Studio (SDK).
```
npm install
npx cap add android
bash scripts/prepare-android.sh
npx cap sync android
cd android && ./gradlew assembleDebug
```
APK: `android/app/build/outputs/apk/debug/app-debug.apk`

## Notas
- Orientación vertical bloqueada; al abrir el teclado la pantalla se ajusta para que se vea toda la pila.
- Se usan las fuentes del sistema (sin Google Fonts) para funcionar offline.
- Es un APK "debug": instalable directamente. Para Google Play hace falta firmarlo como release (AAB).
