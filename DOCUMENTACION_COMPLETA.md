# DOCUMENTACIÓN COMPLETA - SISTEMA DE PAGOS ROBLES

## 📋 RESUMEN GENERAL

Este es un **sistema de gestión de pagos** llamado "Banco Robles" desarrollado con:
- **Backend**: Node.js + Express que se conecta a Google Sheets como base de datos
- **Frontend**: Angular 15 con Bootstrap 5 y Angular Material

El sistema permite registrar pagos de clientes a empresas, gestionar empresas y visualizar un historial de ventas.

---

## 🏗️ ARQUITECTURA DEL PROYECTO

### Estructura de Carpetas
```
robles-payment-main/
├── backend/          # Servidor Node.js/Express
├── frontend/         # Aplicación Angular
└── mysqlConnection.txt  # Datos de conexión MySQL (no usado actualmente)
```

---

## 🔧 BACKEND (Node.js/Express)

### Ubicación: `backend/`

### Dependencias Principales (`package.json`)
- **express**: ^4.18.2 - Framework web
- **cors**: ^2.8.5 - Manejo de CORS
- **google-spreadsheet**: ^3.3.0 - Integración con Google Sheets
- **dotenv**: ^16.0.3 - Variables de entorno
- **nodemon**: ^2.0.22 (dev) - Auto-reload en desarrollo

### Archivo Principal: `index.js`

#### Configuración
- **Puerto**: 3001
- **Base de datos**: Google Sheets (ID: `1DJSaR4uqjkGcmeGbMUGHKCWAcUJVdN_c8u0tjY7jPvE`)
- **Credenciales**: Requiere archivo `credentials.json` (no incluido en el repo)
- **Hojas de cálculo**:
  - `Ventas`: Almacena los pagos realizados
  - `Empresas`: Almacena las empresas disponibles

#### Funcionalidades Implementadas

1. **Gestión de Pagos/Ventas**
   - `POST /api/pagos`: Registra un nuevo pago
     - Recibe: `{ idEmpresa, nombreCliente, importe }`
     - Guarda: IdVenta (auto-incremental), IdEmpresa, NombreCliente, Importe, Fecha
   
   - `GET /ventas`: Obtiene todas las ventas
     - Retorna array con: idPago, idEmpresa, nombreCliente, apellidoCliente, importe, metodoDePago, fechaDePago
     - Usa normalización de nombres de columnas (tolerante a variaciones)

2. **Gestión de Empresas**
   - `GET /empresas`: Obtiene todas las empresas
     - Retorna: idEmpresa, nombre, vigente
     - Tiene fallback a datos de ejemplo si Google Sheets no está disponible
   
   - `GET /empresas/vigentes`: Obtiene solo empresas activas
     - Filtra por campo `vigente` (acepta: 'x', 'true', '1', 'si', 'sí')
   
   - `POST /empresas`: Crea una nueva empresa
     - Recibe: `{ nombre }`
     - Auto-genera idEmpresa
   
   - `PUT /empresas/:id`: Actualiza una empresa
     - Recibe: `{ nombre }`
   
   - `DELETE /empresas/:id`: Elimina una empresa

3. **Utilidades**
   - `GET /test`: Ruta de prueba del servidor
   - Manejo robusto de errores con fallbacks
   - Normalización de nombres de columnas (tolera variaciones como 'IdEmpresa', 'idEmpresa', 'id')
   - Parsing inteligente de booleanos

#### Características Técnicas
- Manejo de errores no capturados
- Sistema de fallback cuando Google Sheets no está disponible
- Normalización de datos para tolerar variaciones en nombres de columnas
- Parsing flexible de valores booleanos

#### Archivos Adicionales
- `test-read.js`: Script de prueba para leer Google Sheets
- `test-server.js`: Servidor de prueba simple en puerto 3002

---

## 🎨 FRONTEND (Angular 15)

### Ubicación: `frontend/`

### Dependencias Principales (`package.json`)
- **Angular**: ^15.2.0
- **Angular Material**: ^15.2.9
- **Bootstrap**: 5.3.1 (via CDN)
- **RxJS**: ~7.8.0

### Configuración
- **Puerto de desarrollo**: 4200 (por defecto Angular)
- **Endpoint del backend**: `http://localhost:3001/` (definido en `environments/environments.ts`)

