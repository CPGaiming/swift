import SwiftUI

// Main app structure
@main
struct CounterApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// Main view
struct ContentView: View {
    // State variable to track the counter
    @State private var count = 0
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Counter App")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            // Display the count
            Text("\(count)")
                .font(.system(size: 80, weight: .bold))
                .foregroundColor(.blue)
            
            // Buttons
            HStack(spacing: 20) {
                // Decrement button
                Button(action: {
                    count -= 1
                }) {
                    Text("-")
                        .font(.title)
                        .frame(width: 80, height: 80)
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(40)
                }
                
                // Increment button
                Button(action: {
                    count += 1
                }) {
                    Text("+")
                        .font(.title)
                        .frame(width: 80, height: 80)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(40)
                }
            }
            
            // Reset button
            Button(action: {
                count = 0
            }) {
                Text("Reset")
                    .font(.headline)
                    .padding()
                    .frame(width: 180)
                    .background(Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
    }
}

// Preview for Xcode canvas
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}