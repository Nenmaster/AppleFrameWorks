//
//  AfButton.swift
//  Apple-Frameworks
//
//  Created by Omar Mendivil on 8/8/24.
//

import SwiftUI


struct AfButton: View {
    var title: String
    
    var body: some View {
        Text(title)
            .font(.title2)
            .fontWeight(.semibold)
            .frame(width: 280, height: 50)
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(10)
    }
}

#Preview {
    AfButton(title: "Learn More")
}