### Estructura de Componentes

#### 1. **AppComponent** (`app.component.ts`)
- Componente raíz
- Título: "Banco-CLA"
- Contiene `<router-outlet>` para navegación

#### 2. **FormComponent** (`form/form.component.ts`)
**Ruta**: `/` (página principal)

**Funcionalidad**: Formulario para registrar pagos

**Campos del formulario**:
- Nombre (requerido, 3-20 caracteres)
- Apellido (requerido, 3-20 caracteres)
- Empresa a pagar (select con empresas vigentes)
- Importe (requerido, número)
- Forma de pago (radio button: "tarjeta")

**Lógica**:
- Carga empresas vigentes al iniciar
- Valida formulario antes de enviar
- Crea objeto `Cliente` con fecha actual (formato YYYY-MM-DD)
- Envía pago al backend
- Redirige a `/pagos` después de registrar

**Template**: Formulario con validaciones visuales, imagen de pago online

#### 3. **PagoComponent** (`pago/pago.component.ts`)
**Ruta**: `/pagos`

**Funcionalidad**: Formulario alternativo para realizar pagos

**Campos**:
- Empresa a pagar (select)
- Nombre del cliente
- Importe

**Lógica**:
- Carga empresas vigentes
- Muestra estado de carga
- Valida formulario
- Redirige a `/ventas` después de registrar

**Diferencias con FormComponent**: Versión simplificada, solo requiere nombre (no apellido), no incluye método de pago

#### 4. **VentasComponent** (`ventas/ventas.component.ts`)
**Ruta**: `/ventas`

**Funcionalidad**: Muestra historial de todas las ventas

**Datos mostrados**:
- IdPago
- Nombre
- Apellido
- Nombre de Empresa (obtenido de lista de empresas)
- Importe (formato moneda)
- Método de pago
- Fecha de pago (formato d/MM/y)

**Lógica**:
- Carga ventas y empresas al iniciar
- Muestra tabla con todos los registros
- **Problema potencial**: Usa índice `i` para acceder a empresas, puede causar desajuste si hay más ventas que empresas

**Template**: Tabla Bootstrap con diseño responsive

#### 5. **AddEditEmpresasComponent** (`add-edit-empresas/add-edit-empresas.component.ts`)
**Ruta**: `/empresas`

**Estado**: **INCOMPLETO** - Solo tiene estructura básica, sin funcionalidad implementada

**Template**: Solo muestra "Listado de Empresas" y un formulario vacío

#### 6. **HeaderComponent** (`header/header.component.ts`)
- Muestra: "BANCO ROBLES"
- Sin lógica adicional

#### 7. **FooterComponent** (`footer/footer.component.ts`)
- Muestra: "BANCO ROBLES" y "2023 - TODOS LOS DERECHOS RESERVADOS"
- Sin lógica adicional

### Servicios

#### **PagosService** (`services/PagosServices.service.ts`)

Servicio centralizado para comunicación con el backend.

**Métodos**:
- `getVentas()`: Observable<Cliente[]> - Obtiene todas las ventas
- `getEmpresas()`: Observable<Empresa[]> - Obtiene todas las empresas
- `getEmpresasVigentes()`: Observable<Empresa[]> - Obtiene solo empresas activas
- `addPago(cliente: Cliente)`: Observable<void> - Registra un nuevo pago

**Configuración**:
- Usa `HttpClient` de Angular
- Endpoint base desde `environment.endpoint`
- Headers CORS configurados

### Interfaces TypeScript

#### **Cliente** (`interfaces/cliente.ts`)
```typescript
{
  idPago?: number;
  idEmpresa: number;
  nombreCliente: string;
  apellidoCliente: string;
  importe: number;
  metodoDePago: string;
  fechaDePago: string;
}
```

#### **Empresa** (`interfaces/empresa.ts`)
```typescript
{
  idEmpresa: number;
  nombre: string;
  vigente: boolean;
}
```

### Routing (`app.module.ts`)

Rutas configuradas:
- `''` → FormComponent
- `'/pagos'` → PagoComponent
- `'/ventas'` → VentasComponent
- `'/empresas'` → AddEditEmpresasComponent

### Estilos

