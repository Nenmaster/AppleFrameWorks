//
//  FrameWorkDetailViewModel.swift
//  Apple-Frameworks
//
//  Created by Omar Mendivil on 8/25/24.
//

import SwiftUI

final class FrameWorkDetailViewModel: ObservableObject {
    var framework: Framework
    var isShowingDetailView: Binding<Bool>
    @Published  var isShowingSafariView = false
    
    init(framework: Framework, isShowingDetailView: Binding<Bool>) {
        self.framework = framework
        self.isShowingDetailView = isShowingDetailView
    }
}
