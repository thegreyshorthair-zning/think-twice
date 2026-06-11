import SwiftUI

struct DelayPickerView: View {
    @Binding var selection: ReminderDelay
    @State private var isTargeted = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 92), spacing: 12)], spacing: 12) {
                ForEach(ReminderDelay.allCases) { delay in
                    Text(delay.label)
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(selection == delay ? Color.accentColor : Color(.secondarySystemGroupedBackground))
                        .foregroundStyle(selection == delay ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .draggable(delay.rawValue)
                        .onTapGesture {
                            selection = delay
                        }
                }
            }

            VStack(spacing: 8) {
                Image(systemName: "tray.and.arrow.down")
                    .font(.title2)
                Text("Drop here: \(selection.label)")
                    .font(.subheadline.weight(.semibold))
            }
            .frame(maxWidth: .infinity, minHeight: 92)
            .background(isTargeted ? Color.accentColor.opacity(0.18) : Color(.tertiarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(isTargeted ? Color.accentColor : Color.secondary.opacity(0.25), lineWidth: 1)
            }
            .dropDestination(for: String.self) { items, _ in
                guard let rawValue = items.first, let delay = ReminderDelay(rawValue: rawValue) else {
                    return false
                }
                selection = delay
                return true
            } isTargeted: { targeted in
                isTargeted = targeted
            }
        }
        .padding(.vertical, 8)
    }
}
