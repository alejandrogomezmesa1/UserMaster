# UserMaster

App base en Flutter con **Clean Architecture** (Taller 2). Implementa la interfaz y la navegación de 6 pantallas sin backend: el inicio de sesión y la carga de datos se simulan con estados locales y `Future.delayed`.

🔗 **App desplegada:** https://alejandrogomezmesa1.github.io/UserMaster/

## Pantallas

| Pantalla | Archivo | Qué hace |
| --- | --- | --- |
| Splash | `splash_page.dart` | Logo de Flutter centrado sobre el color principal; a los 3 s redirige al Login. |
| Inicio de sesión | `login_page.dart` | Campos de correo y contraseña. **Ingresar** muestra un indicador circular 2 s y lleva al Dashboard. Enlaces a Registrarse y ¿Olvidaste tu contraseña? |
| Registro | `register_page.dart` | Nombre, correo, contraseña y confirmación. **Crear cuenta** valida que las contraseñas coincidan, simula el registro y vuelve al Login. |
| Recuperar contraseña | `forgot_password_page.dart` | Campo de correo; **Enviar enlace de recuperación** muestra un SnackBar. |
| Dashboard | `dashboard_page.dart` | `BottomNavigationBar` con Inicio y Perfil. Inicio saluda con "Hola, Usuario" y muestra un `ListView` con 5 `Card`. |
| Perfil | `profile_page.dart` | Avatar genérico, nombre y correo. El botón rojo **Cerrar sesión** borra el historial de navegación y vuelve al Login. |

## Flujo de navegación

```
Splash ──3 s──▶ Login ──Ingresar (2 s)──▶ Dashboard [Inicio | Perfil]
                 │  ▲                                        │
                 │  └──────── Cerrar sesión (sin historial) ─┘
                 ├──▶ Registro ──Crear cuenta──▶ vuelve al Login
                 └──▶ Recuperar contraseña ──▶ SnackBar
```

## Estructura del proyecto

```
lib/
├── main.dart                      # Punto de entrada (MaterialApp, tema y rutas)
├── core/                          # Recursos compartidos
│   ├── routes/app_routes.dart     # Rutas con nombre
│   └── theme/app_theme.dart       # Color principal y tema
└── features/
    ├── auth/
    │   ├── data/                  # Capa de datos (simulada en este taller)
    │   ├── domain/entities/       # Entidad User
    │   └── presentation/pages/    # Splash, Login, Registro, Recuperar contraseña
    ├── dashboard/presentation/pages/
    └── profile/presentation/pages/
```

| Capa | Responsabilidad |
| --- | --- |
| `presentation` | Pantallas y widgets: lo que ve el usuario. |
| `domain` | Entidades y reglas de negocio (`User`). |
| `data` | Acceso a APIs o bases de datos; aquí se simula con `Future.delayed`. |
| `core` | Tema, colores y rutas compartidos. |

## Cómo ejecutarlo

Requisitos: Flutter 3.x (Dart 3) y Chrome.

```bash
flutter pub get
flutter run -d chrome
```

Pruebas de widgets (flujo completo, validación del registro y SnackBar):

```bash
flutter test
```

## Despliegue (CI/CD)

Cada `push` a `main` ejecuta el workflow [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml), que compila la versión web (`flutter build web --base-href "/UserMaster/"`) y la publica en GitHub Pages.

## Autor

Alejandro Gómez Mesa — [@alejandrogomezmesa1](https://github.com/alejandrogomezmesa1)
