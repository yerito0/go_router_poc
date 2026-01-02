import 'package:go_router/go_router.dart';
import '../pages/app_layout.dart';
import 'routes/home_route.dart';
import 'routes/categories_route.dart';
import 'routes/plp_route.dart';
import 'routes/pdp_route.dart';
import 'routes/explore_route.dart';
import 'routes/favorites_route.dart';
import 'routes/flow_step_route.dart';
import 'routes/flow_details_route.dart';
import 'routes/flow_summary_route.dart';
import 'routes/profile_route.dart';
import 'routes/process_start_route.dart';
import 'routes/step_route.dart';
import 'routes/validation_route.dart';
import 'routes/finish_route.dart';
import 'routes/cart_route.dart';

// Configuración del router refactorizado con arquitectura Feature-First y Route-as-Object
final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppLayout(navigationShell: navigationShell);
      },
      
      branches: [
        // BRANCH A: E-commerce Flow (Home → Categories → PLP → PDP)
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
                        // PDP reutilizable - Primera instancia en el flujo E-commerce
                        PdpRoute(name: 'PDP_Ecommerce'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        // BRANCH B: Explore Flow con reutilización de PDP
        StatefulShellBranch(
          routes: [
            ExploreRoute(
              name: 'Explore',
              routes: [
                // PDP reutilizable - Segunda instancia directa desde Explore
                PdpRoute(name: 'PDP_Explore'),
              ],
            ),
          ],
        ),
        // BRANCH C: Favorites - Dynamic Flow con parámetros
        StatefulShellBranch(
          routes: [
            FavoritesRoute(
              name: 'Favorites',
              routes: [
                FlowStepRoute(
                  name: 'FlowStep',
                  routes: [
                    FlowDetailsRoute(
                      name: 'FlowDetails',
                      routes: [
                        FlowSummaryRoute(name: 'FlowSummary'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        // BRANCH D: Profile - Navegación Asimétrica
        StatefulShellBranch(
          routes: [
            ProfileRoute(
              name: 'Profile',
              routes: [
                // PROCESO LARGO con validación
                ProcessStartRoute(
                  isLongProcess: true,
                  name: 'ProcessStartLong',
                  routes: [
                    StepRoute(
                      isLongProcess: true,
                      name: 'StepLong',
                      routes: [
                        ValidationRoute(
                          name: 'Validation',
                          routes: [
                            FinishRoute(name: 'FinishLong'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                // PROCESO CORTO sin validación
                ProcessStartRoute(
                  isLongProcess: false,
                  name: 'ProcessStartShort',
                  routes: [
                    StepRoute(
                      isLongProcess: false,
                      name: 'StepShort',
                      routes: [
                        FinishRoute(name: 'FinishShort'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    // Carrito como ruta independiente fuera del StatefulShellRoute
    CartRoute(
      name: 'Cart',
      routes: [
        // PDP desde carrito - permite volver específicamente al carrito
        PdpRoute(name: 'PDP_Cart'),
      ],
    ),
  ],
);
