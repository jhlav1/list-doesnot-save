//
//  TaskViewModel.swift
//  lista
//
//  Created by jaime lavalle on 4/20/26.
//

import SwiftUI
import Observation

struct Task: Identifiable {
    let id = UUID()
    var title: String
    var isDone: Bool = false
}

@Observable
class TaskViewModel {
    var tasks: [Task] = [
        Task(title: "Handla mat"),
        Task(title: "Plugga Swift"),
        Task(title: "Träna"),
    ]
}

struct TaskListView: View {
    @Bindable var viewModel: TaskViewModel

    var body: some View {
        List {
            ForEach($viewModel.tasks) { $task in
                HStack {
                    Text(task.title)
                    Spacer()
                    Toggle("", isOn: $task.isDone)
                }
            }
        }
    }
}
