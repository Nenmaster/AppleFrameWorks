//
//  FrameworkGridView.swift
//  Apple-Frameworks
//
//  Created by Omar Mendivil on 8/5/24.
//

import SwiftUI

struct FrameworkGridView: View {
    @StateObject var viewModel = FrameworkGridViewModel()
    
   

    
    var body: some View {
        NavigationView{
            ScrollView {
                LazyVGrid(columns: viewModel.columns) {
                    ForEach(MockData.frameworks) { framework in
                        FrameworkTitleView(framework: framework)
                            .onTapGesture {
                                viewModel.selectedFramework = framework
                            }
        
                    }
                }
            }
            .navigationTitle("FrameWorks")
            .sheet(isPresented: $viewModel.isShowingDetailView ,
                   content: {
                FrameworkDetailView(viewModel: FrameWorkDetailViewModel(framework: viewModel.selectedFramework!, isShowingDetailView: $viewModel.isShowingDetailView))
              
            })
        }
    }
}

#Preview {
    FrameworkGridView()
}




