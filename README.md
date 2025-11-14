# Robles Payment System

Sistema de gestión de pagos desarrollado con Angular (frontend) y Node.js/Express (backend), conectado a Google Sheets como base de datos.

## 🚀 Características

- **Frontend**: Angular 15 con Bootstrap 5 y Angular Material
- **Backend**: Node.js/Express con integración a Google Sheets
- **Funcionalidades**:
  - Registro de pagos
  - Gestión completa de empresas (CRUD)
  - Historial de ventas
  - Popups de confirmación con SweetAlert2

## 📋 Requisitos

- Node.js (v14 o superior)
- npm
- Cuenta de Google con Google Sheets API habilitada
- Credenciales de Service Account de Google

## 🔧 Instalación

### Backend

```bash
cd backend
npm install
# Agregar archivo credentials.json con las credenciales de Google Service Account
npm start
```

### Frontend

```bash
cd frontend
npm install
ng serve
```

## 📝 Configuración

1. **Google Sheets**: 
   - Crear un Service Account en Google Cloud Console
   - Descargar el archivo JSON de credenciales
   - Colocarlo en `backend/credentials.json`
   - Compartir la hoja de Google Sheets con el email del service account

2. **Variables de entorno**:
   - El backend usa el archivo `credentials.json` para autenticarse
   - El frontend se conecta a `http://localhost:3001` por defecto

## 🗂️ Estructura del Proyecto

```
robles-payment-main/
├── backend/          # Servidor Node.js/Express
│   ├── index.js     # Servidor principal
│   └── package.json
├── frontend/         # Aplicación Angular
│   ├── src/
│   │   └── app/
│   └── package.json
└── README.md
```

## 🔗 Subir a GitHub

El repositorio ya está inicializado con git. Para subirlo a GitHub:

1. Crea un nuevo repositorio en GitHub (nombre sugerido: `robles-payment`)
2. Conecta el repositorio local:
   ```bash
   git remote add origin https://github.com/TU_USUARIO/robles-payment.git
   git push -u origin main
   ```

## ⚠️ Importante

- **NO subir** el archivo `backend/credentials.json` al repositorio
- El archivo está incluido en `.gitignore` por seguridad
- Cada desarrollador debe agregar su propio archivo de credenciales

## 📄 Licencia

Este proyecto es de uso educativo.

