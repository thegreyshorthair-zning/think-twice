import SwiftUI

enum CardSwipeAction {
    case reject
    case commit
    case delay
}

struct ReminderCardView: View {
    let item: ReminderItem
    let onSwipe: (CardSwipeAction) -> Void

    @State private var offset = CGSize.zero

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Label("Due now", systemImage: "bell")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                Text(item.createdAt, style: .date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(item.title.isEmpty ? "Untitled thought" : item.title)
                .font(.largeTitle.bold())
                .lineLimit(3)
                .minimumScaleFactor(0.72)

            if !item.note.isEmpty {
                Text(item.note)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .lineLimit(8)
            }

            Spacer()

            HStack {
                Label("Reject", systemImage: "xmark")
                Spacer()
                Label("Delay", systemImage: "arrow.up")
                Spacer()
                Label("Commit", systemImage: "checkmark")
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(.secondary)
        }
        .padding(24)
        .frame(maxWidth: .infinity, minHeight: 460, maxHeight: 560)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .shadow(color: .black.opacity(0.12), radius: 18, y: 10)
        .rotationEffect(.degrees(Double(offset.width / 24)))
        .offset(offset)
        .gesture(
            DragGesture()
                .onChanged { value in
                    offset = value.translation
                }
                .onEnded { value in
                    let translation = value.translation
                    if translation.height < -120 && abs(translation.height) > abs(translation.width) {
                        withAnimation(.spring(response: 0.28, dampingFraction: 0.82)) {
                            offset = .zero
                        }
                        onSwipe(.delay)
                    } else if translation.width < -120 {
                        complete(.reject, exitOffset: CGSize(width: -900, height: translation.height))
                    } else if translation.width > 120 {
                        complete(.commit, exitOffset: CGSize(width: 900, height: translation.height))
                    } else {
                        withAnimation(.spring(response: 0.28, dampingFraction: 0.82)) {
                            offset = .zero
                        }
                    }
                }
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel(item.title.isEmpty ? "Untitled reminder card" : item.title)
    }

    private func complete(_ action: CardSwipeAction, exitOffset: CGSize) {
        withAnimation(.spring(response: 0.26, dampingFraction: 0.86)) {
            offset = exitOffset
        }
        onSwipe(action)
    }
}
