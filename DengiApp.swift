import SwiftUI
import WebKit

@main
struct DengiApp: App {
    var body: some Scene {
        WindowGroup {
            WebView().ignoresSafeArea()
        }
    }
}

struct WebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let w = WKWebView(frame: .zero)
        w.scrollView.contentInsetAdjustmentBehavior = .never
        w.scrollView.bounces = false
        w.isOpaque = false
        w.backgroundColor = .clear
        w.scrollView.backgroundColor = .clear
        if let url = Bundle.main.url(forResource: "index", withExtension: "html"),
           let html = try? String(contentsOf: url, encoding: .utf8) {
            // Постоянный адрес нужен, чтобы localStorage сохранялся между запусками
            w.loadHTMLString(html, baseURL: URL(string: "https://dengi.app/"))
        }
        return w
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
