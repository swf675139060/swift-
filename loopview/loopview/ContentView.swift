//
//  ContentView.swift
//  loopview
//
//  Created by shenwenfeng on 2025/8/12.
//

import SwiftUI

struct ContentView: View {
    let width = UIScreen.main.bounds.width - 40
    let scors:[String] = ["301", "501", "701"]
    
    @State var offsetx :CGFloat = .zero
    @State var currenIndex = 0
    
    func getImages() -> [String] {
        let preImage = currenIndex == 0 ? scors.last! : scors[currenIndex - 1]
        let nextImage = currenIndex == scors.count - 1 ? scors.first! : scors[currenIndex + 1]
        
        return [preImage, scors[currenIndex], nextImage]
    }
    
    var body: some View {
        HStack{
            ForEach(getImages(), id: \.self) { scor in
                Text(scor)
                    .scaledToFill()
                    .frame(width: width, height: 200)
                    .background(.red)
                    .clipped()
                
            }
        }
        .offset(x:offsetx)
        .gesture(
            DragGesture()
                .onChanged({ value in
                    offsetx = value.translation.width
                })
                .onEnded({ value in
                    var newIndex = 0
                    if value.translation.width > 50 {
                        if currenIndex == 0 {
                            newIndex = scors.count - 1
                        } else {
                            newIndex = currenIndex + 1
                        }
                    }
                    
                    if value.translation.width < 50 {
                        if currenIndex == scors.count - 1 {
                            newIndex = 0
                        } else {
                            newIndex = currenIndex + 1
                        }
                    }
                    
                    withAnimation(.linear(duration: 0.5)) {
                        
                        currenIndex = newIndex
                        offsetx = .zero
                    }
                    
                })
        )
        
    }
}

#Preview {
    ContentView()
}
