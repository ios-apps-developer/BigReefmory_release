import UIKit
import SnapKit

final class BigReefmoryGameFieldVc: UIViewController {
    
    // MARK: - UI Elements
    private let bigReefmoryBackgroundImageView = UIImageView()
    
    private let bigReefmoryTopAnchor = UIView()
    private let bigReefmoryBottomAnchor = UIView()
    
    private let bigReefmoryScoreLabel = UILabel()
    private let bigReefmoryLivesLabel = UILabel()
    private let bigReefmoryCountdownLabel = UILabel()
    
    private let bigReefmoryTopGridContainer = UIView()
    private let bigReefmoryBottomGridContainer = UIView()
    
    var bigReefmoryTopGridCells: [[BigReefmoryGridCell]] = []
    private var bigReefmoryBottomGridCells: [[BigReefmoryGridCell]] = []
    
    private let bigReefmoryCheckButton = BigReefmoryButton()
    private let bigReefmoryMainMenuButton = BigReefmoryButton()
    
    private let bigReefmoryResultLabel = UILabel()
    
    // MARK: - Game Logic Properties
    private var bigReefmoryCurrentPattern: [(row: Int, col: Int, imageName: String)] = []
    var bigReefmoryIsShowingPattern = false
    private var bigReefmoryCountdownTimer: Timer?
    private var bigReefmoryCountdownValue = 3
    private var bigReefmoryNeedsRestart = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bigReefmorySetupUI()
        bigReefmorySetupConstraints()
        bigReefmorySetupActions()
        bigReefmoryCreateGrids()
        
        bigReefmoryCheckButton.isEnabled = false
        bigReefmoryUpdateUI()
        bigReefmoryStartNewRound()
        
