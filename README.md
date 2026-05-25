# 119 Apps Flutter de Aprendizaje

Una mini-app Flutter por cada recurso oficial de **[docs.flutter.dev/reference/learning-resources](https://docs.flutter.dev/reference/learning-resources)**.

**Total: 119 apps** (Demos: 4, Taller: 1, Codelabs: 20, Dart Quickstarts: 7, Recipes: 73, Flutter Quickstarts: 14).

---

## Cómo correr cualquier app

Cada carpeta es un proyecto Flutter mínimo. Como solo incluyen `lib/`, `pubspec.yaml` y `README.md`, hay que generar los archivos de plataforma (`android/`, `ios/`, `web/`, etc) con `flutter create .` antes de correr:

```bash
cd 001_app_hibrida
flutter create .
flutter pub get
flutter run
```

---

## Nivel de detalle

Cada app es **mínima ejecutable** (~30-150 líneas) — demuestra el concepto del recurso oficial pero sin extras. Los recursos que originalmente requieren configuración externa (Firebase, AdMob, IAP, Google Maps API key, plugins de cámara o sqflite) se implementan como **demos simplificados** que corren standalone, con comentarios explicando la configuración real.

---

## Índice de las 119 apps

### Demos (4)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 001 | `001_app_hibrida` | Add-to-app sample |
| 002 | `002_pantalla_carga` | Android animated splash screen |
| 003 | `003_app_clip_ios` | iOS App Clip |
| 004 | `004_vista_nativa_swift` | iOS Swift Platform View |

### Taller (1)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 005 | `005_taller_primera_app` | Your first Flutter app workshop |

### Codelabs (20)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 006 | `006_mi_primera_app` | Your first Flutter app |
| 007 | `007_registros_y_patrones` | Records and Patterns in Dart |
| 008 | `008_animaciones` | Animations in Flutter |
| 009 | `009_transiciones_material` | Building beautiful transitions with Material Motion |
| 010 | `010_inspector_de_layout` | Debug layout issues with Flutter Inspector |
| 011 | `011_material_101_basico` | MDC-101: Material Components Basics |
| 012 | `012_material_102_estructura` | MDC-102: Material Structure and Layout |
| 013 | `013_material_103_temas` | MDC-103: Material Theming |
| 014 | `014_material_104_avanzado` | MDC-104: Material Advanced Components |
| 015 | `015_anuncios_admob` | Adding AdMob Ads |
| 016 | `016_anuncios_en_linea` | AdMob banner and native inline ads |
| 017 | `017_compras_en_app` | Adding in-app purchases |
| 018 | `018_login_firebase` | Add user authentication with FirebaseUI |
| 019 | `019_firebase_basico` | Get to know Firebase for Flutter |
| 020 | `020_notificaciones_push` | Notifications with Firebase Cloud Messaging |
| 021 | `021_juego_palabras` | Build a word puzzle |
| 022 | `022_juego_arkanoid` | Introduction to Flame with Flutter |
| 023 | `023_mapas_google` | Adding Google Maps |
| 024 | `024_navegador_web` | Adding WebView |
| 025 | `025_widget_pantalla_inicio` | Adding Home Screen widget |

### Dart Quickstarts (7)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 026 | `026_app_consola` | Command-line app |
| 027 | `027_metodos_de_extension` | Extension methods |
| 028 | `028_ffi_codigo_nativo` | FFI |
| 029 | `029_isolates_consola` | Isolates in CLI |
| 030 | `030_compilar_a_binario` | Native Dart app |
| 031 | `031_dart_en_servidor` | Server-side Dart |
| 032 | `032_publicar_paquete` | Package constraint solver |

### Recipe — Animación (4)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 033 | `033_transicion_de_pagina` | Animate a page route transition |
| 034 | `034_animacion_con_resorte` | Animate with spring physics |
| 035 | `035_contenedor_animado` | AnimatedContainer |
| 036 | `036_desvanecimiento` | Fade widget with AnimatedOpacity |

### Recipe — Diseño (7)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 037 | `037_menu_lateral` | Add a Drawer to a screen |
| 038 | `038_mensajes_emergentes` | Display a SnackBar |
| 039 | `039_fuentes_en_paquete` | Export fonts from a package |
| 040 | `040_orientacion_pantalla` | Update UI based on orientation |
| 041 | `041_fuente_personalizada` | Use a custom font |
| 042 | `042_temas_y_colores` | Use themes to share colors/font styles |
| 043 | `043_pestanas` | Work with tabs |

### Recipe — Efectos (7)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 044 | `044_boton_de_descarga` | Download button |
| 045 | `045_navegacion_anidada` | Nested navigation flow |
| 046 | `046_efecto_parallax` | Parallax scrolling |
| 047 | `047_carga_con_brillo` | Shimmer loading |
| 048 | `048_menu_escalonado` | Staggered menu animation |
| 049 | `049_boton_expandible` | Expandable FAB |
| 050 | `050_arrastrar_elementos` | Drag UI element |

### Recipe — Formularios (5)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 051 | `051_validar_formulario` | Build a form with validation |
| 052 | `052_estilo_campos_texto` | Create and style a text field |
| 053 | `053_enfocar_campos` | Focus on a text field |
| 054 | `054_detectar_cambios_texto` | Handle text field changes |
| 055 | `055_obtener_valor_texto` | Retrieve text field value |

### Recipe — Juegos (3)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 056 | `056_logros_y_marcadores` | Achievements and leaderboards |
| 057 | `057_juego_multijugador` | Add multiplayer support |
| 058 | `058_anuncios_en_juego` | Add ads to your mobile game |

### Recipe — Gestos (3)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 059 | `059_efecto_onda_toque` | Add Material touch ripples |
| 060 | `060_detectar_toques` | Handle taps |
| 061 | `061_deslizar_para_eliminar` | Implement swipe to dismiss |

### Recipe — Imágenes (2)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 062 | `062_imagen_de_internet` | Display images from the internet |
| 063 | `063_imagen_con_desvanecido` | Fade in images with placeholder |

### Recipe — Listas (7)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 064 | `064_lista_en_cuadricula` | Grid lists |
| 065 | `065_lista_horizontal` | Horizontal list |
| 066 | `066_lista_con_tipos_mixtos` | Lists with different types of items |
| 067 | `067_barra_flotante` | Floating app bar |
| 068 | `068_lista_basica` | Basic list |
| 069 | `069_lista_larga_eficiente` | Work with long lists |
| 070 | `070_lista_con_espaciado` | Lists with spaced items |

### Recipe — Navegación (8)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 071 | `071_animacion_hero` | Animate widget across screens |
| 072 | `072_navegacion_basica` | Navigate to a new screen and back |
| 073 | `073_rutas_con_nombre` | Navigate with named routes |
| 074 | `074_argumentos_en_rutas` | Pass args to a named route |
| 075 | `075_enlaces_android` | Set up Android app links |
| 076 | `076_enlaces_ios` | Set up iOS universal links |
| 077 | `077_devolver_datos` | Return data from a screen |
| 078 | `078_enviar_datos_pantalla` | Send data to a new screen |

### Recipe — Networking (7)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 079 | `079_obtener_datos_get` | Fetch data from the internet |
| 080 | `080_peticiones_autenticadas` | Make authenticated requests |
| 081 | `081_enviar_datos_post` | Send data to the internet |
| 082 | `082_actualizar_datos_put` | Update data over the internet |
| 083 | `083_eliminar_datos` | Delete data on the internet |
| 084 | `084_websockets` | WebSockets |
| 085 | `085_json_en_segundo_plano` | Parse JSON in the background |

### Recipe — Persistencia (3)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 086 | `086_base_de_datos_sqlite` | SQLite |
| 087 | `087_leer_y_escribir_archivos` | Read and write files |
| 088 | `088_guardar_preferencias` | Store key-value data on disk |

### Recipe — Plugins (2)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 089 | `089_reproductor_de_video` | Play and pause video |
| 090 | `090_camara_de_fotos` | Take pictures with camera |

### Recipe — Mantenimiento (1)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 091 | `091_reporte_de_errores` | Report errors to a service |

### Recipe — Pruebas (8)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 092 | `092_medir_rendimiento` | Performance profiling |
| 093 | `093_pruebas_unitarias` | Write unit tests |
| 094 | `094_pruebas_de_widgets` | Widget tests |
| 095 | `095_simular_dependencias` | Mock dependencies |
| 096 | `096_buscar_widgets` | Find widgets |
| 097 | `097_probar_scroll` | Scrolling in widget tests |
| 098 | `098_probar_orientacion` | Orientation in widget tests |
| 099 | `099_probar_toques_y_arrastre` | Tap, drag and enter text |

### Recipe — Arquitectura (6)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 100 | `100_arquitectura_sql` | Persistent storage — SQL |
| 101 | `101_manejo_de_resultados` | Error handling with Result |
| 102 | `102_estado_optimista` | Optimistic state |
| 103 | `103_modo_sin_conexion` | Offline-first support |
| 104 | `104_arquitectura_clave_valor` | Persistent storage — key-value |
| 105 | `105_patron_comando` | Command pattern |

### Flutter Quickstarts (14)
| # | Carpeta | Recurso oficial |
|---|---------|-----------------|
| 106 | `106_transformar_recursos` | Asset transformation |
| 107 | `107_canales_segundo_plano` | Background isolate channels |
| 108 | `108_interfaz_escritorio` | Desktop photo search UI |
| 109 | `109_tema_dinamico` | AI generated dynamic theme |
| 110 | `110_app_de_formulario` | Form app |
| 111 | `111_tareas_con_gemini` | AI todo list with Gemini |
| 112 | `112_mapas_google_qs` | Google Maps plugin |
| 113 | `113_rutas_con_gorouter` | Navigation and routing |
| 114 | `114_diseno_por_plataforma` | Platform adaptive design |
| 115 | `115_shader_simple` | Simple fragment shader |
| 116 | `116_app_para_pruebas` | Testing app |
| 117 | `117_incrustar_en_html` | Web element embedding |
| 118 | `118_incrustar_en_angular` | ng-flutter (Angular embedding) |
| 119 | `119_canales_de_plataforma` | Platform channels |

---

## Apps simplificadas (sin configuración externa)

Las siguientes apps reemplazan la configuración externa por demos standalone que corren sin API keys ni plugins nativos:

- **015, 016, 058** — AdMob (banner placeholder en vez de `google_mobile_ads`).
- **017** — Compras en app (UI estática con los 3 tipos: consumible / no-consumible / suscripción).
- **018, 019, 020** — Firebase (Auth, Firestore RSVP, FCM) en memoria.
- **022** — Flame (Arkanoid implementado con `Ticker` y `CustomPainter`).
- **023, 112** — Google Maps (mapa simulado con gradient + markers).
- **024** — WebView (UI simulada).
- **086** — SQLite (en memoria, sin `sqflite`).
- **087** — Leer/escribir archivos (en memoria, sin `path_provider`).
- **089** — `video_player` (progressbar animado).
- **090** — Cámara (botón que añade timestamps a una lista).
- **091** — Reporte de errores (`FlutterError.reportError` a una lista local).
- **111** — Gemini (respuestas hardcodeadas, sin `google_generative_ai`).

Cada una incluye comentarios explicando el setup real.

---

## APIs públicas usadas (no requieren API key)

- `jsonplaceholder.typicode.com` (apps 079-083, 085)
- `picsum.photos` (apps 062, 063)
- `httpbin.org` (app 080)
- `wss://echo.websocket.events` (app 084)

---

## Paquetes externos usados

Se agregan al `pubspec.yaml` solo en las apps que los necesitan:

- `english_words` — apps 005, 006
- `provider` — app 006
- `animations` — app 009
- `google_fonts` — app 041
- `http` — apps 079-083, 085
- `web_socket_channel` — app 084
- `shared_preferences` — apps 088, 104
- `go_router` — app 113
