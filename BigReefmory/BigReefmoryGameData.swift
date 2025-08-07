import Foundation

final class BigReefmoryGameData {
    static let bigReefmoryShared = BigReefmoryGameData()
    
    private init() {}
    
    var bigReefmoryCurrentScore: Int = 0
    var bigReefmoryCurrentLives: Int = 3
    var bigReefmoryCurrentRound: Int = 1
    
    var bigReefmoryBestScore: Int {
        get {
            return UserDefaults.standard.integer(forKey: "BigReefmoryBestScore")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "BigReefmoryBestScore")
        }
    }
    
    var bigReefmoryIsFirstLaunch: Bool {
        get {
            return !UserDefaults.standard.bool(forKey: "BigReefmoryFirstLaunchCompleted")
        }
        set {
            UserDefaults.standard.set(!newValue, forKey: "BigReefmoryFirstLaunchCompleted")
        }
    }
    
    func bigReefmoryResetGame() {
        bigReefmoryCurrentScore = 0
        bigReefmoryCurrentLives = 3
        bigReefmoryCurrentRound = 1
    }
    
    func bigReefmoryUpdateBestScore() {
        if bigReefmoryCurrentScore > bigReefmoryBestScore {
            bigReefmoryBestScore = bigReefmoryCurrentScore
        }
    }
    
    func bigReefmoryGetModelImageNames() -> [String] {
        return ["bigReefModelOne", "bigReefModelTwo", "bigReefModelThree", "bigReefModelFour", "bigReefModelFive", "bigReefModelSix", "bigReefModelSeven", "bigReefModelEight", "bigReefModelNine"]
    }
}