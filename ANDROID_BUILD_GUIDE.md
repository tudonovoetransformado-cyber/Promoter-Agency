# Guia de Build Android - Promoter-Agency

## 📋 Pré-requisitos

### 1. Clonar o Repositório
```bash
git clone https://github.com/tudonovoetransformado-cyber/Promoter-Agency.git
cd Promoter-Agency
```

### 2. Instalar Android Studio
- Download: [https://developer.android.com/studio](https://developer.android.com/studio)
- Instale a versão mais recente do Android Studio
- Durante a instalação, selecione:
  - Android SDK
  - Android SDK Platform
  - Android Virtual Device (opcional)

### 3. Instalar JDK 17
```bash
# macOS (com Homebrew)
brew install openjdk@17

# Windows
# Download em: https://jdk.java.net/17/

# Linux (Ubuntu/Debian)
sudo apt-get install openjdk-17-jdk

# Configure a variável JAVA_HOME
export JAVA_HOME=/path/to/jdk-17
```

---

## 🚀 Processo de Build

### Passo 1: Instalar Dependências do Node
```bash
npm install
```

### Passo 2: Instalar Capacitor
```bash
npm install @capacitor/core @capacitor/cli @capacitor/android
```

### Passo 3: Inicializar Capacitor
```bash
npx cap init "Facility Connect" com.facilityconnect.app
```

**Parâmetros:**
- `"Facility Connect"` = Nome do aplicativo
- `com.facilityconnect.app` = Package name (identificador único)

### Passo 4: Compilar o Projeto Web
```bash
npm run build
```

Isso gera os arquivos otimizados em `dist/` (ou `build/`, dependendo do seu setup).

### Passo 5: Adicionar Plataforma Android
```bash
npx cap add android
```

Cria a pasta `android/` com todo o projeto nativo.

### Passo 6: Sincronizar Arquivos
```bash
npx cap sync
```

Copia os arquivos compilados para o projeto Android.

### Passo 7: Abrir no Android Studio
```bash
npx cap open android
```

Abre automaticamente o Android Studio com o projeto configurado.

---

## 🔨 Build da APK no Android Studio

### Dentro do Android Studio:

1. **Aguarde a indexação** do projeto (primeira execução pode levar alguns minutos)

2. **Vá para:** `Build` → `Build Bundle(s)/APK(s)` → `Build APK(s)`

3. **Aguarde o build completar** (pode levar 5-10 minutos)

4. **Localize o arquivo APK gerado:**
   ```
   android/app/build/outputs/apk/
   ```

---

## 📂 Estrutura de Saída

Após o build bem-sucedido, você terá:

```
android/app/build/outputs/apk/
├── debug/
│   └── app-debug.apk          ← APK de debug
└── release/
    └── app-release.apk        ← APK assinada (se configurada)
```

---

## ⚙️ Configurações Importantes

### capacitor.config.json
O arquivo criado deve conter:
```json
{
  "appId": "com.facilityconnect.app",
  "appName": "Facility Connect",
  "webDir": "dist",
  "plugins": {}
}
```

### Variáveis de Ambiente
Certifique-se de que estão configuradas:
```bash
# Android SDK
export ANDROID_HOME=$HOME/Library/Android/sdk          # macOS
export ANDROID_HOME=$HOME/Android/Sdk                  # Linux
export ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk         # Windows

# Java
export JAVA_HOME=/usr/libexec/java_home -v 17          # macOS
export JAVA_HOME=/path/to/jdk-17                       # Linux/Windows
```

---

## 🐛 Troubleshooting

### Erro: "JDK not found"
```bash
# Configure JAVA_HOME
export JAVA_HOME=/path/to/jdk-17
```

### Erro: "Android SDK not found"
```bash
# Abra Android Studio e instale o SDK através de:
# Android Studio → Settings → Appearance & Behavior → System Settings → Android SDK
```

### Erro: "Gradle build failed"
```bash
# Limpe o cache
cd android
./gradlew clean
./gradlew build
```

### Erro: "Capacitor not installed"
```bash
npm install @capacitor/core @capacitor/cli @capacitor/android
```

---

## 📦 Próximos Passos

### Para Produção:
1. **Assinar a APK:** Configure keystore no Android Studio
2. **Build Release:** `Build → Build Bundle(s)/APK(s) → Build APK(s)` (selecionando release)
3. **Testar em Dispositivo:** Conecte um Android via USB e execute `adb install app-release.apk`

### Para Distribuição:
1. Faça upload para Google Play Console
2. Configure Play Store listing
3. Submeta para review

---

## 📚 Referências

- [Capacitor Documentation](https://capacitorjs.com/docs)
- [Android Studio Setup](https://developer.android.com/studio/install)
- [JDK Downloads](https://jdk.java.net/)
- [Google Play Console](https://play.google.com/console)

---

**Versão:** 1.0  
**Última atualização:** 2026-07-04
