import UIKit
import SnapKit
import StoreKit

final class BigReefmoryMainMenuVc: UIViewController {
    
    // MARK: - UI Elements
    private let bigReefmoryBackgroundImageView = UIImageView()
    private let bigReefmoryPersonImageView = UIImageView()
    private let bigReefmoryTransitionBackgroundImageView = UIImageView()
    
    private let bigReefmoryTopAnchor = UIView()
    private let bigReefmoryBottomAnchor = UIView()
    
    private let bigReefmoryGameTitleLabel = UILabel()
    private let bigReefmoryBestScoreLabel = UILabel()
    
    private let bigReefmoryPlayButton = BigReefmoryButton()
    private let bigReefmorySettingsButton = BigReefmoryButton()
    private let bigReefmoryInfoButton = BigReefmoryButton()
    private let bigReefmoryRewardsButton = BigReefmoryButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
        bigReefmorySetupActions()
        bigReefmoryStartTransitionAnimation()
        
        navigationController?.isNavigationBarHidden = true
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        bigReefmoryUpdateBestScore()
    }
    
    private func bigReefmorySetupUI() {
        view.backgroundColor = UIColor(red: 0.03, green: 0.16, blue: 0.25, alpha: 1.0)
        
        bigReefmoryBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryBackgroundImageView.clipsToBounds = true
        
        bigReefmoryPersonImageView.image = UIImage(named: "bigReefPerson")
        bigReefmoryPersonImageView.contentMode = .scaleAspectFit
        bigReefmoryPersonImageView.alpha = 0.8
        
        bigReefmoryTransitionBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryTransitionBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryTransitionBackgroundImageView.clipsToBounds = true
        
        bigReefmoryGameTitleLabel.text = "BIG\nREEFMORY"
        bigReefmoryGameTitleLabel.font = UIFont(name: "BraahOne-Regular", size: 36)
        bigReefmoryGameTitleLabel.textColor = .white
        bigReefmoryGameTitleLabel.textAlignment = .center
        bigReefmoryGameTitleLabel.numberOfLines = 0
        bigReefmoryGameTitleLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryGameTitleLabel.layer.shadowRadius = 2
        bigReefmoryGameTitleLabel.layer.shadowOpacity = 0.8
        bigReefmoryGameTitleLabel.layer.shadowOffset = CGSize(width: 2, height: 2)
        
        bigReefmoryBestScoreLabel.text = "Best Score: 0"
        bigReefmoryBestScoreLabel.font = UIFont(name: "BraahOne-Regular", size: 18)
        bigReefmoryBestScoreLabel.textColor = .white
        bigReefmoryBestScoreLabel.textAlignment = .center
        
        bigReefmoryPlayButton.setTitle("PLAY", for: .normal)
        bigReefmorySettingsButton.setTitle("SETTINGS", for: .normal)
        bigReefmoryInfoButton.setTitle("INFO", for: .normal)
        bigReefmoryRewardsButton.setTitle("REWARDS", for: .normal)
        
        view.addSubview(bigReefmoryBackgroundImageView)
        view.addSubview(bigReefmoryPersonImageView)
        view.addSubview(bigReefmoryTopAnchor)
        view.addSubview(bigReefmoryBottomAnchor)
        view.addSubview(bigReefmoryGameTitleLabel)
        view.addSubview(bigReefmoryBestScoreLabel)
        view.addSubview(bigReefmoryPlayButton)
        view.addSubview(bigReefmorySettingsButton)
        view.addSubview(bigReefmoryInfoButton)
        view.addSubview(bigReefmoryRewardsButton)
        view.addSubview(bigReefmoryTransitionBackgroundImageView)
    }
    
    private func bigReefmorySetupConstraints() {
        bigReefmoryBackgroundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        bigReefmoryPersonImageView.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(20)
            make.centerY.equalToSuperview()
            make.width.equalTo(BigReefmoryPhoneScreen.width * 0.6)
            make.height.equalTo(BigReefmoryPhoneScreen.height * 0.7)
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
        
        bigReefmoryRewardsButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBottomAnchor.snp.top).offset(-20)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().offset(-40)
            make.height.equalTo(50)
        }
        
        bigReefmoryInfoButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryRewardsButton.snp.top).offset(-20)
            make.leading.trailing.equalTo(bigReefmoryRewardsButton)
            make.height.equalTo(50)
        }
        
        bigReefmorySettingsButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryInfoButton.snp.top).offset(-20)
            make.leading.trailing.equalTo(bigReefmoryRewardsButton)
            make.height.equalTo(50)
        }
        
        bigReefmoryPlayButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmorySettingsButton.snp.top).offset(-40)
            make.leading.trailing.equalTo(bigReefmoryRewardsButton)
            make.height.equalTo(60)
        }
        
        bigReefmoryBestScoreLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryPlayButton.snp.top).offset(-30)
            make.leading.trailing.equalTo(bigReefmoryRewardsButton)
        }
        
        bigReefmoryGameTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTopAnchor.snp.bottom).offset(20)
            make.leading.trailing.equalTo(bigReefmoryRewardsButton)
        }
        
        bigReefmoryTransitionBackgroundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    private func bigReefmorySetupActions() {
        bigReefmoryPlayButton.addTarget(self, action: #selector(bigReefmoryPlayButtonTapped), for: .touchUpInside)
        bigReefmorySettingsButton.addTarget(self, action: #selector(bigReefmorySettingsButtonTapped), for: .touchUpInside)
        bigReefmoryInfoButton.addTarget(self, action: #selector(bigReefmoryInfoButtonTapped), for: .touchUpInside)
        bigReefmoryRewardsButton.addTarget(self, action: #selector(bigReefmoryRewardsButtonTapped), for: .touchUpInside)
    }
    
    private func bigReefmoryStartTransitionAnimation() {
        UIView.animate(withDuration: 0.8, delay: 0.2) {
            self.bigReefmoryTransitionBackgroundImageView.alpha = 0
        } completion: { _ in
            if BigReefmoryGameData.bigReefmoryShared.bigReefmoryIsFirstLaunch {
                self.bigReefmoryInfoButtonTapped()
                BigReefmoryGameData.bigReefmoryShared.bigReefmoryIsFirstLaunch = false
            }
        }
    }
    
    private func bigReefmoryUpdateBestScore() {
        let bigReefmoryBestScore = BigReefmoryGameData.bigReefmoryShared.bigReefmoryBestScore
        bigReefmoryBestScoreLabel.text = "Best Score: \(bigReefmoryBestScore)"
    }
    
    @objc private func bigReefmoryPlayButtonTapped() {
        let bigReefmoryGameVc = BigReefmoryGameFieldVc()
        navigationController?.pushViewController(bigReefmoryGameVc, animated: true)
    }
    
    @objc private func bigReefmorySettingsButtonTapped() {
        let bigReefmorySettingsVc = BigReefmorySettingsVc()
        navigationController?.pushViewController(bigReefmorySettingsVc, animated: true)
    }
    
    @objc private func bigReefmoryInfoButtonTapped() {
        let bigReefmoryOnboardVc = BigReefmoryOnboardVc()
        present(bigReefmoryOnboardVc, animated: true)
    }
    
    @objc private func bigReefmoryRewardsButtonTapped() {
        let bigReefmoryAchievementsVc = BigReefmoryAchievementsVc()
        navigationController?.pushViewController(bigReefmoryAchievementsVc, animated: true)
    }
}