import UIKit
import SnapKit

final class BigReefmoryOnboardVc: UIViewController {
    
    // MARK: - UI Elements
    private let bigReefmoryBackgroundImageView = UIImageView()
    private let bigReefmoryTopAnchor = UIView()
    private let bigReefmoryBottomAnchor = UIView()
    
    private let bigReefmoryTitleLabel = UILabel()
    private let bigReefmoryImageView = UIImageView()
    private let bigReefmoryDescriptionLabel = UILabel()
    private let bigReefmoryCloseButton = BigReefmoryButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
        bigReefmorySetupActions()
    }
    
    private func bigReefmorySetupUI() {
        view.backgroundColor = UIColor(red: 0.03, green: 0.16, blue: 0.25, alpha: 1.0)
        
        bigReefmoryBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryBackgroundImageView.clipsToBounds = true
        
        bigReefmoryTitleLabel.text = "How to play\n BIG REEFMORY"
        bigReefmoryTitleLabel.font = UIFont(name: "BraahOne-Regular", size: 28)
        bigReefmoryTitleLabel.textColor = .white
        bigReefmoryTitleLabel.textAlignment = .center
        bigReefmoryTitleLabel.numberOfLines = 2
        bigReefmoryTitleLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryTitleLabel.layer.shadowRadius = 1
        bigReefmoryTitleLabel.layer.shadowOpacity = 1
        bigReefmoryTitleLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryDescriptionLabel.text = "A pattern will briefly appear on the top grid. Watch carefully!\n\nDrag the matching images from the bottom grid to recreate the pattern. Tap 'Check' to see if you're right.\n\nYou have 3 lives. Good luck!"
        bigReefmoryDescriptionLabel.font = UIFont(name: "BraahOne-Regular", size: 16)
        bigReefmoryDescriptionLabel.textColor = .white
        bigReefmoryDescriptionLabel.textAlignment = .center
        bigReefmoryDescriptionLabel.numberOfLines = 0
        bigReefmoryDescriptionLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryDescriptionLabel.layer.shadowRadius = 1
        bigReefmoryDescriptionLabel.layer.shadowOpacity = 1
        bigReefmoryDescriptionLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryImageView.image = .onboardCard
        bigReefmoryImageView.contentMode = .scaleAspectFit
        
        bigReefmoryCloseButton.setTitle("GOT IT!", for: .normal)
        
        view.addSubview(bigReefmoryBackgroundImageView)
        view.addSubview(bigReefmoryTopAnchor)
        view.addSubview(bigReefmoryBottomAnchor)
        view.addSubview(bigReefmoryTitleLabel)
        view.addSubview(bigReefmoryImageView)
        view.addSubview(bigReefmoryDescriptionLabel)
        view.addSubview(bigReefmoryCloseButton)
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
        
        bigReefmoryCloseButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBottomAnchor.snp.top).offset(-20)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().offset(-40)
            make.height.equalTo(50)
        }
        
        bigReefmoryDescriptionLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryCloseButton.snp.top).offset(-30)
            make.leading.trailing.equalTo(bigReefmoryCloseButton)
        }
        
        bigReefmoryImageView.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryDescriptionLabel.snp.top).offset(-30)
            make.leading.trailing.equalTo(bigReefmoryCloseButton)
            make.height.equalTo(BigReefmoryPhoneScreen.height * 0.25)
        }
        
        bigReefmoryTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTopAnchor.snp.bottom).offset(20)
            make.leading.trailing.equalTo(bigReefmoryCloseButton)
        }
    }
    
    private func bigReefmorySetupActions() {
        bigReefmoryCloseButton.addTarget(self, action: #selector(bigReefmoryCloseButtonTapped), for: .touchUpInside)
    }
    
    @objc private func bigReefmoryCloseButtonTapped() {
        dismiss(animated: true)
    }
}
