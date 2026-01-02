# Documentación Completa - Flutter GoRouter POC 2026

## Índice
1. [Descripción General](#descripción-general)
2. [Arquitectura del Proyecto](#arquitectura-del-proyecto)
3. [Patrones de Navegación](#patrones-de-navegación)
4. [Estructura de Rutas](#estructura-de-rutas)
5. [Diagramas de Navegación](#diagramas-de-navegación)
6. [Implementación Técnica](#implementación-técnica)
7. [Casos de Uso](#casos-de-uso)
8. [Ejemplos de Código](#ejemplos-de-código)

---

## Descripción General

Este proyecto es una **Prueba de Concepto (POC)** de Flutter que demuestra el uso avanzado de **GoRouter** para implementar navegación compleja en aplicaciones móviles. El proyecto showcasea múltiples patrones de navegación incluyendo:

- **Navegación con pestañas (Bottom Navigation)**
- **Reutilización de pantallas en diferentes contextos**
- **Flujos de navegación dinámicos y parametrizados**
- **Navegación asimétrica con procesos condicionales**
- **Gestión de estado de navegación persistent**

### Tecnologías Utilizadas
- **Flutter SDK**: ^3.9.2
- **GoRouter**: ^17.0.1
- **Arquitectura**: Feature-First + Route-as-Object

---

## Arquitectura del Proyecto

```
lib/
├── main.dart                     # Punto de entrada de la aplicación
├── navigation/
│   ├── router.dart              # Configuración principal del router
│   └── routes/                  # Definiciones de rutas individuales
│       ├── home_route.dart
│       ├── explore_route.dart
│       ├── favorites_route.dart
│       ├── profile_route.dart
│       ├── cart_route.dart
│       ├── pdp_route.dart       # Pantalla de producto reutilizable
│       ├── flow_step_route.dart
│       └── [más rutas...]
├── pages/                       # Pantallas organizadas por feature
│   ├── app_layout.dart         # Layout principal con AppBar y Bottom Nav
│   ├── home/
│   ├── explore/
│   ├── favorites/
│   ├── profile/
│   └── cart/
└── widgets/                     # Componentes reutilizables
    └── app_navigation_bar.dart
```

---

## Patrones de Navegación

### 1. **StatefulShellRoute con IndexedStack**
Permite mantener el estado de las pestañas mientras se navega entre ellas.

```dart
StatefulShellRoute.indexedStack(
  builder: (context, state, navigationShell) {
    return AppLayout(navigationShell: navigationShell);
  },
  branches: [...]
);
```

### 2. **Route Reusability Pattern**
La pantalla PDP (Product Detail Page) se reutiliza en 3 contextos diferentes:
- Desde el flujo E-commerce (Home → Categories → PLP → PDP)
- Desde Explore (acceso directo)
- Desde Cart (con contexto específico)

### 3. **Dynamic Flow Pattern**
Los favoritos implementan navegación con parámetros dinámicos:
```
/favorites/:flowId → /favorites/:flowId/:detailId → /favorites/:flowId/:detailId/summary
```

### 4. **Asymmetric Navigation Pattern**
El perfil tiene dos flujos diferentes basados en parámetros:
- **Proceso Largo**: ProcessStart → Step → Validation → Finish
- **Proceso Corto**: ProcessStart → Step → Finish (sin validación)

---

## Estructura de Rutas

### Branch A: E-commerce Flow
```
/home (Inicio)
└── /home/categories (Categorías)
    └── /home/categories/plp (Lista de Productos)
        └── /home/categories/plp/pdp/:sku (Detalle de Producto)
```

### Branch B: Explore Flow
```
/explore (Explorar)
└── /explore/pdp/:sku (Detalle de Producto desde Explore)
```

### Branch C: Favorites - Dynamic Flow
```
/favorites (Favoritos)
└── /favorites/:flowId (Paso de Flujo)
    └── /favorites/:flowId/:detailId (Detalles del Flujo)
        └── /favorites/:flowId/:detailId/summary (Resumen del Flujo)
```

### Branch D: Profile - Asymmetric Navigation
```
/profile (Perfil)
├── /profile/process-start-long (Proceso Largo)
│   └── /profile/process-start-long/step
│       └── /profile/process-start-long/step/validation
│           └── /profile/process-start-long/step/validation/finish
└── /profile/process-start-short (Proceso Corto)
    └── /profile/process-start-short/step
        └── /profile/process-start-short/step/finish
```

### Independent Routes
```
/cart (Carrito - Fuera del StatefulShell)
└── /cart/pdp/:sku (PDP desde Carrito)
```

---

## Diagramas de Navegación

### Diagrama General de Navegación

```mermaid
graph TB
    A[App Layout<br/>Bottom Navigation] --> B[Branch A: Home]
    A --> C[Branch B: Explore]
    A --> D[Branch C: Favorites]
    A --> E[Branch D: Profile]
    A --> F[Cart<br/>Independent Route]

    B --> B1[Home Screen]
    B1 --> B2[Categories]
    B2 --> B3[PLP]
    B3 --> B4[PDP Ecommerce]

    C --> C1[Explore Screen]
    C1 --> C2[PDP Explore]

    D --> D1[Favorites Screen]
    D1 --> D2[Flow Step :flowId]
    D2 --> D3[Flow Details :detailId]
    D3 --> D4[Flow Summary]

    E --> E1[Profile Screen]
    E1 --> E2[Process Start Long]
    E1 --> E3[Process Start Short]
    E2 --> E4[Step Long]
    E3 --> E5[Step Short]
    E4 --> E6[Validation]
    E5 --> E8[Finish Short]
    E6 --> E7[Finish Long]

    F --> F1[Cart Screen]
    F1 --> F2[PDP Cart]

    style A fill:#e1f5fe
    style B fill:#f3e5f5
    style C fill:#e8f5e8
    style D fill:#fff3e0
    style E fill:#fce4ec
    style F fill:#f1f8e9
```

### Diagrama de Reutilización de PDP

```mermaid
graph LR
    A[PDP Component] --> B[PDP_Ecommerce<br/>desde Home→Categories→PLP]
    A --> C[PDP_Explore<br/>desde Explore directo]
    A --> D[PDP_Cart<br/>desde Cart con contexto]

    B --> B1[Contexto: Flujo E-commerce<br/>Navegación: go/push<br/>State: Normal]
    C --> C1[Contexto: Exploración directa<br/>Navegación: go/push<br/>State: Normal]
    D --> D1[Contexto: Desde carrito<br/>Navegación: específica<br/>State: isFromCart = true]

    style A fill:#bbdefb
    style B fill:#c8e6c9
    style C fill:#dcedc8
    style D fill:#ffccbc
```

### Diagrama de Flujos Asimétricos (Profile)

```mermaid
graph TD
    A[Profile Screen] --> B{Tipo de Proceso}

    B -->|Proceso Largo| C[Process Start Long]
    B -->|Proceso Corto| D[Process Start Short]

    C --> E[Step Long]
    D --> F[Step Short]

    E --> G[Validation Required]
    F --> H[Finish Short]

    G --> I[Finish Long]

    style A fill:#e1f5fe
    style B fill:#fff3e0
    style C fill:#ffebee
    style D fill:#e8f5e8
    style E fill:#ffebee
    style F fill:#e8f5e8
    style G fill:#ffebee
    style H fill:#e8f5e8
    style I fill:#ffebee
```

### Diagrama de Bottom Navigation y State Persistence

```mermaid
graph TB
    A[StatefulShellRoute<br/>IndexedStack] --> B[Mantiene Estado de Pestañas]

    B --> C[🏠 Tab 0: Home Branch]
    B --> D[🔍 Tab 1: Explore Branch]
    B --> E[❤️ Tab 2: Favorites Branch]
    B --> F[👤 Tab 3: Profile Branch]

    C --> C1[Stack de navegación<br/>independiente]
    D --> D1[Stack de navegación<br/>independiente]
    E --> E1[Stack de navegación<br/>independiente]
    F --> F1[Stack de navegación<br/>independiente]

    G[🛒 Cart] --> G1[Ruta independiente<br/>fuera del shell]

    style A fill:#e1f5fe
    style B fill:#f3e5f5
    style C fill:#e8f5e8
    style D fill:#fff3e0
    style E fill:#fce4ec
    style F fill:#f1f8e9
    style G fill:#ffecb3
```

---

## Implementación Técnica

### Router Configuration

El router se configura en `/lib/navigation/router.dart` con las siguientes características:

```dart
final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppLayout(navigationShell: navigationShell);
      },
      branches: [
        // 4 branches principales para bottom navigation
      ],
    ),
    // Cart como ruta independiente
  ],
);
```

### Route-as-Object Pattern

Cada ruta se define como una clase que extiende `GoRoute`:

```dart
class HomeRoute extends GoRoute {
  HomeRoute({super.name, super.routes}) : super(
    path: fullPath,
    pageBuilder: (context, state) {
      return MaterialPage(
        name: name ?? 'Home',
        child: const HomeScreen(),
      );
    },
  );

  static const fullPath = '/home';
  static Future<void> open(BuildContext context) async {
    return context.go(fullPath);
  }
}
```

### Layout Principal

`AppLayout` maneja:
- **AppBar** con acceso al carrito
- **Bottom Navigation** con 4 pestañas
- **StatefulNavigationShell** para preservar estado

### Navigation Bar

Implementa Material 3 `NavigationBar` con:
- Iconos outlined/filled para estados activo/inactivo
- Labels en español
- Integración con `StatefulNavigationShell`

---

## Casos de Uso

### 1. **Navegación E-commerce Tradicional**
```dart
// Usuario navega: Home → Categories → PLP → PDP
HomeRoute.open(context);
// Desde Home
CategoriesRoute.open(context);
// Desde Categories
PlpRoute.open(context);
// Desde PLP
PdpRoute.open(context, sku: 'ABC123');
```

### 2. **Acceso Directo a Producto**
```dart
// Desde Explore directamente a PDP
PdpRoute.open(context, sku: 'XYZ789');
```

### 3. **Flujo Dinámico con Parámetros**
```dart
// Navegación en Favorites con IDs dinámicos
FlowStepRoute.open(context, flowId: 'flow-123');
FlowDetailsRoute.open(context, flowId: 'flow-123', detailId: 'detail-456');
```

### 4. **Procesos Condicionales**
```dart
// Proceso largo vs corto en Profile
ProcessStartRoute.open(context, isLongProcess: true);  // Con validación
ProcessStartRoute.open(context, isLongProcess: false); // Sin validación
```

### 5. **Navegación desde Carrito**
```dart
// Acceso a PDP desde carrito mantiene contexto
CartRoute.open(context);
// Desde Cart
PdpRoute.open(context, sku: 'DEF456'); // isFromCart = true
```

---

## Ejemplos de Código

### Configuración de Branch

```dart
StatefulShellBranch(
  routes: [
    HomeRoute(
      name: 'Home',
      routes: [
        CategoriesRoute(
          name: 'Categories',
          routes: [
            PlpRoute(
              name: 'PLP',
              routes: [
                PdpRoute(name: 'PDP_Ecommerce'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
),
```

### Detección de Contexto en PDP

```dart
pageBuilder: (context, state) {
  final currentPath = state.uri.path;
  final isFromCart = currentPath.startsWith('/cart/');

  return MaterialPage(
    name: name ?? 'PDP',
    child: ScreenA4(isFromCart: isFromCart),
  );
}
```

### Navigation Shell Implementation

```dart
bottomNavigationBar: AppNavigationBar(
  currentIndex: navigationShell.currentIndex,
  onDestinationSelected: (index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  },
),
```

### Navegación Condicional

```dart
static Future<void> open(
  BuildContext context, {
  required String sku,
  bool usePush = false,
}) async {
  if (usePush) {
    final currentPath = GoRouterState.of(context).uri.path;
    context.push('$currentPath/pdp/$sku');
  } else {
    final currentPath = GoRouterState.of(context).uri.path;
    context.go('$currentPath/pdp/$sku');
  }
}
```

---

## Ventajas de esta Arquitectura

### 1. **Mantenibilidad**
- Rutas organizadas por feature
- Patrón Route-as-Object facilita testing
- Separación clara de responsabilidades

### 2. **Reutilización**
- Componentes (PDP) reutilizables en diferentes contextos
- Lógica de navegación encapsulada
- Estado preservado automáticamente

### 3. **Escalabilidad**
- Fácil agregar nuevas rutas y branches
- Patrón extensible para nuevos flujos
- Navegación declarativa vs imperativa

### 4. **UX Mejorado**
- Estado de pestañas preservado
- Navegación intuitiva con deep linking
- Transiciones suaves entre pantallas

### 5. **Flexibilidad**
- Soporte para múltiples patrones de navegación
- Rutas paramétricas dinámicas
- Contexto específico por ruta

---

## Consideraciones Técnicas

### Performance
- `IndexedStack` mantiene widgets en memoria
- Ideal para tabs con estado complejo
- Considerar `PageView` para apps con muchas pestañas

### State Management
- GoRouter maneja automáticamente el estado de navegación
- Compatible con Provider, Riverpod, Bloc, etc.
- Estado de widgets preservado entre cambios de pestaña

### Testing
- Rutas como objetos facilitan unit testing
- MockGoRouter para testing de navegación
- Testeable navegación declarativa

### Deep Linking
- URLs amigables y RESTful
- Soporte nativo para deep links
- Redirección automática de rutas

---

Esta documentación proporciona una visión completa del proyecto GoRouter POC, desde su arquitectura hasta sus patrones de implementación, sirviendo como referencia tanto para desarrolladores como para stakeholders técnicos.