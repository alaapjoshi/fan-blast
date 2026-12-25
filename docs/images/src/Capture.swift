import SwiftUI
@main struct Capture {
 @MainActor static func main() throws {
 let renderer = ImageRenderer(content: ContentView().background(Color(nsColor:.windowBackgroundColor)).environment(\.colorScheme,.dark))
 renderer.scale = 2
 let png = NSBitmapImageRep(cgImage:renderer.cgImage!).representation(using:.png,properties:[:])!
 try png.write(to:URL(fileURLWithPath:"docs/images/src/idle.png"))
 }
}
