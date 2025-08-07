import UIKit

extension UIDevice {
    var bigReefmoryIsNotchlessDevice: Bool {
        let screenHeight = UIScreen.main.bounds.height
        let notchlessHeights: [CGFloat] = [667.0, 736.0]
        return notchlessHeights.contains(screenHeight)
    }
}

final class BigReefmoryPhoneScreen {
    static let width: CGFloat = UIScreen.main.bounds.width
    static let height: CGFloat = UIScreen.main.bounds.height
    static let safeAreaTop: CGFloat = {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first(where: { $0.isKeyWindow }) else {
            return 0
        }
        return window.safeAreaInsets.top
    }()
    
    static let safeAreaBottom: CGFloat = {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first(where: { $0.isKeyWindow }) else {
            return 0
        }
        return window.safeAreaInsets.bottom
    }()
}