        BigReefmoryAchievementsManager.bigReefmoryShared.bigReefmoryCheckGameStartAchievement()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        // Проверяем, нужно ли перезапустить игру
        if bigReefmoryNeedsRestart {
            bigReefmoryNeedsRestart = false
            bigReefmoryRestartGame()
        }
    }
    
    private func bigReefmorySetupUI() {
        view.backgroundColor = UIColor(red: 0.03, green: 0.16, blue: 0.25, alpha: 1.0)
        
        bigReefmoryBackgroundImageView.image = UIImage(named: "bigReefBackground")
        bigReefmoryBackgroundImageView.contentMode = .scaleAspectFill
        bigReefmoryBackgroundImageView.clipsToBounds = true
        
        bigReefmoryScoreLabel.text = "Score: 0"
        bigReefmoryScoreLabel.font = UIFont(name: "BraahOne-Regular", size: 20)
        bigReefmoryScoreLabel.textColor = .white
        bigReefmoryScoreLabel.textAlignment = .left
        bigReefmoryScoreLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryScoreLabel.layer.shadowRadius = 1
        bigReefmoryScoreLabel.layer.shadowOpacity = 1
        bigReefmoryScoreLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryLivesLabel.text = "Lives: 3"
        bigReefmoryLivesLabel.font = UIFont(name: "BraahOne-Regular", size: 20)
        bigReefmoryLivesLabel.textColor = .white
        bigReefmoryLivesLabel.textAlignment = .right
        bigReefmoryLivesLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryLivesLabel.layer.shadowRadius = 1
        bigReefmoryLivesLabel.layer.shadowOpacity = 1
        bigReefmoryLivesLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        
        bigReefmoryCountdownLabel.text = ""
        bigReefmoryCountdownLabel.font = UIFont(name: "BraahOne-Regular", size: 144)
        bigReefmoryCountdownLabel.textColor = .white.withAlphaComponent(0.8)
        bigReefmoryCountdownLabel.textAlignment = .center
        bigReefmoryCountdownLabel.layer.shadowColor = UIColor.black.cgColor
        bigReefmoryCountdownLabel.layer.shadowRadius = 3
        bigReefmoryCountdownLabel.layer.shadowOpacity = 1
        bigReefmoryCountdownLabel.layer.shadowOffset = CGSize(width: 3, height: 3)
        
        bigReefmoryTopGridContainer.backgroundColor = UIColor.white.withAlphaComponent(0.1)
        bigReefmoryTopGridContainer.layer.cornerRadius = 16
        
        bigReefmoryBottomGridContainer.backgroundColor = UIColor.white.withAlphaComponent(0.1)
        bigReefmoryBottomGridContainer.layer.cornerRadius = 16
        
        bigReefmoryCheckButton.setTitle("CHECK", for: .normal)
        bigReefmoryCheckButton.backgroundColor = UIColor(red: 0.2, green: 0.7, blue: 0.2, alpha: 1.0)
        
        bigReefmoryMainMenuButton.setTitle("MENU", for: .normal)
        bigReefmoryMainMenuButton.backgroundColor = UIColor(red: 0.8, green: 0.2, blue: 0.2, alpha: 1.0)
        
        bigReefmoryResultLabel.text = ""
        bigReefmoryResultLabel.font = UIFont(name: "BraahOne-Regular", size: 24)
        bigReefmoryResultLabel.textAlignment = .center
        bigReefmoryResultLabel.alpha = 0
        bigReefmoryResultLabel.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        bigReefmoryResultLabel.layer.cornerRadius = 16
        bigReefmoryResultLabel.layer.borderWidth = 2
        bigReefmoryResultLabel.clipsToBounds = true
        
        view.addSubview(bigReefmoryBackgroundImageView)
        view.addSubview(bigReefmoryTopAnchor)
        view.addSubview(bigReefmoryBottomAnchor)
        view.addSubview(bigReefmoryScoreLabel)
        view.addSubview(bigReefmoryLivesLabel)
        view.addSubview(bigReefmoryTopGridContainer)
        view.addSubview(bigReefmoryBottomGridContainer)
        view.addSubview(bigReefmoryCheckButton)
        view.addSubview(bigReefmoryMainMenuButton)
        view.addSubview(bigReefmoryCountdownLabel)
        view.addSubview(bigReefmoryResultLabel)
    }
    
    private func bigReefmorySetupConstraints() {
        bigReefmoryBackgroundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        bigReefmoryTopAnchor.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(1)
        }
        
        bigReefmoryBottomAnchor.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-20)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(1)
        }
        
        bigReefmoryCheckButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBottomAnchor.snp.top).offset(-10)
            make.trailing.equalToSuperview().offset(-40)
            make.width.equalTo((BigReefmoryPhoneScreen.width - 100) / 2)
            make.height.equalTo(50)
        }
        
        bigReefmoryMainMenuButton.snp.makeConstraints { make in
            make.bottom.equalTo(bigReefmoryBottomAnchor.snp.top).offset(-10)
            make.leading.equalToSuperview().offset(40)
            make.width.equalTo((BigReefmoryPhoneScreen.width - 100) / 2)
            make.height.equalTo(50)
        }
        
        let bigReefmoryIsNotchless = UIDevice.current.bigReefmoryIsNotchlessDevice
        let bigReefmorySideOffset: CGFloat = bigReefmoryIsNotchless ? 80 : 60
        
        bigReefmoryBottomGridContainer.snp.makeConstraints { make in
            make.top.equalTo(view.snp.centerY).offset(10)
            make.bottom.equalTo(bigReefmoryCheckButton.snp.top).offset(-20)
            make.leading.equalToSuperview().offset(bigReefmorySideOffset)
            make.trailing.equalToSuperview().offset(-bigReefmorySideOffset)
        }
        
        let bigReefmoryMinHeight = bigReefmoryIsNotchless ? BigReefmoryPhoneScreen.width - 160 : BigReefmoryPhoneScreen.width - 120
        
        bigReefmoryTopGridContainer.snp.makeConstraints { make in
            make.bottom.equalTo(view.snp.centerY).offset(-10)
            make.top.greaterThanOrEqualTo(bigReefmoryScoreLabel.snp.bottom).offset(20)
            make.leading.trailing.equalTo(bigReefmoryBottomGridContainer)
            make.height.greaterThanOrEqualTo(bigReefmoryMinHeight)
        }
        
        bigReefmoryCountdownLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        
        bigReefmoryScoreLabel.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTopAnchor.snp.bottom).offset(10)
            make.leading.equalTo(bigReefmoryBottomGridContainer)
        }
        
        bigReefmoryLivesLabel.snp.makeConstraints { make in
            make.top.equalTo(bigReefmoryTopAnchor.snp.bottom).offset(10)
            make.trailing.equalTo(bigReefmoryBottomGridContainer)
        }
        
        bigReefmoryResultLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(200)
            make.height.equalTo(60)
        }
    }
    
    private func bigReefmorySetupActions() {
        bigReefmoryCheckButton.addTarget(self, action: #selector(bigReefmoryCheckButtonTapped), for: .touchUpInside)
        bigReefmoryMainMenuButton.addTarget(self, action: #selector(bigReefmoryMainMenuButtonTapped), for: .touchUpInside)
    }
    
    private func bigReefmoryCreateGrids() {
        bigReefmoryCreateTopGrid()
        bigReefmoryCreateBottomGrid()
    }
    
    private func bigReefmoryCreateTopGrid() {
        let bigReefmoryIsNotchless = UIDevice.current.bigReefmoryIsNotchlessDevice
        let bigReefmorySideOffset: CGFloat = bigReefmoryIsNotchless ? 80 : 60
        let bigReefmoryContainerWidth = BigReefmoryPhoneScreen.width - (bigReefmorySideOffset * 2)
        let bigReefmoryCellSize = (bigReefmoryContainerWidth - 40) / 3
        let bigReefmorySpacing: CGFloat = 5
        
        for bigReefmoryRow in 0..<3 {
            var bigReefmoryRowCells: [BigReefmoryGridCell] = []
            for bigReefmoryCol in 0..<3 {
                let bigReefmoryCell = BigReefmoryGridCell()
                bigReefmoryCell.bigReefmorySetupAsDropZone()
                bigReefmoryTopGridContainer.addSubview(bigReefmoryCell)
                
                bigReefmoryCell.snp.makeConstraints { make in
                    make.top.equalToSuperview().offset(15 + CGFloat(bigReefmoryRow) * (bigReefmoryCellSize + bigReefmorySpacing))
                    make.leading.equalToSuperview().offset(15 + CGFloat(bigReefmoryCol) * (bigReefmoryCellSize + bigReefmorySpacing))
                    make.width.height.equalTo(bigReefmoryCellSize)
                }
                
                bigReefmoryRowCells.append(bigReefmoryCell)
            }
            bigReefmoryTopGridCells.append(bigReefmoryRowCells)
        }
    }
    
    private func bigReefmoryCreateBottomGrid() {
        let bigReefmoryIsNotchless = UIDevice.current.bigReefmoryIsNotchlessDevice
        let bigReefmorySideOffset: CGFloat = bigReefmoryIsNotchless ? 80 : 60
        let bigReefmoryContainerWidth = BigReefmoryPhoneScreen.width - (bigReefmorySideOffset * 2)
        let bigReefmoryCellSize = (bigReefmoryContainerWidth - 40) / 3
        let bigReefmorySpacing: CGFloat = 5
        let bigReefmoryModelNames = BigReefmoryGameData.bigReefmoryShared.bigReefmoryGetModelImageNames()
        
        for bigReefmoryRow in 0..<3 {
            var bigReefmoryRowCells: [BigReefmoryGridCell] = []
            for bigReefmoryCol in 0..<3 {
                let bigReefmoryIndex = bigReefmoryRow * 3 + bigReefmoryCol
                let bigReefmoryCell = BigReefmoryGridCell()
                bigReefmoryCell.bigReefmoryConfigure(with: bigReefmoryModelNames[bigReefmoryIndex])
                bigReefmoryCell.bigReefmorySetupAsDraggable(viewController: self)
                bigReefmoryBottomGridContainer.addSubview(bigReefmoryCell)
                
                bigReefmoryCell.snp.makeConstraints { make in
                    make.top.equalToSuperview().offset(15 + CGFloat(bigReefmoryRow) * (bigReefmoryCellSize + bigReefmorySpacing))
                    make.leading.equalToSuperview().offset(15 + CGFloat(bigReefmoryCol) * (bigReefmoryCellSize + bigReefmorySpacing))
                    make.width.height.equalTo(bigReefmoryCellSize)
                }
                
                bigReefmoryRowCells.append(bigReefmoryCell)
            }
            bigReefmoryBottomGridCells.append(bigReefmoryRowCells)
        }
    }
    
    private func bigReefmoryRestartGame() {
        // Останавливаем таймер если он работает
        bigReefmoryCountdownTimer?.invalidate()
        bigReefmoryCountdownTimer = nil
        
        // Скрываем все лейблы
        bigReefmoryCountdownLabel.alpha = 0
        bigReefmoryResultLabel.alpha = 0
        
        // Сбрасываем состояние
        bigReefmoryIsShowingPattern = false
        bigReefmoryCheckButton.isEnabled = false
        
        // Обновляем UI и запускаем новую игру
        bigReefmoryUpdateUI()
        bigReefmoryStartNewRound()
    }
    
    private func bigReefmoryStartNewRound() {
        bigReefmoryCheckButton.isEnabled = false
        bigReefmoryClearTopGrid()
        bigReefmoryRestoreBottomGrid()
        bigReefmoryGeneratePattern()
        bigReefmoryShowPattern()
    }
    
    private func bigReefmoryGeneratePattern() {
        let bigReefmoryModelNames = BigReefmoryGameData.bigReefmoryShared.bigReefmoryGetModelImageNames()
        let bigReefmoryPatternCount = min(BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentRound, 9)
        bigReefmoryCurrentPattern.removeAll()
        
        var bigReefmoryUsedPositions: Set<String> = []
        var bigReefmoryUsedImages: Set<String> = []
        
        for _ in 0..<bigReefmoryPatternCount {
            var bigReefmoryRow, bigReefmoryCol: Int
            var bigReefmoryPositionKey: String
            
            repeat {
                bigReefmoryRow = Int.random(in: 0..<3)
                bigReefmoryCol = Int.random(in: 0..<3)
                bigReefmoryPositionKey = "\(bigReefmoryRow)-\(bigReefmoryCol)"
            } while bigReefmoryUsedPositions.contains(bigReefmoryPositionKey)
            
            var bigReefmoryImageName: String
            repeat {
                bigReefmoryImageName = bigReefmoryModelNames.randomElement()!
            } while bigReefmoryUsedImages.contains(bigReefmoryImageName)
            
            bigReefmoryUsedPositions.insert(bigReefmoryPositionKey)
            bigReefmoryUsedImages.insert(bigReefmoryImageName)
            bigReefmoryCurrentPattern.append((row: bigReefmoryRow, col: bigReefmoryCol, imageName: bigReefmoryImageName))
        }
    }
    
    private func bigReefmoryShowPattern() {
        bigReefmoryIsShowingPattern = true
        bigReefmoryCheckButton.isEnabled = false
        
        for bigReefmoryPatternItem in bigReefmoryCurrentPattern {
            let bigReefmoryCell = bigReefmoryTopGridCells[bigReefmoryPatternItem.row][bigReefmoryPatternItem.col]
            bigReefmoryCell.bigReefmoryConfigure(with: bigReefmoryPatternItem.imageName)
        }
        
        bigReefmoryCountdownValue = 3
        bigReefmoryCountdownLabel.text = "\(bigReefmoryCountdownValue)"
        bigReefmoryCountdownLabel.alpha = 1.0
        
        bigReefmoryCountdownTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] timer in
            self?.bigReefmoryUpdateCountdown()
        }
    }
    
    private func bigReefmoryUpdateCountdown() {
        bigReefmoryCountdownValue -= 1
        
        if bigReefmoryCountdownValue > 0 {
            bigReefmoryCountdownLabel.text = "\(bigReefmoryCountdownValue)"
        } else {
            bigReefmoryCountdownTimer?.invalidate()
            bigReefmoryCountdownTimer = nil
            bigReefmoryCountdownLabel.alpha = 0
            bigReefmoryHidePattern()
        }
    }
    
    private func bigReefmoryHidePattern() {
        for bigReefmoryPatternItem in bigReefmoryCurrentPattern {
            let bigReefmoryCell = bigReefmoryTopGridCells[bigReefmoryPatternItem.row][bigReefmoryPatternItem.col]
            bigReefmoryCell.bigReefmoryClearImage()
        }
        
        bigReefmoryIsShowingPattern = false
        bigReefmoryCheckButton.isEnabled = true
    }
    
    private func bigReefmoryClearTopGrid() {
        for bigReefmoryRow in bigReefmoryTopGridCells {
            for bigReefmoryCell in bigReefmoryRow {
                bigReefmoryCell.bigReefmoryClearImage()
            }
        }
    }
    
    private func bigReefmoryRestoreBottomGrid() {
        let bigReefmoryModelNames = BigReefmoryGameData.bigReefmoryShared.bigReefmoryGetModelImageNames()
        
        for bigReefmoryRow in 0..<3 {
            for bigReefmoryCol in 0..<3 {
                let bigReefmoryIndex = bigReefmoryRow * 3 + bigReefmoryCol
                let bigReefmoryCell = bigReefmoryBottomGridCells[bigReefmoryRow][bigReefmoryCol]
                bigReefmoryCell.bigReefmoryShowCell()
                bigReefmoryCell.bigReefmoryConfigure(with: bigReefmoryModelNames[bigReefmoryIndex])
            }
        }
    }
    
    private func bigReefmoryUpdateUI() {
        bigReefmoryScoreLabel.text = "Score: \(BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentScore)"
        bigReefmoryLivesLabel.text = "Lives: \(BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentLives)"
    }
    
    private func bigReefmoryShowResult(isCorrect: Bool) {
        bigReefmoryCheckButton.isEnabled = false
        
        bigReefmoryResultLabel.text = isCorrect ? "CORRECT" : "INCORRECT"
        bigReefmoryResultLabel.textColor = isCorrect ? .green : .red
        bigReefmoryResultLabel.layer.borderColor = isCorrect ? UIColor.green.cgColor : UIColor.red.cgColor
        
        UIView.animate(withDuration: 0.3) {
            self.bigReefmoryResultLabel.alpha = 1.0
        } completion: { _ in
            UIView.animate(withDuration: 0.3, delay: 1.0) {
                self.bigReefmoryResultLabel.alpha = 0
            }
        }
    }
    
    @objc private func bigReefmoryCheckButtonTapped() {
        guard !bigReefmoryIsShowingPattern else { return }
        
        var bigReefmoryIsCorrect = true
        var bigReefmoryPlayerPattern: [(row: Int, col: Int, imageName: String)] = []
        
        for bigReefmoryRow in 0..<3 {
            for bigReefmoryCol in 0..<3 {
                let bigReefmoryCell = bigReefmoryTopGridCells[bigReefmoryRow][bigReefmoryCol]
                if let bigReefmoryImageName = bigReefmoryCell.bigReefmoryCurrentImageName {
                    bigReefmoryPlayerPattern.append((row: bigReefmoryRow, col: bigReefmoryCol, imageName: bigReefmoryImageName))
                }
            }
        }
        
        if bigReefmoryPlayerPattern.count != bigReefmoryCurrentPattern.count {
            bigReefmoryIsCorrect = false
        } else {
            for bigReefmoryPatternItem in bigReefmoryCurrentPattern {
                let bigReefmoryMatches = bigReefmoryPlayerPattern.contains { playerItem in
                    playerItem.row == bigReefmoryPatternItem.row &&
                    playerItem.col == bigReefmoryPatternItem.col &&
                    playerItem.imageName == bigReefmoryPatternItem.imageName
                }
                
                if !bigReefmoryMatches {
                    bigReefmoryIsCorrect = false
                    break
                }
            }
        }
        
        if bigReefmoryIsCorrect {
            BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentScore += 1
            BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentRound += 1
            
            BigReefmoryAchievementsManager.bigReefmoryShared.bigReefmoryCheckRoundAchievements(
                bigReefmoryScore: BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentScore,
                bigReefmoryRound: BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentRound,
                bigReefmoryLives: BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentLives
            )
            
            bigReefmoryShowResult(isCorrect: true)
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                self.bigReefmoryStartNewRound()
            }
        } else {
            BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentLives -= 1
            bigReefmoryShowResult(isCorrect: false)
            
            if BigReefmoryGameData.bigReefmoryShared.bigReefmoryCurrentLives <= 0 {
                bigReefmoryCheckButton.isEnabled = false
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    self.bigReefmoryNavigateToGameOver()
                }
            } else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    self.bigReefmoryStartNewRound()
                }
            }
        }
        
        bigReefmoryUpdateUI()
    }
    
    private func bigReefmoryNavigateToGameOver() {
        BigReefmoryGameData.bigReefmoryShared.bigReefmoryUpdateBestScore()
        bigReefmoryNeedsRestart = true
        let bigReefmoryGameOverVc = BigReefmoryGameOverVc()
        navigationController?.pushViewController(bigReefmoryGameOverVc, animated: true)
    }
    
    @objc private func bigReefmoryMainMenuButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - BigReefmoryGridCell
