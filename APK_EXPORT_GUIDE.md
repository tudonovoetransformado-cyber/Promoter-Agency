# 📥 Guia de Download/Exportação da APK - Promoter-Agency

## Opções para Obter a APK Compilada

---

## ✅ Opção 1: Acessar Arquivo Direto (Recomendado)

Após o build ser concluído no Android Studio, o arquivo APK fica salvo localmente.

### Caminho da Pasta:
```
android/app/build/outputs/apk/debug/app-debug.apk
```

### Como Acessar:

**macOS/Linux:**
```bash
# Abra o Finder/File Manager
open android/app/build/outputs/apk/debug/

# Ou via terminal
cd android/app/build/outputs/apk/debug/
ls -la
```

**Windows:**
```bash
# Abra o Explorer
explorer android\app\build\outputs\apk\debug\

# Ou no PowerShell
cd android/app/build/outputs/apk/debug/
dir
```

---

## ✅ Opção 2: Usar Android Studio (Built-in Option)

1. **No Android Studio**, após o build completar:
   - Procure a notificação no canto inferior direito: **"Build successful"**
   - Clique em **"Locate"** ou **"Show in Finder"**
   - Isso abre diretamente a pasta com a APK

2. **Ou pela barra de menu:**
   - `Locate` → `Show in Finder` (macOS) / `Show in Explorer` (Windows)

---

## ✅ Opção 3: Exportar via GitHub Actions (CI/CD)

Se você quiser automatizar a compilação e hospedar o arquivo:

### Criar GitHub Actions Workflow

Crie o arquivo `.github/workflows/build-apk.yml`:

```yaml
name: Build APK

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  build:
    runs-on: ubuntu-latest
    
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Setup JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
          distribution: 'adopt'
      
      - name: Install dependencies
        run: npm install
      
      - name: Install Capacitor
        run: npm install @capacitor/core @capacitor/cli @capacitor/android
      
      - name: Build web
        run: npm run build
      
      - name: Add Android
        run: npx cap add android
      
      - name: Sync files
        run: npx cap sync
      
      - name: Build APK
        run: |
          cd android
          ./gradlew assembleDebug
      
      - name: Upload APK
        uses: actions/upload-artifact@v3
        with:
          name: app-debug
          path: android/app/build/outputs/apk/debug/app-debug.apk
```

### Como Usar:

1. Crie a pasta `.github/workflows/` no seu repositório
2. Salve o arquivo como `build-apk.yml`
3. Faça commit e push
4. Acesse: **Actions** → **Build APK** → Selecione o run
5. Baixe o arquivo em **Artifacts** → **app-debug**

---

## ✅ Opção 4: GitHub Releases (Para Distribuição)

Para disponibilizar versões compiladas publicamente:

1. **Crie uma Release:**
   - Vá para **Releases** no seu repositório
   - Clique **Draft a new release**
   - Escolha a tag (ex: `v1.0.0`)
   - Clique **Attach binaries** e selecione `app-debug.apk`
   - Publique a release

2. **Usuários podem baixar:**
   - Seu repositório → **Releases** → Clique no arquivo APK

---

## 📋 Locais onde a APK é Gerada

Dependendo do tipo de build:

```
android/app/build/outputs/apk/
├── debug/
│   ├── app-debug.apk              ← Debug (para testes)
│   └── output-metadata.json
├── release/
│   ├── app-release.apk            ← Release (assinada)
│   └── output-metadata.json
└── androidTest/
    └── ...
```

---

## 🔍 Verificar se o Build Completou

### No Android Studio:
- **Build Successful**: Veja a mensagem no canto inferior
- **View → Tool Windows → Build**: Abre a aba de build

### Via Terminal:
```bash
# Listar os arquivos gerados
ls -la android/app/build/outputs/apk/debug/

# Ou para release
ls -la android/app/build/outputs/apk/release/
```

---

## 📱 Instalar APK em Dispositivo Android

Após conseguir o arquivo:

### Via Android Studio:
1. Conecte um Android via USB
2. Em Android Studio: **Run** → **Select Device** → Escolha seu dispositivo
3. Clique **Run app** (▶️)

### Via ADB (Terminal):
```bash
# Listar dispositivos conectados
adb devices

# Instalar APK
adb install android/app/build/outputs/apk/debug/app-debug.apk

# Ou com force install
adb install -r android/app/build/outputs/apk/debug/app-debug.apk
```

### Compartilhar APK:
```bash
# Copiar para pendrive/cloud
cp android/app/build/outputs/apk/debug/app-debug.apk ~/Desktop/

# Ou enviar por email/Telegram/WhatsApp
# (copie o arquivo para um local acessível)
```

---

## ✨ Resumo Rápido

| Método | Arquivo | Acesso | Dificuldade |
|--------|---------|--------|------------|
| **Pasta Local** | `android/app/build/outputs/apk/debug/app-debug.apk` | Direto | ⭐ Fácil |
| **Android Studio** | Notificação → "Locate" | UI | ⭐ Fácil |
| **GitHub Actions** | Artifacts → Download | Web | ⭐⭐ Médio |
| **GitHub Releases** | Release page | Web Pública | ⭐⭐ Médio |
| **Dispositivo** | Via ADB/Run | Direto | ⭐⭐ Médio |

---

**Última atualização:** 2026-07-04
