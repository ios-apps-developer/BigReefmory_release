import UIKit
import SnapKit
import StoreKit

final class BigReefmorySettingsVc: UIViewController {
    
    // MARK: - UI Elements
    private let bigReefmoryBackgroundImageView = UIImageView()
    
    private let bigReefmoryTopAnchor = UIView()
    private let bigReefmoryBottomAnchor = UIView()
    
    private let bigReefmoryTitleLabel = UILabel()
    private let bigReefmorySoundContainer = UIView()
    private let bigReefmorySoundLabel = UILabel()
    private let bigReefmorySoundSwitch = UISwitch()
    
    private let bigReefmoryHapticsContainer = UIView()
    private let bigReefmoryHapticsLabel = UILabel()
    private let bigReefmoryHapticsSwitch = UISwitch()
    
    private let bigReefmoryRateUsButton = BigReefmoryButton()
    private let bigReefmoryBackButton = BigReefmoryButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
        bigReefmorySetupActions()
        bigReefmoryLoadSettings()
    }
    
    private func bigReefmorySetupUI() {
        view.backgroundColor = UIColor(red: 0.03, green: 0.16, blue: 0.25, alpha: 1.0)
        
        bigReefmoryBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryBackgroundImageView.clipsToBounds = true
        
        bigReefmoryTitleLabel.text = "SETTINGS"
        bigReefmoryTitleLabel.font = UIFont(name: "BraahOne-Regular", size: 28)
        bigReefmoryTitleLabel.textColor = .white
        bigReefmoryTitleLabel.textAlignment = .center
        bigReefmoryTitleLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryTitleLabel.layer.shadowRadius = 1
        bigReefmoryTitleLabel.layer.shadowOpacity = 1
        bigReefmoryTitleLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmorySoundContainer.backgroundColor = UIColor.white.withAlphaComponent(0.5)
        bigReefmorySoundContainer.layer.cornerRadius = 12
        
        bigReefmorySoundLabel.text = "Sound"
        bigReefmorySoundLabel.font = UIFont(name: "BraahOne-Regular", size: 20)
        bigReefmorySoundLabel.textColor = .white
        bigReefmorySoundLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmorySoundLabel.layer.shadowRadius = 1
        bigReefmorySoundLabel.layer.shadowOpacity = 1
        bigReefmorySoundLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmorySoundSwitch.onTintColor = UIColor(red: 0.29, green: 0.58, blue: 0.99, alpha: 1.0)
        
        bigReefmoryHapticsContainer.backgroundColor = UIColor.white.withAlphaComponent(0.5)
        bigReefmoryHapticsContainer.layer.cornerRadius = 12
        
        bigReefmoryHapticsLabel.text = "Haptics"
        bigReefmoryHapticsLabel.font = UIFont(name: "BraahOne-Regular", size: 20)
        bigReefmoryHapticsLabel.textColor = .white
        bigReefmoryHapticsLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryHapticsLabel.layer.shadowRadius = 1
        bigReefmoryHapticsLabel.layer.shadowOpacity = 1
        bigReefmoryHapticsLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryHapticsSwitch.onTintColor = UIColor(red: 0.29, green: 0.58, blue: 0.99, alpha: 1.0)
        
        bigReefmoryRateUsButton.setTitle("RATE US", for: .normal)
        bigReefmoryBackButton.setTitle("BACK", for: .normal)
        
        view.addSubview(bigReefmoryBackgroundImageView)
        view.addSubview(bigReefmoryTopAnchor)
        view.addSubview(bigReefmoryBottomAnchor)
        view.addSubview(bigReefmoryTitleLabel)
        view.addSubview(bigReefmorySoundContainer)
        view.addSubview(bigReefmoryHapticsContainer)
        view.addSubview(bigReefmoryRateUsButton)
        view.addSubview(bigReefmoryBackButton)
        
        bigReefmorySoundContainer.addSubview(bigReefmorySoundLabel)
        bigReefmorySoundContainer.addSubview(bigReefmorySoundSwitch)
        
        bigReefmoryHapticsContainer.addSubview(bigReefmoryHapticsLabel)
        bigReefmoryHapticsContainer.addSubview(bigReefmoryHapticsSwitch)
    }
    
    private func bigReefmorySetupConstraints() {
        bigReefmoryBackgroundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        bigReefmoryTopAnchor.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(1)
        }
        
        bigReefmoryBottomAnchor.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-40)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(1)
        }
        
        bigReefmoryBackButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBottomAnchor.snp.top).offset(-20)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().offset(-40)
            make.height.equalTo(50)
        }
        
        bigReefmoryRateUsButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBackButton.snp.top).offset(-20)
            make.leading.trailing.equalTo(bigReefmoryBackButton)
            make.height.equalTo(50)
        }
        
        bigReefmoryHapticsContainer.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryRateUsButton.snp.top).offset(-40)
            make.leading.trailing.equalTo(bigReefmoryBackButton)
            make.height.equalTo(60)
        }
        
        bigReefmorySoundContainer.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryHapticsContainer.snp.top).offset(-20)
            make.leading.trailing.equalTo(bigReefmoryBackButton)
            make.height.equalTo(60)
        }
        
        bigReefmoryTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTopAnchor.snp.bottom).offset(20)
            make.leading.trailing.equalTo(bigReefmoryBackButton)
        }
        
        bigReefmorySoundLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.centerY.equalToSuperview()
        }
        
        bigReefmorySoundSwitch.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-20)
            make.centerY.equalToSuperview()
        }
        
        bigReefmoryHapticsLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.centerY.equalToSuperview()
        }
        
        bigReefmoryHapticsSwitch.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-20)
            make.centerY.equalToSuperview()
        }
    }
    
    private func bigReefmorySetupActions() {
        bigReefmorySoundSwitch.addTarget(self, action: #selector(bigReefmorySoundSwitchChanged), for: .valueChanged)
        bigReefmoryHapticsSwitch.addTarget(self, action: #selector(bigReefmoryHapticsSwitchChanged), for: .valueChanged)
        bigReefmoryRateUsButton.addTarget(self, action: #selector(bigReefmoryRateUsButtonTapped), for: .touchUpInside)
        bigReefmoryBackButton.addTarget(self, action: #selector(bigReefmoryBackButtonTapped), for: .touchUpInside)
    }
    
    private func bigReefmoryLoadSettings() {
        bigReefmorySoundSwitch.isOn = BigReefmorySoundManager.bigReefmoryShared.bigReefmorySoundEnabled
        bigReefmoryHapticsSwitch.isOn = BigReefmorySoundManager.bigReefmoryShared.bigReefmoryHapticsEnabled
    }
    
    @objc private func bigReefmorySoundSwitchChanged() {
        BigReefmorySoundManager.bigReefmoryShared.bigReefmorySoundEnabled = bigReefmorySoundSwitch.isOn
        if bigReefmorySoundSwitch.isOn {
            BigReefmorySoundManager.bigReefmoryShared.bigReefmoryPlayButtonSound()
        }
    }
    
    @objc private func bigReefmoryHapticsSwitchChanged() {
        BigReefmorySoundManager.bigReefmoryShared.bigReefmoryHapticsEnabled = bigReefmoryHapticsSwitch.isOn
        if bigReefmoryHapticsSwitch.isOn {
            BigReefmorySoundManager.bigReefmoryShared.bigReefmoryPlayHaptic()
        }
    }
    
    @objc private func bigReefmoryRateUsButtonTapped() {
        guard let bigReefmoryScene = view.window?.windowScene else { return }
        SKStoreReviewController.requestReview(in: bigReefmoryScene)
    }
    
    @objc private func bigReefmoryBackButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
}