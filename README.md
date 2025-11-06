# 🔧 Ironmongery - Hardware Store App

Una aplicación móvil de ferretería construida con Flutter que permite a los usuarios explorar y comprar productos de diferentes categorías.

## 📱 Características

- **5 Categorías de Productos:**
  - 🛠️ Herramientas (Tools)
  - 🎨 Pinturas (Paints)
  - 🚿 Plomería (Plumbing)
  - ⚡ Eléctricos (Electrical)
  - 🏗️ Construcción (Construction)

- **Información de Productos:**
  - Nombre del producto
  - Precio
  - Marca
  - Disponibilidad (In Stock / Out of Stock)
  - Imagen

- **Carrito de Compras:**
  - Agregar productos al carrito
  - Ver total de items y precio
  - Eliminar productos del carrito
  - Vista modal del carrito completo

## 🚀 Instalación

1. Clona el repositorio
2. Asegúrate de tener Flutter instalado
3. Ejecuta `flutter pub get`
4. Agrega las imágenes en `lib/icons/` (ver `lib/icons/README.md`)
5. Ejecuta `flutter run`

## 📂 Estructura del Proyecto

```
lib/
├── screens/
│   └── home_page.dart          # Pantalla principal
├── tab/
│   ├── tools_tab.dart          # Pestaña de herramientas
│   ├── paints_tab.dart         # Pestaña de pinturas
│   ├── plumbing_tab.dart       # Pestaña de plomería
│   ├── electrical_tab.dart     # Pestaña de eléctricos
│   └── construction_tab.dart   # Pestaña de construcción
├── utils/
│   ├── product_tile.dart       # Widget reutilizable para productos
│   └── my_tab.dart            # Widget personalizado para pestañas
├── icons/                      # Carpeta para imágenes y iconos
└── main.dart                   # Punto de entrada
```

## 🎨 Colores por Categoría

- **Tools:** Gris/Azul acero
- **Paints:** Colores variados según tipo de pintura
- **Plumbing:** Azul agua
- **Electrical:** Naranja/Amarillo
- **Construction:** Naranja/Rojo ladrillo

## 📝 Notas

- Los productos con `inStock: false` no se pueden agregar al carrito
- El carrito muestra el total acumulado
- Diseño responsive con GridView
- Material Design 3

## 🔄 Próximas Mejoras

- [ ] Integración con base de datos
- [ ] Sistema de favoritos funcional
- [ ] Búsqueda de productos
- [ ] Filtros por precio/marca
- [ ] Proceso de checkout completo
