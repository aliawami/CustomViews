//
//  ProductAddView.swift
//  CustomViews
//
//  Created by HAG on 03/04/1447 AH.
//

import SwiftUI

struct ProductAddView: View {
    @State private var selectedCategory: Categories = .hire
    var body: some View {
        List{
            Section{
                HStack {
                    Text("Store Name")
                        .font(.title)
                }
                .frame(maxWidth: .infinity)
                Label{
                    Text("Location")
                } icon: {
                    Image(systemName: "mappin")
                        .font(.subheadline)
                }
            }header:{
                Text("Store Info")
            }
            
            Section{
                Picker("Category", selection: $selectedCategory) {
                    ForEach(Categories.allCases, id:\.rawValue){ category in
                        Text(category.rawValue.uppercased()).tag(category)
                            .font(.title2)
                    }
                }
//                .pickerStyle(.navigationLink)
//                .labelsHidden()
                
            } header: {
                Text("Product Category")
            }
            
            Section{
                ProductInfoAdding()
                
            } header: {
                Text("Product")
            }
            
        }
    }
}

#Preview {
    ProductAddView()
}


enum Categories: String, CaseIterable{
    case hire, hina, makeup
    case bodyCare = "Body Care"
//    case none = ""
}
