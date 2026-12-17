import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        // Files handed over via the share sheet on a cold launch
        // (e.g. LINE -> トーク履歴を送信 -> 共有 -> 恋ログで開く).
        for context in connectionOptions.urlContexts {
            IncomingFileBox.shared.enqueue(context.url)
        }
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = MainTabBarController()
        window.makeKeyAndVisible()
        self.window = window
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        for context in URLContexts {
            IncomingFileBox.shared.enqueue(context.url)
        }
    }
}
