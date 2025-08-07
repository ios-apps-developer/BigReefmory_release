import UIKit
import SnapKit

final class BigReefmoryAchievementsVc: UIViewController {
    
    // MARK: - UI Elements
    private let bigReefmoryBackgroundImageView = UIImageView()
    private let bigReefmoryTitleLabel = UILabel()
    private let bigReefmoryTableView = UITableView()
    private let bigReefmoryBackButton = BigReefmoryButton()
    
    private var bigReefmoryAchievements: [BigReefmoryAchievement] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
        bigReefmorySetupActions()
        bigReefmoryLoadAchievements()
    }
    
    private func bigReefmorySetupUI() {
        view.backgroundColor = UIColor(red: 0.03, green: 0.16, blue: 0.25, alpha: 1.0)
        
        bigReefmoryBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryBackgroundImageView.clipsToBounds = true
        
        bigReefmoryTitleLabel.text = "REWARDS"
        bigReefmoryTitleLabel.font = UIFont(name: "BraahOne-Regular", size: 28)
        bigReefmoryTitleLabel.textColor = .white
        bigReefmoryTitleLabel.textAlignment = .center
        bigReefmoryTitleLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryTitleLabel.layer.shadowRadius = 1
        bigReefmoryTitleLabel.layer.shadowOpacity = 1
        bigReefmoryTitleLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryTableView.backgroundColor = .clear
        bigReefmoryTableView.separatorStyle = .none
        bigReefmoryTableView.showsVerticalScrollIndicator = false
        bigReefmoryTableView.delegate = self
        bigReefmoryTableView.dataSource = self
        bigReefmoryTableView.register(BigReefmoryAchievementCell.self, forCellReuseIdentifier: "BigReefmoryAchievementCell")
        bigReefmoryTableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)
        
        bigReefmoryBackButton.setTitle("BACK", for: .normal)
        
        view.addSubview(bigReefmoryBackgroundImageView)
        view.addSubview(bigReefmoryTitleLabel)
        view.addSubview(bigReefmoryTableView)
        view.addSubview(bigReefmoryBackButton)
    }
    
    private func bigReefmorySetupConstraints() {
        bigReefmoryBackgroundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        bigReefmoryTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().offset(-40)
        }
        
        bigReefmoryBackButton.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-40)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().offset(-40)
            make.height.equalTo(50)
        }
        
        bigReefmoryTableView.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTitleLabel.snp.bottom).offset(30)
            make.leading.trailing.equalTo(bigReefmoryTitleLabel)
            make.bottom.equalTo(bigReefmoryBackButton.snp.top).offset(-20)
        }
    }
    
    private func bigReefmorySetupActions() {
        bigReefmoryBackButton.addTarget(self, action: #selector(bigReefmoryBackButtonTapped), for: .touchUpInside)
    }
    
    private func bigReefmoryLoadAchievements() {
        bigReefmoryAchievements = BigReefmoryAchievementsManager.bigReefmoryShared.bigReefmoryGetAchievements()
        bigReefmoryTableView.reloadData()
    }
    
    @objc private func bigReefmoryBackButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - UITableViewDataSource, UITableViewDelegate
extension BigReefmoryAchievementsVc: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return bigReefmoryAchievements.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let bigReefmoryCell = tableView.dequeueReusableCell(withIdentifier: "BigReefmoryAchievementCell", for: indexPath) as? BigReefmoryAchievementCell else {
            return UITableViewCell()
        }
        
        let bigReefmoryAchievement = bigReefmoryAchievements[indexPath.row]
        bigReefmoryCell.bigReefmoryConfigure(with: bigReefmoryAchievement)
        return bigReefmoryCell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}

// MARK: - BigReefmoryAchievementCell
final class BigReefmoryAchievementCell: UITableViewCell {
    
    private let bigReefmoryContainerView = UIView()
    private let bigReefmoryTitleLabel = UILabel()
    private let bigReefmoryDescriptionLabel = UILabel()
    private let bigReefmoryCheckmarkImageView = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func bigReefmorySetupUI() {
        backgroundColor = .clear
        selectionStyle = .none
        
        bigReefmoryContainerView.backgroundColor = UIColor.white.withAlphaComponent(0.3)
        bigReefmoryContainerView.layer.cornerRadius = 12
        
        bigReefmoryTitleLabel.font = UIFont(name: "BraahOne-Regular", size: 16)
        bigReefmoryTitleLabel.textColor = .white
        bigReefmoryTitleLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryTitleLabel.layer.shadowRadius = 1
        bigReefmoryTitleLabel.layer.shadowOpacity = 1
        bigReefmoryTitleLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryDescriptionLabel.font = UIFont(name: "BraahOne-Regular", size: 12)
        bigReefmoryDescriptionLabel.textColor = .white.withAlphaComponent(0.8)
        bigReefmoryDescriptionLabel.numberOfLines = 0
        bigReefmoryDescriptionLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryDescriptionLabel.layer.shadowRadius = 1
        bigReefmoryDescriptionLabel.layer.shadowOpacity = 1
        bigReefmoryDescriptionLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryCheckmarkImageView.image = UIImage(systemName: "checkmark.circle.fill")
        bigReefmoryCheckmarkImageView.tintColor = .green
        bigReefmoryCheckmarkImageView.contentMode = .scaleAspectFit
        
        contentView.addSubview(bigReefmoryContainerView)
        bigReefmoryContainerView.addSubview(bigReefmoryTitleLabel)
        bigReefmoryContainerView.addSubview(bigReefmoryDescriptionLabel)
        bigReefmoryContainerView.addSubview(bigReefmoryCheckmarkImageView)
    }
    
    private func bigReefmorySetupConstraints() {
        bigReefmoryContainerView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(5)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalToSuperview().offset(-5)
        }
        
        bigReefmoryCheckmarkImageView.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-15)
            make.centerY.equalToSuperview()
            make.width.height.equalTo(24)
        }
        
        bigReefmoryTitleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(12)
            make.leading.equalToSuperview().offset(15)
            make.trailing.equalTo(bigReefmoryCheckmarkImageView.snp.leading).offset(-10)
        }
        
        bigReefmoryDescriptionLabel.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTitleLabel.snp.bottom).offset(4)
            make.leading.trailing.equalTo(bigReefmoryTitleLabel)
            make.bottom.lessThanOrEqualToSuperview().offset(-12)
        }
    }
    
    func bigReefmoryConfigure(with achievement: BigReefmoryAchievement) {
        bigReefmoryTitleLabel.text = achievement.bigReefmoryTitle
        bigReefmoryDescriptionLabel.text = achievement.bigReefmoryDescription
        
        if achievement.bigReefmoryIsUnlocked {
            bigReefmoryContainerView.alpha = 1.0
            bigReefmoryCheckmarkImageView.isHidden = false
        } else {
            bigReefmoryContainerView.alpha = 0.75
            bigReefmoryCheckmarkImageView.isHidden = true
        }
    }
}