**Tema visual**:
- Color principal: Rojo (#7a0909, rgba(182,0,0,1))
- Fondo con gradiente radial rojo-oscuro
- Logo de fondo con blend mode
- Formularios con fondo semi-transparente negro (rgba(0,0,0,0.70))
- Bootstrap 5 para componentes UI
- Diseño responsive

**Archivos CSS**:
- `styles.css`: Estilos globales (Roboto font, altura 100%)
- Cada componente tiene su propio CSS
- Estilos compartidos: `.fondo`, `.formulario`, `.img`

---

## 🔌 COMUNICACIÓN FRONTEND-BACKEND

### Flujo de Datos

1. **Registro de Pago**:
   - Frontend: FormComponent/PagoComponent → PagosService.addPago()
   - Backend: POST /api/pagos → Google Sheets (hoja "Ventas")

2. **Consulta de Ventas**:
   - Frontend: VentasComponent → PagosService.getVentas()
   - Backend: GET /ventas → Google Sheets → Frontend

3. **Consulta de Empresas**:
   - Frontend: FormComponent/PagoComponent → PagosService.getEmpresasVigentes()
   - Backend: GET /empresas/vigentes → Google Sheets → Frontend

---

## 📊 ESTRUCTURA DE DATOS EN GOOGLE SHEETS

### Hoja "Ventas"
Columnas esperadas (con variaciones toleradas):
- `IdVenta` / `idVenta` / `idPago`
- `IdEmpresa` / `idEmpresa` / `id`
- `NombreCliente` / `nombreCliente` / `Nombre Cliente` / `nombre`
- `ApellidoCliente` / `apellidoCliente` / `apellido`
- `Importe` / `importe`
- `MetodoDePago` / `metodoDePago` / `metodo`
- `Fecha` / `fecha` / `fechaDePago`

### Hoja "Empresas"
Columnas esperadas (con variaciones toleradas):
- `idEmpresa` / `IdEmpresa` / `id`
- `nombre` / `Nombre` / `empresa` / `nombreEmpresa`
- `vigente` / `Vigente` / `activo` (valores: 'x', 'true', '1', 'si', 'sí' para true)

---

## ⚠️ PROBLEMAS Y LIMITACIONES IDENTIFICADAS

1. **AddEditEmpresasComponent**: Completamente vacío, sin funcionalidad
2. **VentasComponent**: Usa índice para mapear empresas, puede causar errores si hay desajuste
3. **Inconsistencia en datos**: FormComponent envía apellido, pero PagoComponent no
4. **Backend**: Requiere archivo `credentials.json` que no está en el repo
5. **MySQL**: Hay archivo `mysqlConnection.txt` pero no se usa (solo Google Sheets)
6. **Duplicación**: `HttpClientModule` y `RouterModule.forRoot()` están duplicados en `app.module.ts`
7. **Validaciones**: Algunas validaciones del frontend no coinciden con lo que espera el backend

---

## 🚀 CÓMO EJECUTAR EL PROYECTO

### Backend
```bash
cd backend
npm install
# Crear archivo credentials.json con credenciales de Google Sheets
npm start  # o npm run dev para desarrollo con nodemon
```

### Frontend
```bash
cd frontend
npm install
ng serve
# Abrir http://localhost:4200
```

---

## 📝 NOTAS ADICIONALES

- El proyecto parece estar en desarrollo activo
- Hay referencias a MySQL pero no se implementa
- El sistema usa Google Sheets como base de datos principal
- Hay dos formularios diferentes para registrar pagos (FormComponent y PagoComponent)
- El diseño es responsive y usa Bootstrap 5
- El tema visual es rojo/negro con el logo de "Banco Robles"

---

## 🔄 PRÓXIMOS PASOS SUGERIDOS

1. Completar AddEditEmpresasComponent con CRUD completo
2. Corregir mapeo de empresas en VentasComponent
3. Unificar los dos formularios de pago o clarificar su propósito
4. Agregar manejo de errores más robusto en el frontend
5. Implementar autenticación si es necesario
6. Agregar validaciones más estrictas
7. Documentar el archivo credentials.json necesario
8. Considerar migrar de Google Sheets a MySQL si se requiere

---

**Fecha de análisis**: 2024
**Versión del proyecto**: 1.0.0 (backend), 0.0.0 (frontend)

