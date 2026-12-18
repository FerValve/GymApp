# GymApp — Examen Final DAM2

Aplicación iOS en SwiftUI conectada a la API de wger y Cloud Firestore para consultar ejercicios y gestionar una rutina en tiempo real.

## Integrantes

| Código | Apellidos y nombres |
|---|---|
| i202505855 | Valverde Telles Luis Fernado |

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

## Configuración para ejecutar (Xcode)

1. Clonar el repositorio y abrir `GymApp.xcodeproj` en Xcode.
2. Agregar el archivo `GoogleService-Info.plist` (compartido de forma privada por el equipo) dentro de la carpeta `GymApp/`.
3. Verificar en Xcode que `GoogleService-Info.plist` tenga marcado **Target Membership** en **GymApp**.
4. Esperar a que Swift Package Manager resuelva `firebase-ios-sdk` (`FirebaseCore` y `FirebaseFirestore`) y compilar (`⌘B` / `⌘R`).

> **Nota:** `GoogleService-Info.plist` está excluido en `.gitignore` para no exponer credenciales en un repositorio público.

## Entregables (P01–P05)

- **P01:** Consumo de API wger y estados de carga (`ExercisesViewModel`, `ExerciseAPIService`).
- **P02:** Detalle de ejercicio y navegación (`ExercisesView`, `ExerciseDetailView`).
- **P03:** Guardado en Firestore (`RoutineService`, `RoutineViewModel`).
- **P04:** Lista en tiempo real con listener (`RoutineView`, `RoutineService`).
- **P05:** Reglas de seguridad publicadas en Firebase (`firestore.rules`).