final class BigReefmoryGridCell: UIView {
    
    private let bigReefmoryImageView = UIImageView()
    private let bigReefmoryBorderView = UIView()
    
    var bigReefmoryCurrentImageName: String?
    private var bigReefmoryOriginalPosition: CGPoint?
    private weak var bigReefmoryViewController: UIViewController?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        bigReefmorySetupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func bigReefmorySetupUI() {
        backgroundColor = UIColor.white.withAlphaComponent(0.1)
        layer.cornerRadius = 12
        
        bigReefmoryBorderView.layer.borderWidth = 2
        bigReefmoryBorderView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        bigReefmoryBorderView.layer.cornerRadius = 12
        bigReefmoryBorderView.isUserInteractionEnabled = false
        
        bigReefmoryImageView.contentMode = .scaleAspectFit
        bigReefmoryImageView.clipsToBounds = true
        bigReefmoryImageView.layer.cornerRadius = 8
        
        addSubview(bigReefmoryBorderView)
        addSubview(bigReefmoryImageView)
        
        bigReefmoryBorderView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        bigReefmoryImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(5)
        }
    }
    
    func bigReefmoryConfigure(with imageName: String) {
        bigReefmoryCurrentImageName = imageName
        bigReefmoryImageView.image = UIImage(named: imageName)
    }
    
    func bigReefmoryClearImage() {
        bigReefmoryCurrentImageName = nil
        bigReefmoryImageView.image = nil
    }
    
    func bigReefmoryHideCell() {
        bigReefmoryCurrentImageName = nil
        bigReefmoryImageView.image = nil
        isHidden = true
    }
    
    func bigReefmoryShowCell() {
        isHidden = false
    }
    
    func bigReefmorySetupAsDropZone() {
        bigReefmoryBorderView.layer.borderColor = UIColor(red: 0.29, green: 0.58, blue: 0.99, alpha: 0.5).cgColor
    }
    
    func bigReefmorySetupAsDraggable(viewController: UIViewController) {
        bigReefmoryViewController = viewController
        let bigReefmoryPanGesture = UIPanGestureRecognizer(target: self, action: #selector(bigReefmoryHandlePan))
        addGestureRecognizer(bigReefmoryPanGesture)
    }
    
    @objc private func bigReefmoryHandlePan(_ gesture: UIPanGestureRecognizer) {
        guard let bigReefmoryGameVc = bigReefmoryViewController as? BigReefmoryGameFieldVc else { return }
        guard !bigReefmoryGameVc.bigReefmoryIsShowingPattern else { return }
        
        let bigReefmoryTranslation = gesture.translation(in: superview)
        
        switch gesture.state {
        case .began:
            bigReefmoryOriginalPosition = center
            superview?.bringSubviewToFront(self)
            
        case .changed:
            center = CGPoint(x: bigReefmoryOriginalPosition!.x + bigReefmoryTranslation.x,
                           y: bigReefmoryOriginalPosition!.y + bigReefmoryTranslation.y)
            
        case .ended, .cancelled:
            let bigReefmoryDropTarget = bigReefmoryFindDropTarget()
            
            if let bigReefmoryTarget = bigReefmoryDropTarget {
                bigReefmoryTarget.bigReefmoryConfigure(with: bigReefmoryCurrentImageName!)
                BigReefmorySoundManager.bigReefmoryShared.bigReefmoryPlayDropSound()
                bigReefmoryHideCell()
                center = bigReefmoryOriginalPosition!
            } else {
                UIView.animate(withDuration: 0.3) {
                    self.center = self.bigReefmoryOriginalPosition!
                }
            }
            
        default:
            break
        }
    }
    
    private func bigReefmoryFindDropTarget() -> BigReefmoryGridCell? {
        guard let bigReefmoryGameVc = bigReefmoryViewController as? BigReefmoryGameFieldVc else { return nil }
        
        let bigReefmoryCenterPoint = convert(bounds.center, to: bigReefmoryGameVc.view)
        
        for bigReefmoryRow in bigReefmoryGameVc.bigReefmoryTopGridCells {
            for bigReefmoryCell in bigReefmoryRow {
                let bigReefmoryCellFrame = bigReefmoryCell.convert(bigReefmoryCell.bounds, to: bigReefmoryGameVc.view)
                if bigReefmoryCellFrame.contains(bigReefmoryCenterPoint) {
                    return bigReefmoryCell
                }
            }
        }
        
        return nil
    }
}

extension CGRect {
    var center: CGPoint {
        return CGPoint(x: midX, y: midY)
    }
}
