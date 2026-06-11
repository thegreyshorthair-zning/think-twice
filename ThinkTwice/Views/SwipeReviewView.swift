import SwiftUI

struct SwipeReviewView: View {
    let items: [ReminderItem]
    @State private var viewModel = SwipeReviewViewModel()
    @State private var pendingDelayItem: ReminderItem?

    var body: some View {
        NavigationStack {
            ZStack {
                if items.isEmpty {
                    ContentUnavailableView(
                        "Nothing due",
                        systemImage: "checkmark.circle",
                        description: Text("New reminders will appear here when their delay is over.")
                    )
                } else {
                    ZStack {
                        ForEach(Array(items.prefix(4).enumerated()), id: \.element.notificationID) { index, item in
                            ReminderCardView(item: item) { action in
                                handle(action, item: item)
                            }
                            .scaleEffect(1 - CGFloat(index) * 0.035)
                            .offset(y: CGFloat(index) * 14)
                            .zIndex(Double(items.count - index))
                        }
                    }
                    .padding(20)
                }

                if let pendingDelayItem {
                    DelayLengthPickerOverlay(
                        itemTitle: pendingDelayItem.title,
                        onSelect: { delay in
                            viewModel.delayFurther(pendingDelayItem, delay: delay)
                            self.pendingDelayItem = nil
                        },
                        onCancel: {
                            self.pendingDelayItem = nil
                        }
                    )
                    .transition(.opacity.combined(with: .scale(scale: 0.96)))
                    .zIndex(100)
                }
            }
            .navigationTitle("Review")
            .animation(.spring(response: 0.24, dampingFraction: 0.86), value: pendingDelayItem?.notificationID)
        }
    }

    private func handle(_ action: CardSwipeAction, item: ReminderItem) {
        switch action {
        case .reject:
            viewModel.reject(item)
        case .commit:
            viewModel.commit(item)
        case .delay:
            pendingDelayItem = item
        }
    }
}

private struct DelayLengthPickerOverlay: View {
    let itemTitle: String
    let onSelect: (ReminderDelay) -> Void
    let onCancel: () -> Void

    private var delayChoices: [ReminderDelay] {
        ReminderDelay.allCases.filter { $0 != .immediate }
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.22)
                .ignoresSafeArea()
                .onTapGesture(perform: onCancel)

            VStack(alignment: .leading, spacing: 18) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Delay reminder")
                            .font(.title3.bold())
                        Text(itemTitle.isEmpty ? "Untitled thought" : itemTitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }

                    Spacer()

                    Button(action: onCancel) {
                        Image(systemName: "xmark")
                            .font(.headline)
                            .frame(width: 34, height: 34)
                            .background(Color(.tertiarySystemGroupedBackground))
                            .clipShape(Circle())
                    }
                    .accessibilityLabel("Cancel delay")
                }

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 112), spacing: 12)], spacing: 12) {
                    ForEach(delayChoices) { delay in
                        Button {
                            onSelect(delay)
                        } label: {
                            Text(delay.label)
                                .font(.headline)
                                .frame(maxWidth: .infinity, minHeight: 52)
                        }
                        .buttonStyle(.borderedProminent)
                        .accessibilityIdentifier("delayChoice-\(delay.rawValue)")
                    }
                }
            }
            .padding(22)
            .frame(maxWidth: 360)
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .shadow(color: .black.opacity(0.2), radius: 24, y: 12)
            .padding(24)
        }
        .accessibilityIdentifier("delayLengthPicker")
    }
}
