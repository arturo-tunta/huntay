## Prueba de Validación de Permisos - Dashboard

### Usuarios con permiso para el Dashboard

| Username | Contraseña | Rol | Permiso | Resultado |
|----------|-----------|-----|---------|-----------|
| admin | admin123 | Administrador | dashboard, gestion_usuario, reporte_ventas | ✅ Acceso permitido |
| cajero1 | cajero123 | Cajero | dashboard, movimiento_diario, solicitud_cotizacion | ✅ Acceso permitido |
| vendedor1 | vendedor123 | Vendedor | dashboard, solicitud_cotizacion, ventas | ✅ Acceso permitido |
| gerente1 | gerente123 | Gerente | dashboard, reporte_ventas, movimiento_diario | ✅ Acceso permitido |
| admin2 | admin2123 | Administrador | dashboard, gestion_usuario, movimiento_diario | ✅ Acceso permitido |
| vendedor2 | vendedor2123 | Vendedor | dashboard, solicitud_cotizacion, ventas | ✅ Acceso permitido |
| vendedor4 | vendedor4123 | Vendedor | dashboard, reporte_ventas, ventas | ✅ Acceso permitido |
| admin3 | admin3123 | Administrador | dashboard, gestion_usuario, movimiento_diario | ✅ Acceso permitido |
| consultor1 | consultor123 | Consultor | dashboard, reporte_ventas | ✅ Acceso permitido |
| contador1 | contador123 | Contador | dashboard, movimiento_diario, plan_contable | ✅ Acceso permitido |

### Usuarios SIN permiso para el Dashboard

| Username | Contraseña | Rol | Permisos | Resultado |
|----------|-----------|-----|----------|-----------|
| pedro.quispe | pedro123 | (sin rol) | vacío | ❌ Acceso denegado - Usuario deshabilitado |
| vendedor3 | vendedor3123 | Vendedor | dashboard, solicitud_cotizacion, ventas | ✅ Acceso permitido (pero usuario inactivo) |

### Permisos disponibles por usuario

Los permisos que hemos configurado en el mock permiten un control granular sobre:

- **dashboard**: Acceso al panel principal
- **movimiento_diario**: Módulo de movimientos financieros
- **gestion_usuario**: Gestión de usuarios (solo Administradores)
- **reporte_ventas**: Visualización de reportes
- **solicitud_cotizacion**: Gestión de cotizaciones
- **ventas**: Módulo de ventas
- **datos_cliente**: Acceso a datos de clientes
- **forma_pago**: Configuración de formas de pago
- **tipo_doc**: Gestión de tipos de documento
- **plan_contable**: Plan contable

### Cómo probar

1. **Login con usuario con permiso:**
   - Username: `admin`
   - Password: `admin123`
   - Clic en "Ingresar al Dashboard" → ✅ Debe permitir acceso

2. **Logout y login con usuario sin permiso (si creamos el caso):**
   - Intentar navegar → ❌ Debe mostrar notificación de acceso denegado

3. **Verificar las notificaciones:**
   - Las notificaciones se muestran con `HuntaySnackbar.error()` si falta el permiso
   - Están sincronizadas con los widgets ya existentes

