import SwiftData
import SwiftUI

struct NewReminderView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = NewReminderViewModel()
    @FocusState private var focusedField: Field?
    @Environment(\.dismiss) private var dismiss

    let notificationService: NotificationService
    var onSave: (() -> Void)?

    enum Field {
        case title
        case note
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("What do you want to think twice about?", text: $viewModel.title)
                        .focused($focusedField, equals: .title)
                    TextEditor(text: $viewModel.note)
                        .frame(minHeight: 140)
                        .focused($focusedField, equals: .note)
                        .overlay(alignment: .topLeading) {
                            if viewModel.note.isEmpty {
                                Text("Optional note")
                                    .foregroundStyle(.secondary)
                                    .padding(.top, 8)
                                    .padding(.leading, 4)
                            }
                        }
                }

                Section("Delay") {
                    DelayPickerView(selection: $viewModel.selectedDelay)
                }
            }
            .navigationTitle("New Reminder")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel", role: .cancel) {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save", systemImage: "checkmark") {
                        save()
                    }
                    .disabled(!viewModel.canSave)
                }
            }
        }
    }

    private func save() {
        let item = viewModel.makeReminder()
        modelContext.insert(item)
        notificationService.scheduleNotification(for: item)
        viewModel.reset()
        focusedField = nil
        onSave?()
    }
}
