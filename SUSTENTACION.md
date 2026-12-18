# Sustentación · preguntas orales y respuestas

## P01 · API y estados

**¿Qué estados tiene `ExercisesViewModel` y para qué sirven?**
`LoadState` tiene tres casos: `.loading` (muestra `ProgressView("Cargando ejercicios…")`), `.failed(String)` (muestra el mensaje y «Reintentar») y `.loaded([Exercise])` (muestra el `LazyVGrid` o el estado vacío). `ExercisesView` hace un `switch viewModel.state`: solo dibuja.

**¿Por qué la app no se congela mientras carga?**
`fetchExercises(category:)` es `async`: con `await` se espera la respuesta de red sin bloquear el hilo principal. La llamamos desde `.task(id: viewModel.category)` en `ExercisesView`, que se ejecuta al aparecer, se relanza al cambiar de categoría y se cancela al salir.

**¿Para qué sirven el DTO y `Codable`?**
`ExerciseInfoResponse` y `ExerciseInfoDTO` reflejan el JSON de wger y son `Decodable`: `JSONDecoder` los llena solo. `toExercise()` los convierte en `Exercise` (priorizando traducción en español, luego inglés, eligiendo la imagen principal y limpiando HTML/entidades como `&nbsp;`).

## P02 · Detalle

**¿Cómo llega el ejercicio al detalle?**
`NavigationLink(value: exercise)` envía el ejercicio como valor y `.navigationDestination(for: Exercise.self)` abre `ExerciseDetailView(exercise: exercise)`. Por eso `Exercise` es `Hashable`.

## P03 · Guardar en Firestore

**¿Qué hace `@DocumentID`?**
Al leer desde Firestore, rellena `id` con el identificador del documento. Al crear un `RoutineItem` nuevo (`id = nil`), Firestore genera el ID al guardar.

**¿Qué hace `addDocument(from:)`?**
Serializa `RoutineItem` con `Codable` y lo guarda como un nuevo documento en la colección `routine`.

**¿Cómo evitas guardar dos veces el mismo ejercicio?**
`contains(_:)` revisa si `exerciseId` ya existe en `items` (sincronizados por el listener); si está, el botón muestra «En mi rutina» y se deshabilita, y `add(_:)` hace `guard !contains(exercise) else { return }`.

## P04 · Mi rutina en tiempo real

**¿Cómo funciona `addSnapshotListener`?**
En `RoutineService.listen`, se registra sobre `routine` ordenada por `addedAt` descendente y dispara el closure cada vez que hay cambios, actualizando «Mi rutina» sin recargar.

**¿Por qué hay que llamar a `remove()`?**
Sin `remove()`, el listener sigue activo en segundo plano recibiendo snapshots y consumiendo lecturas/recursos. `stopListening()` llama a `listener?.remove()` y limpia `listener = nil`.

**¿Por qué usamos `Task { @MainActor in ... }` dentro del listener?**
El callback de Firestore puede ejecutarse fuera del hilo principal; saltamos a `@MainActor` antes de mutar `items` o `errorMessage` porque la UI solo debe actualizarse en el main thread.

## P05 · Reglas

**¿Qué permiten y qué bloquean tus reglas?**
En `firestore.rules` (sobre `routine/{id}`), cualquiera puede leer (`allow read: if true`), crear solo si las claves están en `hasOnly(['exerciseId', 'name', 'category', 'imageURL', 'addedAt'])` con los tipos esperados (`exerciseId is int`, `name is string` con `size() <= 200`, `category is string`, `addedAt is timestamp`), y nadie puede editar ni borrar (`allow update, delete: if false`). Se validan en el servidor aunque se modifique el cliente.