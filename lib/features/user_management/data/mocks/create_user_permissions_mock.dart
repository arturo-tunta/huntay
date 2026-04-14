import '../../domain/entities/user_permission_node.dart';
import '../../domain/entities/user_store_assignment.dart';
import '../../domain/entities/user_store_option.dart';

const List<UserPermissionNode> kCreateUserPermissionTree = [
  UserPermissionNode(id: 'dashboard', label: 'Dashboard'),
  UserPermissionNode(id: 'solicitud_cotizacion', label: 'Solicitud de cotizacion'),
  UserPermissionNode(id: 'reporte_ventas', label: 'Reporte de ventas'),
  UserPermissionNode(id: 'gestion_usuario', label: 'Gestion de usuario'),
  UserPermissionNode(id: 'banner_portada', label: 'Banner en portada'),
  UserPermissionNode(id: 'movimiento_diario', label: 'Movimiento diario'),
  UserPermissionNode(id: 'prestamos', label: 'Prestamos'),
  UserPermissionNode(id: 'pagos_proyectados', label: 'Pagos proyectados'),
  UserPermissionNode(id: 'ahorros', label: 'Ahorros'),
  UserPermissionNode(id: 'beneficios', label: 'Beneficios'),
  UserPermissionNode(id: 'inventario_productos', label: 'Inventario / Productos'),
  UserPermissionNode(id: 'categorias', label: 'Categorias'),
  UserPermissionNode(
    id: 'ventas',
    label: 'Ventas',
    children: [
      UserPermissionNode(id: 'datos_cliente', label: 'Datos del cliente'),
      UserPermissionNode(id: 'forma_pago', label: 'Forma de pago'),
      UserPermissionNode(id: 'tipo_doc', label: 'Tipo doc.'),
      UserPermissionNode(id: 'descuento', label: 'Descuento'),
      UserPermissionNode(id: 'asignar_venta', label: 'Asignar venta a'),
    ],
  ),
  UserPermissionNode(id: 'plan_contable', label: 'Plan contable'),
  UserPermissionNode(id: 'clientes', label: 'Clientes'),
];

const Set<String> kCreateUserDefaultSelectedPermissions = {
  'dashboard',
  'solicitud_cotizacion',
  'reporte_ventas',
  'gestion_usuario',
  'banner_portada',
  'movimiento_diario',
  'prestamos',
  'pagos_proyectados',
  'ahorros',
  'beneficios',
  'inventario_productos',
  'categorias',
  'ventas',
  'datos_cliente',
  'forma_pago',
  'tipo_doc',
  'plan_contable',
  'clientes',
};

const List<UserStoreOption> kCreateUserStoreOptions = [
  UserStoreOption(
    idAlmacenSucursal: 'store-001',
    nombreAlmacenSucursal: 'Mall del sur',
  ),
  UserStoreOption(
    idAlmacenSucursal: 'store-002',
    nombreAlmacenSucursal: 'Plaza norte',
  ),
  UserStoreOption(
    idAlmacenSucursal: 'store-003',
    nombreAlmacenSucursal: 'Jockey plaza',
  ),
  UserStoreOption(
    idAlmacenSucursal: 'store-004',
    nombreAlmacenSucursal: 'San miguel',
  ),
  UserStoreOption(
    idAlmacenSucursal: 'store-005',
    nombreAlmacenSucursal: 'La molina',
  ),
];

final List<UserStoreAssignment> kCreateUserDefaultAssignedStores = [
  UserStoreAssignment(
    idAlmacenSucursal: 'store-001',
    nombreAlmacenSucursal: 'Mall del sur',
    fechaAsignacion: DateTime(2025, 3, 1),
    estadoAsignacionActiva: true,
  ),
  UserStoreAssignment(
    idAlmacenSucursal: 'store-002',
    nombreAlmacenSucursal: 'Plaza norte',
    fechaAsignacion: DateTime(2025, 3, 12),
    estadoAsignacionActiva: false,
  ),
  UserStoreAssignment(
    idAlmacenSucursal: 'store-003',
    nombreAlmacenSucursal: 'Jockey plaza',
    fechaAsignacion: DateTime(2025, 3, 12),
    estadoAsignacionActiva: true,
  ),
];

