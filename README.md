# Widgets y Componetización en Flutter

Proyecto práctico desarrollado en Flutter para demostrar el uso de los widgets fundamentales de interfaz y la estrategia de componetización para reutilizar código.

## Widgets Principales Utilizados

- **Estructura base:** `MaterialApp`, `Scaffold`, `AppBar` y `SafeArea`.
- **Disposición y espaciado (Layout):** `Column`, `Row`, `Expanded`, `Padding` y `SizedBox`.
- **Listas eficientes:** `ListView.builder` para construir tarjetas dinámicamente.
- **Elementos visuales e interacción:** `Card`, `Container` (`BoxDecoration`), `CircleAvatar`, `Icon`, `IconButton` y `SnackBar`.

## Estrategia de Componetización (`lib/widgets/`)

Para evitar código repetitivo dentro de `main.dart`, la interfaz se dividió en componentes independientes y parametrizados:

1. **`HeaderProfileCard` (`lib/widgets/header_profile_card.dart`):** Encapsula el encabezado destacado recibiendo `title`, `subtitle` e `icon` por constructor.
2. **`FeatureItemCard` (`lib/widgets/feature_item_card.dart`):** Tarjeta reutilizable que recibe datos dinámicos y un callback (`onActionPressed`), permitiendo renderizar múltiples elementos dentro de `ListView.builder` sin duplicar código.