import Foundation
import Combine
import SwiftUI

final class ToDoStore: ObservableObject {
    @Published private(set) var items: [ToDoItem] = [] {
        didSet { save() }
    }

    private let filename = "todos.json"
    private var fileURL: URL {
        let fm = FileManager.default
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent(filename)
    }

    init() {
        load()
    }

    func add(title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let item = ToDoItem(title: trimmed)
        items.insert(item, at: 0)
    }

    func toggle(_ item: ToDoItem) {
        guard let idx = items.firstIndex(of: item) else { return }
        items[idx].isCompleted.toggle()
    }

    func move(fromOffsets: IndexSet, toOffset: Int) {
        items.move(fromOffsets: fromOffsets, toOffset: toOffset)
    }

    func delete(atOffsets: IndexSet) {
        items.remove(atOffsets: atOffsets)
    }

    // New helper to remove completed items
    func removeCompleted() {
        items.removeAll { $0.isCompleted }
    }

    // MARK: Persistence
    private func load() {
        do {
            let data = try Data(contentsOf: fileURL)
            let decoded = try JSONDecoder().decode([ToDoItem].self, from: data)
            items = decoded
        } catch {
            // If file not found or decode fails, start with empty list
            items = []
        }
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(items)
            try data.write(to: fileURL, options: [.atomic])
        } catch {
            print("Failed to save todos: \(error)")
        }
    }
}
