//
//  MainEventView.swift
//  Event Countdown
//
//  Created by Brian Surface on 11/15/26.
//

import SwiftUI

struct EventsView: View {
    @State private var events: [Event] = []

    var body: some View {
        NavigationStack {
            List {
                ForEach(events.sorted()) { event in
                    NavigationLink(value: event) {
                        EventRow(event: event)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .contentShape(Rectangle())
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            deleteEvent(event)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
            .navigationDestination(for: Event.self) { event in
                EventForm(eventToEdit: event, onSave: saveEvent)
            }
            .toolbar {
                NavigationLink {
                    EventForm(onSave: saveEvent)
                } label: {
                    Label("Add", systemImage: "plus")
                }
            }
        }
    }

    private func saveEvent(_ event: Event) {
        if let index = events.firstIndex(where: { $0.id == event.id }) {
            events[index] = event
        } else {
            events.append(event)
        }
    }

    private func deleteEvent(_ event: Event) {
        events.removeAll { $0.id == event.id }
    }
}

#Preview {
    EventsView()
}
