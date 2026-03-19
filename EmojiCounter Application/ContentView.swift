//
//  ContentView.swift
//  EmojiCounter Application
//
//  Created by Heather Nichols on 3/18/26.
//
import SwiftUI
struct EmojiRow: View {
    
    var emoji: String
    var label: String
    @Binding var count: Int
    
    var body: some View {
        
        HStack {
            Text(emoji)
                .font(.largeTitle)
            
            VStack(alignment: .leading) {
                Text(label)
                    .font(.system(size: 25, weight: .bold))
                    .font(.headline)
                Text("Count: \(count)")
                    .font(.system(size: 20, weight: .bold))
                    .font(.subheadline)
                    .foregroundColor(.pink)
            }
            
            Spacer()
            
            Button("-") {
                count -= 1
            }
            .buttonStyle(.bordered)
            .frame(width: 36, height: 36)
            .background(Color.pink)
            .foregroundColor(.white)
            .cornerRadius(8)
            
            Button("+") {
                count += 1
            }
            .buttonStyle(.bordered)
            .frame(width: 36, height: 36)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
        .padding(.vertical, 4)
        .listRowBackground(Color("AppBackground"))
    }
}

// Main view
struct ContentView: View {
    
    var emojis = ["🥺", "😡", "😞", "🤪", "😎", "😱", "😭"]
    var labels = ["Pleading", "Angry", "Sad", "Silly", "Cool", "Scared", "Crying"]
    @State var counts = [0, 0, 0, 0, 0, 0, 0]
    
    var body: some View {
        NavigationView {
            
            ZStack {
               Color("AppBackground")
                   .ignoresSafeArea()
                List {
                   
                    ForEach(Array(emojis.indices), id: \.self) { index in
                        EmojiRow(
                            emoji: emojis[index],
                            label: labels[index],
                            count: $counts[index]
                        )
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color("AppBackground"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Emoji Counter")
                        .font(.system(size: 45, weight: .bold))
                        .foregroundColor (Color("Title"))
                        .padding(.top, 50)
                    
                    
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .preferredColorScheme(.light)
}
#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}
