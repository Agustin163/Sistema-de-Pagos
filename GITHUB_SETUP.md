# 🚀 Instrucciones para Subir a GitHub

## ✅ Estado Actual

- ✅ Git inicializado
- ✅ .gitignore configurado
- ✅ Commit inicial realizado
- ✅ Rama `main` configurada
- ✅ Archivos sensibles protegidos

## 📋 Pasos para Completar la Subida

### 1. Crear Repositorio en GitHub

1. Ve a [GitHub](https://github.com/new)
2. Nombre del repositorio: `robles-payment` (o `robles-payment-v2` si ya existe)
3. Visibilidad: **Público** (o Privado si prefieres)
4. **NO** inicialices con README, .gitignore o licencia (ya los tenemos)
5. Click en "Create repository"

### 2. Conectar y Subir

**Opción A: Usando el script PowerShell (Recomendado)**

```powershell
cd "C:\Users\User\Desktop\facultad\Analistas2do\Practicas Profesionalizantes\robles-payment-main\robles-payment-main"
.\setup-github.ps1 -RepoUrl "https://github.com/TU_USUARIO/robles-payment.git"
```

**Opción B: Comandos manuales**

```bash
cd "C:\Users\User\Desktop\facultad\Analistas2do\Practicas Profesionalizantes\robles-payment-main\robles-payment-main"

# Agregar remote (reemplaza TU_USUARIO con tu usuario de GitHub)
git remote add origin https://github.com/TU_USUARIO/robles-payment.git

# Subir código
git push -u origin main
```

### 3. Verificar

Una vez subido, visita:
```
https://github.com/TU_USUARIO/robles-payment
```

## 🔒 Archivos Protegidos (NO subidos)

Los siguientes archivos están en `.gitignore` y **NO** se subirán:

- ✅ `backend/credentials.json` - Credenciales de Google
- ✅ `backend/.env` - Variables de entorno
- ✅ `backend/node_modules/` - Dependencias
- ✅ `frontend/node_modules/` - Dependencias
- ✅ `mysqlConnection.txt` - Datos de conexión
- ✅ `*.log` - Archivos de log
- ✅ `.angular/` - Cache de Angular

## ⚠️ Advertencias

### Credenciales Detectadas

- ⚠️ **`backend/credentials.json`** existe localmente pero está protegido por `.gitignore`
- ✅ Este archivo **NO** se subirá al repositorio
- ⚠️ Cada desarrollador debe agregar su propio archivo de credenciales

## 📊 Resumen del Repositorio

- **Commits**: 2
  - `fc635b7` - Initial commit
  - `a793905` - Add README.md
- **Archivos**: 57 archivos subidos
- **Rama**: `main`

## 🆘 Solución de Problemas

### Error: "remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/TU_USUARIO/robles-payment.git
```

### Error: "authentication failed"
```bash
# Configurar usuario de Git
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"

# O usar GitHub CLI
gh auth login
```

### Error: "repository not found"
- Verifica que el repositorio exista en GitHub
- Verifica que tengas permisos de escritura
- Verifica que la URL sea correcta

## ✅ Checklist Final

- [ ] Repositorio creado en GitHub
- [ ] Remote agregado correctamente
- [ ] Código subido exitosamente
- [ ] Verificado en GitHub que los archivos están presentes
- [ ] Verificado que `credentials.json` NO está en el repositorio

