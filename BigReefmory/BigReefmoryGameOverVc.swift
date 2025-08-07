import UIKit
import SnapKit

final class BigReefmoryGameOverVc: UIViewController {
    
    // MARK: - UI Elements
    private let bigReefmoryBackgroundImageView = UIImageView()
    
    private let bigReefmoryTopAnchor = UIView()
    private let bigReefmoryBottomAnchor = UIView()
    
    private let bigReefmoryGameOverLabel = UILabel()
    private let bigReefmoryCurrentScoreLabel = UILabel()
    private let bigReefmoryBestScoreLabel = UILabel()
    private let bigReefmoryNewRecordLabel = UILabel()
    
    private let bigReefmoryRestartButton = BigReefmoryButton()
    private let bigReefmoryMainMenuButton = BigReefmoryButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
        bigReefmorySetupActions()
        bigReefmoryUpdateScores()
    }
    
    private func bigReefmorySetupUI() {
        view.backgroundColor = UIColor(red: 0.03, green: 0.16, blue: 0.25, alpha: 1.0)
        
        bigReefmoryBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryBackgroundImageView.clipsToBounds = true
        
        bigReefmoryGameOverLabel.text = "GAME OVER"
        bigReefmoryGameOverLabel.font = UIFont(name: "BraahOne-Regular", size: 36)
        bigReefmoryGameOverLabel.textColor = .red
        bigReefmoryGameOverLabel.textAlignment = .center
        bigReefmoryGameOverLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryGameOverLabel.layer.shadowRadius = 1
        bigReefmoryGameOverLabel.layer.shadowOpacity = 1
        bigReefmoryGameOverLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryCurrentScoreLabel.text = "Your Score: 0"
        bigReefmoryCurrentScoreLabel.font = UIFont(name: "BraahOne-Regular", size: 24)
        bigReefmoryCurrentScoreLabel.textColor = .white
        bigReefmoryCurrentScoreLabel.textAlignment = .center
        
        bigReefmoryBestScoreLabel.text = "Best Score: 0"
        bigReefmoryBestScoreLabel.font = UIFont(name: "BraahOne-Regular", size: 20)
        bigReefmoryBestScoreLabel.textColor = .white.withAlphaComponent(0.8)
        bigReefmoryBestScoreLabel.textAlignment = .center
        
        bigReefmoryNewRecordLabel.text = "NEW RECORD!"
        bigReefmoryNewRecordLabel.font = UIFont(name: "BraahOne-Regular", size: 22)
        bigReefmoryNewRecordLabel.textColor = .yellow
        bigReefmoryNewRecordLabel.textAlignment = .center
        bigReefmoryNewRecordLabel.alpha = 0
        
        bigReefmoryRestartButton.setTitle("RESTART", for: .normal)
        bigReefmoryMainMenuButton.setTitle("MAIN MENU", for: .normal)
        
        view.addSubview(bigReefmoryBackgroundImageView)
        view.addSubview(bigReefmoryTopAnchor)
        view.addSubview(bigReefmoryBottomAnchor)
        view.addSubview(bigReefmoryGameOverLabel)
        view.addSubview(bigReefmoryCurrentScoreLabel)
        view.addSubview(bigReefmoryBestScoreLabel)
        view.addSubview(bigReefmoryNewRecordLabel)
        view.addSubview(bigReefmoryRestartButton)
        view.addSubview(bigReefmoryMainMenuButton)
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
        
        bigReefmoryMainMenuButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBottomAnchor.snp.top).offset(-20)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().offset(-40)
            make.height.equalTo(50)
        }
        
        bigReefmoryRestartButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryMainMenuButton.snp.top).offset(-20)
            make.leading.trailing.equalTo(bigReefmoryMainMenuButton)
            make.height.equalTo(60)
        }
        
        bigReefmoryBestScoreLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryRestartButton.snp.top).offset(-40)
            make.leading.trailing.equalTo(bigReefmoryMainMenuButton)
        }
        
        bigReefmoryNewRecordLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBestScoreLabel.snp.top).offset(-10)
            make.leading.trailing.equalTo(bigReefmoryMainMenuButton)
        }
        
        bigReefmoryCurrentScoreLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryNewRecordLabel.snp.top).offset(-20)
            make.leading.trailing.equalTo(bigReefmoryMainMenuButton)
        }
        
        bigReefmoryGameOverLabel.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTopAnchor.snp.bottom).offset(40)
            make.leading.trailing.equalTo(bigReefmoryMainMenuButton)
        }
    }
    
    private func bigReefmorySetupActions() {
        bigReefmoryRestartButton.addTarget(self, action: #selector(bigReefmoryRestartButtonTapped), for: .touchUpInside)
        bigReefmoryMainMenuButton.addTarget(self, action: #selector(bigReefmoryMainMenuButtonTapped), for: .touchUpInside)
    }
    
    private func bigReefmoryUpdateScores() {
        let bigReefmoryCurrentScore = BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentScore
        let bigReefmoryBestScore = BigReefmoryGameData.bigReefmoryShared.bigReefmoryBestScore
        
        bigReefmoryCurrentScoreLabel.text = "Your Score: \(bigReefmoryCurrentScore)"
        bigReefmoryBestScoreLabel.text = "Best Score: \(bigReefmoryBestScore)"
        
        if bigReefmoryCurrentScore == bigReefmoryBestScore && bigReefmoryCurrentScore > 0 {
            bigReefmoryNewRecordLabel.alpha = 1.0
            
            UIView.animate(withDuration: 1.0, delay: 0, options: [.repeat, .autoreverse], animations: {
                self.bigReefmoryNewRecordLabel.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
            })
        }
    }
    
    @objc private func bigReefmoryRestartButtonTapped() {
        BigReefmoryGameData.bigReefmoryShared.bigReefmoryResetGame()
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func bigReefmoryMainMenuButtonTapped() {
        navigationController?.popToRootViewController(animated: true)
    }
}