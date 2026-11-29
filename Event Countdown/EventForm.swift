//
//  EventForm.swift
//  Event Countdown
//
//  Created by Brian Surface on 11/15/26.
//

import SwiftUI

struct EventForm: View {
    @Environment(\.dismiss) private var dismiss
    @State private var event: Event
    let onSave: (Event) -> Void

    init(eventToEdit: Event? = nil, onSave: @escaping (Event) -> Void) {
        self.onSave = onSave
        _event = State(initialValue: eventToEdit ?? Event(
            title: "",
            date: .now,
            textColor: .red
        ))
    }

    var body: some View {
        Form {
            Section(header: Text("Event Details")) {
                TextField("Event Title", text: $event.title)
                DatePicker(selection: $event.date) {
                    Text("Select the date")
                }
                ColorPicker("Select the event color", selection: $event.textColor)
            }
        }
        .toolbar {
            ToolbarItem(placement: .title) {
                Text(event.title.isEmpty ? "Add event" : "Editing \(event.title)")
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save", systemImage: "checkmark") {
                    onSave(event)
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var events: [Event] = []
    NavigationStack {
        EventForm(onSave: { event in
            events.append(event)
        })
    }
}
