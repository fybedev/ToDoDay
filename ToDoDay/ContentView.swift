//
//  ContentView.swift
//  ToDoDay
//
//  Created by Andrew on 1/26/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: ToDoStore
    @State private var newTitle: String = ""
    @State private var isEditing: Bool = false

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Add new task", text: $newTitle, onCommit: addTask)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    Button(action: addTask) {
                        Image(systemName: "plus")
                            .padding(8)
                    }
                    .disabled(newTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding([.leading, .trailing, .top])

                if store.items.isEmpty {
                    Spacer()
                    VStack(spacing: 8) {
                        Image(systemName: "checklist")
                            .font(.system(size: 48))
                            .foregroundStyle(.tint)
                        Text("No tasks yet")
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                } else {
                    List {
                        ForEach(store.items) { item in
                            HStack {
                                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .onTapGesture { store.toggle(item) }
                                Text(item.title)
                                    .strikethrough(item.isCompleted)
                                    .foregroundColor(item.isCompleted ? .secondary : .primary)
                                Spacer()
                                Text(item.createdAt, style: .time)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 6)
                        }
                        .onDelete(perform: store.delete)
                        .onMove(perform: store.move)
                    }
                    .listStyle(.plain) // macOS-safe
                }
            }
            .navigationTitle("ToDoDay")
            .toolbar {
                Button {
                    withAnimation { isEditing.toggle() }
                } label: {
                    Text(isEditing ? "Done" : "Edit")
                }
            }
        }
    }

    private func addTask() {
        let trimmed = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        store.add(title: trimmed)
        newTitle = ""
    }
}

#Preview {
    ContentView()
        .environmentObject(ToDoStore())
}
