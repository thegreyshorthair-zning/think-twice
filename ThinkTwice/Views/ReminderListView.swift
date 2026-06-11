import SwiftUI

struct ReminderListView: View {
    let items: [ReminderItem]
    var title = "Later"
    var emptyTitle = "No upcoming reminders"
    var emptySystemImage = "clock"
    var emptyDescription = "Saved reminders that are not due yet will appear here."
    var datePrefix = "Due"

    var body: some View {
        NavigationStack {
            List {
                if items.isEmpty {
                    ContentUnavailableView(
                        emptyTitle,
                        systemImage: emptySystemImage,
                        description: Text(emptyDescription)
                    )
                } else {
                    ForEach(items, id: \.notificationID) { item in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(item.title.isEmpty ? "Untitled thought" : item.title)
                                .font(.headline)
                            if !item.note.isEmpty {
                                Text(item.note)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(2)
                            }
                            Text("\(datePrefix) \((item.lastReviewedAt ?? item.remindAt).formatted(date: .abbreviated, time: .shortened))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle(title)
        }
    }
}
