import SwiftData
import SwiftUI

struct HomeView: View {
    @Query(sort: \ReminderItem.remindAt) private var reminders: [ReminderItem]
    @State private var selectedTab = 0
    @State private var isShowingNewReminder = false

    let notificationService: NotificationService

    private var dueReminders: [ReminderItem] {
        reminders.filter(\.isDue)
    }

    private var upcomingReminders: [ReminderItem] {
        reminders.filter { $0.status == .active && !$0.isDue }
    }

    private var committedReminders: [ReminderItem] {
        reminders.filter { $0.status == .committed }
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            TabView(selection: $selectedTab) {
                SwipeReviewView(items: dueReminders)
                    .tabItem {
                        Label("Review", systemImage: "rectangle.stack")
                    }
                    .badge(dueReminders.count)
                    .tag(0)

                ReminderListView(items: upcomingReminders)
                    .tabItem {
                        Label("Later", systemImage: "clock")
                    }
                    .tag(1)

                ReminderListView(
                    items: committedReminders,
                    title: "Committed",
                    emptyTitle: "No committed items",
                    emptySystemImage: "checkmark.circle",
                    emptyDescription: "Items you commit to from Review will appear here.",
                    datePrefix: "Committed"
                )
                .tabItem {
                    Label("Committed", systemImage: "checkmark.circle")
                }
                .tag(2)
            }

            Button {
                isShowingNewReminder = true
            } label: {
                Image(systemName: "plus")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(.white)
                    .frame(width: 58, height: 58)
                    .background(Color.accentColor)
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.22), radius: 12, y: 6)
            }
            .accessibilityLabel("New Reminder")
            .accessibilityIdentifier("floatingNewReminderButton")
            .padding(.trailing, 22)
            .padding(.bottom, 72)
        }
        .sheet(isPresented: $isShowingNewReminder) {
            NewReminderView(notificationService: notificationService) {
                isShowingNewReminder = false
                selectedTab = 0
            }
            .presentationDetents([.large])
        }
        .task {
            await notificationService.requestAuthorization()
        }
    }
}
