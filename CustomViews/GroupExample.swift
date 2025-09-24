//
//  GroupExample.swift
//  CustomViews
//
//  Created by HAG on 02/04/1447 AH.
//

import SwiftUI

struct Item: Identifiable {
    let id = UUID()
    let name: String
    let category: String
}

struct GroupExample: View {
    let items = [
        Item(name: "Apple", category: "Fruit"),
        Item(name: "Banana", category: "Fruit"),
        Item(name: "Carrot", category: "Vegetable"),
        Item(name: "Broccoli", category: "Vegetable")
    ]

    var groupedItems: [String: [Item]] {
        Dictionary(grouping: items, by: { $0.category })
    }

    var body: some View {
        List {
            ForEach(groupedItems.keys.sorted(), id: \.self) { category in
                Section {
                    ForEach(groupedItems[category]!) { item in
                        Text(item.name)
                    }
                } header: {
                    Text(category)
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    GroupExample()
}
