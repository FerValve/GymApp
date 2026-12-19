import SwiftUI

// P02: detalle . P03: guardar en Firestore
struct ExerciseDetailView: View {
    let exercise: Exercise
    @Environment(RoutineViewModel.self) private var routine

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Color(.secondarySystemBackground)
                    .frame(maxWidth: .infinity)
                    .frame(height: 260)
                    .overlay {
                        ExerciseImage(url: exercise.imageURL)
                    }
                    .clipShape(.rect(cornerRadius: 16))

                Text(exercise.name)
                    .font(.largeTitle.bold())

                Text(exercise.category)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                if !exercise.muscles.isEmpty {
                    Text("Músculos: \(exercise.muscles.joined(separator: ", "))")
                        .font(.subheadline)
                        .foregroundStyle(.tint)
                }

                Text(exercise.summary)
                    .fixedSize(horizontal: false, vertical: true)

                Button {
                    routine.add(exercise)
                } label: {
                    Label(routine.contains(exercise) ? "En mi rutina" : "Agregar a mi rutina",
                          systemImage: routine.contains(exercise) ? "checkmark" : "plus")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .disabled(routine.contains(exercise))
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 96)
        }
        .navigationTitle(exercise.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ExerciseDetailView(exercise: SampleExercises.all[0])
    }
    .environment(RoutineViewModel())
}