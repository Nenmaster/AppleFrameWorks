//
//  FrameworkDetailView.swift
//  Apple-Frameworks
//
//  Created by Omar Mendivil on 8/8/24.
//

import SwiftUI

struct FrameworkDetailView: View {
    @ObservedObject var viewModel: FrameWorkDetailViewModel
   
    
    var body: some View {
        VStack {
            XDismissButton(isShowingDetailView: $viewModel.isShowingDetailView.wrappedValue)
            
            
            Spacer()
            FrameworkTitleView(framework: viewModel.framework)
            Text(viewModel.framework.description)
                .font(.body)
                .padding()
            
            Spacer()
            
            Link(destination:  URL(string: viewModel.framework.urlString) ?? URL(string: "www.apple.com")!) {
                AfButton(title: "Learn More")
            }
            
            
//            Button(action: {
//                viewModel.isShowingSafariView = true
//                
//            }, label: {
//                AfButton(title: "Learn More")
//            })
//            .sheet(isPresented: $viewModel.isShowingSafariView, content: {
//                SafariView(url: URL(string: viewModel.framework.urlString) ?? URL(string: "www.apple.com")!)
//            })
            
        
        }
    }
}

#Preview {
    FrameworkDetailView(viewModel: FrameWorkDetailViewModel(framework: MockData.sampleFramework, isShowingDetailView: .constant(false)))
}


