import SwiftUI

struct ExerciseCard: View {
    let exercise: Exercise

    private let imageHeight: CGFloat = 150

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Color(.secondarySystemBackground)
                .frame(height: imageHeight)
                .overlay {
                    ExerciseImage(url: exercise.imageURL)
                }
                .clipShape(.rect(cornerRadius: 12))

            Text(exercise.name)
                .font(.headline)
                .lineLimit(2)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity, minHeight: 40, maxHeight: 40, alignment: .topLeading)

            Text(exercise.category)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
    }
}

#Preview {
    ExerciseCard(exercise: SampleExercises.all[0])
        .frame(width: 170)
        .padding()
}