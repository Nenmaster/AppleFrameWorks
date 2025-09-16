//
//  FrameworkGridViewModel.swift
//  Apple-Frameworks
//
//  Created by Omar Mendivil on 8/8/24.
//

import SwiftUI

final class FrameworkGridViewModel: ObservableObject {
    var selectedFramework: Framework? {
        didSet {
            isShowingDetailView = true
            print(isShowingDetailView)
        }
    }
    @Published var isShowingDetailView = false
    
    
    let columns: [GridItem] = [GridItem(.flexible()),
                               GridItem(.flexible()),
                               GridItem(.flexible())]
 
}

 
