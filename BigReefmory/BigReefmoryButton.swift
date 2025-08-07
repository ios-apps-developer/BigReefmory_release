import UIKit

final class BigReefmoryButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        bigReefmorySetupButton()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        bigReefmorySetupButton()
    }
    
    private func bigReefmorySetupButton() {
        layer.cornerRadius = 16
        backgroundColor = UIColor(red: 0.29, green: 0.58, blue: 0.99, alpha: 1.0)
        titleLabel?.font = UIFont(name: "BraahOne-Regular", size: 18)
        setTitleColor(.white, for: .normal)
        
        addTarget(self, action: #selector(bigReefmoryButtonTouchDown), for: .touchDown)
        addTarget(self, action: #selector(bigReefmoryButtonTouchUp), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }
    
    @objc private func bigReefmoryButtonTouchDown() {
        BigReefmorySoundManager.bigReefmoryShared.bigReefmoryPlayButtonSound()
        BigReefmorySoundManager.bigReefmoryShared.bigReefmoryPlayHaptic()
        
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }
    }
    
    @objc private func bigReefmoryButtonTouchUp() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform.identity
        }
    }
}