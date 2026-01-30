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

    var body: some View {
        NavigationSplitView {
            // Sidebar: add field + list (unchanged behavior)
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
                    .listStyle(.plain)
                }
            }
            .navigationTitle("ToDoDay")
            .toolbar {
                // keep a simple Edit toggle or other toolbar-related actions
            }
        } detail: {
            // Detail column: greeting aligned top-left
            GreetingView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .background(Color(NSColor.windowBackgroundColor))
        }
    }

    private func addTask() {
        let trimmed = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        store.add(title: trimmed)
        newTitle = ""
    }
}

fileprivate struct GreetingView: View {
    private var greeting: String { Self.greetingForDate(Date()) }

    var body: some View {
        Text(greeting)
            .font(.system(size: 48, weight: .bold))
            .padding(20)
            .multilineTextAlignment(.leading)
    }

    static func greetingForDate(_ date: Date) -> String {
        let hour = Calendar.current.component(.hour, from: date)
        switch hour {
        case 5..<12: return "Good Morning!"
        case 12..<17: return "Good Afternoon!"
        case 17..<21: return "Good Evening!"
        default: return "Good Night!"
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(ToDoStore())
}
