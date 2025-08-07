import UIKit
import SnapKit

final class BigReefmoryLaunchVc: UIViewController {
    
    // MARK: - UI Elements
    private let bigReefmoryBackgroundImageView = UIImageView()
    private let bigReefmoryLaunchEmblem = UIImageView()
    private let bigReefmoryLoadingLabel = UILabel()
    
    private var bigReefmoryDotsTimer: Timer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
        bigReefmoryStartLoadingAnimation()
        
        BigReefmorySoundManager.bigReefmoryShared.bigReefmorySetupDefaultSettings()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            self.bigReefmoryPrepareLaunchTransition { [weak self] in
                self?.bigReefmoryNavigateToMenu()
            }
        }
    }
    
    private func bigReefmorySetupUI() {
        view.backgroundColor = UIColor(red: 0.03, green: 0.16, blue: 0.25, alpha: 1.0)
        
        bigReefmoryBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryBackgroundImageView.clipsToBounds = true
        
        bigReefmoryLaunchEmblem.image = UIImage(named: "bigReefModelFive")
        bigReefmoryLaunchEmblem.contentMode = .scaleAspectFit
        
        bigReefmoryLoadingLabel.text = "Loading..."
        bigReefmoryLoadingLabel.font = UIFont(name: "BraahOne-Regular", size: 24)
        bigReefmoryLoadingLabel.textColor = .white
        bigReefmoryLoadingLabel.textAlignment = .center
        
        view.addSubview(bigReefmoryBackgroundImageView)
        view.addSubview(bigReefmoryLaunchEmblem)
        view.addSubview(bigReefmoryLoadingLabel)
    }
    
    private func bigReefmorySetupConstraints() {
        bigReefmoryBackgroundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        bigReefmoryLaunchEmblem.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.height.equalTo(120)
        }
        
        bigReefmoryLoadingLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(bigReefmoryLaunchEmblem.snp.bottom).offset(40)
        }
    }
    
    private func bigReefmoryStartLoadingAnimation() {
        UIView.animate(withDuration: 1.0, delay: 0, options: [.repeat, .autoreverse], animations: {
            self.bigReefmoryLaunchEmblem.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        })
        
        bigReefmoryStartDotsAnimation()
    }
    
    private func bigReefmoryStartDotsAnimation() {
        var bigReefmoryDotCount = 1
        bigReefmoryDotsTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] timer in
            guard let self = self else {
                timer.invalidate()
                return
            }
            
            let bigReefmoryDots = String(repeating: ".", count: bigReefmoryDotCount)
            self.bigReefmoryLoadingLabel.text = "Loading\(bigReefmoryDots)"
            
            bigReefmoryDotCount += 1
            if bigReefmoryDotCount > 3 {
                bigReefmoryDotCount = 1
            }
        }
    }
    
    private func bigReefmoryPrepareLaunchTransition(_ completion: @escaping () -> ()) {
        bigReefmoryLaunchEmblem.layer.removeAllAnimations()
        bigReefmoryLoadingLabel.layer.removeAllAnimations()
        bigReefmoryDotsTimer?.invalidate()
        bigReefmoryDotsTimer = nil
        
        UIView.animate(withDuration: 0.5) { [weak self] in
            guard let self else { return }
            self.bigReefmoryLaunchEmblem.snp.updateConstraints { make in
                make.width.height.equalTo(BigReefmoryPhoneScreen.height * 2)
            }
            self.bigReefmoryLaunchEmblem.alpha = 0
            self.bigReefmoryLoadingLabel.alpha = 0
            self.view.layoutIfNeeded()
        } completion: { isFinish in
            guard isFinish else { return }
            completion()
        }
    }
    
    private func bigReefmoryNavigateToMenu() {
        let bigReefmoryMenuVc = BigReefmoryMainMenuVc()
        let bigReefmoryNavigationController = UINavigationController(rootViewController: bigReefmoryMenuVc)
        (UIApplication.shared.delegate as? AppDelegate)?.window?.rootViewController = bigReefmoryNavigationController
    }
}