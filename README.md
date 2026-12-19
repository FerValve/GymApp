# GymApp — Examen Final DAM2

Aplicación iOS en SwiftUI conectada a la API de wger y Cloud Firestore para consultar ejercicios y gestionar una rutina en tiempo real.

## Integrantes

| Código | Apellidos y nombres |
|---|---|
| i202505855 | Valverde Telles Luis Fernado |
| i202505673 | Vargas Checmapocco Esteban Anthony |

## Estructura del proyecto

| Ruta / Archivo | Descripción |
| :--- | :--- |
| `GymApp/GymAppApp.swift` | Punto de entrada e inicialización de Firebase (`FirebaseApp.configure()`). |
| `GymApp/ContentView.swift` | Navegación principal (`TabView`: Ejercicios / Mi rutina) y ciclo del listener. |
| `GymApp/Models/` | `Exercise.swift`, `ExerciseDTO.swift`, `RoutineItem.swift`. |
| `GymApp/Services/` | `ExerciseAPIService.swift` (API wger) y `RoutineService.swift` (Firestore). |
| `GymApp/ViewModels/` | `ExercisesViewModel.swift` y `RoutineViewModel.swift`. |
| `GymApp/Views/` | `ExercisesView`, `ExerciseDetailView`, `ExerciseCard`, `ExerciseImage`, `RoutineView`. |
| `GymApp/Data/SampleExercises.swift` | Datos de prueba para `#Preview`. |
| `firestore.rules` | Reglas de seguridad de Cloud Firestore (P05). |
| `SUSTENTACION.md` | Guion de respuestas para la sustentación oral (P01–P05). |

## Capturas

<table>
<tr>
<td align="center" valign="top"><img src="capturas/01_Ejercicios_cargando_desde_la_API.png" width="200" alt="1. Ejercicios cargando"><br><b>1. Cargando API</b><br><sub>P01: estado de carga inicial</sub></td>
<td align="center" valign="top"><img src="capturas/02_Ejercicios_grid_con_AsyncImage.png" width="200" alt="2. Grid de ejercicios"><br><b>2. Grid ejercicios</b><br><sub>P01: grilla con AsyncImage</sub></td>
<td align="center" valign="top"><img src="capturas/03_Ejercicios_error_y_Reintentar.png" width="200" alt="3. Error y Reintentar"><br><b>3. Error de red</b><br><sub>P01: estado de error y Reintentar</sub></td>
</tr>
<tr>
<td align="center" valign="top"><img src="capturas/04_Detalle_guardar_en_Firestore.png" width="200" alt="4. Detalle guardar"><br><b>4. Detalle guardar</b><br><sub>P02–P03: agregar a rutina</sub></td>
<td align="center" valign="top"><img src="capturas/05_Detalle_ya_esta_en_Mi_rutina.png" width="200" alt="5. En mi rutina"><br><b>5. Ya guardado</b><br><sub>P03: estado En mi rutina</sub></td>
<td align="center" valign="top"><img src="capturas/06_Mi_rutina_Firestore_en_tiempo_real.png" width="200" alt="6. Mi rutina"><br><b>6. Mi rutina</b><br><sub>P04: listener en tiempo real</sub></td>
</tr>
<tr>
<td align="center" valign="top"><img src="capturas/07_firestore_rutina.png.png" width="200" alt="7. Firestore rutina"><br><b>7. Cloud Firestore</b><br><sub>P03–P04: documento persistido</sub></td>
<td align="center" valign="top"><img src="capturas/08_filtro_categorias.png" width="200" alt="8. Filtro categorías"><br><b>8. Filtro categorías</b><br><sub>P02: filtrado por grupo muscular</sub></td>
<td></td>
</tr>
</table>

## Entregables (P01–P05)

- **P01:** Consumo de API wger y estados de carga (`ExercisesViewModel`, `ExerciseAPIService`).
- **P02:** Detalle de ejercicio y navegación (`ExercisesView`, `ExerciseDetailView`).
- **P03:** Guardado en Firestore (`RoutineService`, `RoutineViewModel`).
- **P04:** Lista en tiempo real con listener (`RoutineView`, `RoutineService`).
- **P05:** Reglas de seguridad publicadas en Firebase (`firestore.rules`).

## Configuración para ejecutar (Xcode)

1. Clonar el repositorio y abrir `GymApp.xcodeproj` en Xcode.
2. Agregar el archivo `GoogleService-Info.plist` (compartido de forma privada por el equipo) dentro de la carpeta `GymApp/`.
3. Verificar en Xcode que `GoogleService-Info.plist` tenga marcado **Target Membership** en **GymApp**.
4. Esperar a que Swift Package Manager resuelva `firebase-ios-sdk` (`FirebaseCore` y `FirebaseFirestore`) y compilar (`⌘B` / `⌘R`).

> **Nota:** `GoogleService-Info.plist` está excluido en `.gitignore` para no exponer credenciales en un repositorio público.


