# TradeSpot Frontend

Frontend multiplataforma de TradeSpot construido con Flutter y Dart. La misma
base de código se prepara para ejecutarse en web, Android y escritorio.

## Estado actual

- `Panel` muestra una pantalla de demostración con un contador.
- `Mercados` y `Cartera` tienen navegación y pantallas placeholder; aún no
  muestran datos reales.
- Las tres pantallas comparten el logo de TradeSpot como marca de agua al 10 %
  de opacidad.
- La navegación es adaptable: usa una barra lateral a partir de 700 px de ancho
  y una barra inferior en pantallas más estrechas.
- La integración con el backend todavía está pendiente.

## Estructura

```text
lib/
├── main.dart                         Punto de entrada
├── app/
│   ├── app.dart                      Configuración raíz y tema
│   └── app_shell.dart                Navegación y disposición adaptable
├── core/
│   ├── networking/                   Integración futura con el backend
│   └── theme/app_theme.dart          Tema común
├── features/
│   ├── dashboard/presentation/       Panel
│   ├── markets/presentation/         Mercados
│   └── portfolio/presentation/       Cartera
└── shared/widgets/                   Widgets compartidos y marca de agua
```

El logo se encuentra en `assets/images/tradespot_logo.png` y se declara como
recurso Flutter en `pubspec.yaml`.

## Ejecutar

Desde la carpeta `tradespot_frontend`:

```powershell
flutter pub get
flutter run -d chrome
```

También se puede usar `flutter run -d windows` o `flutter run -d <device-id>`
para otro dispositivo detectado por Flutter. Compilar para Windows requiere
Visual Studio con las herramientas de desarrollo de escritorio con C++.

## Comprobaciones

```powershell
flutter analyze
flutter test
```

## Bitácora de merges a `main`

Registro basado en los merges disponibles en `origin/main`.

| Fecha      | Pull request                                                | Merge     | Resumen                                          |
| ---------- | ----------------------------------------------------------- | --------- | ------------------------------------------------ |
| 2026-12-06 | [#1](https://github.com/Pabololo/tradespot_frontend/pull/1) | `c204bbb` | Añadida la estructura modular inicial de `lib/`. |
| 2026-12-06 | [#2](https://github.com/Pabololo/tradespot_frontend/pull/2) | `d6abc92` | Añadido el logo de TradeSpot.                    |

Para mantener esta bitácora, añade una fila por cada nuevo pull request que se
fusione a `main`, con fecha, número, hash corto y resumen de los cambios.
