import Foundation

struct BigReefmoryAchievement {
    let bigReefmoryId: String
    let bigReefmoryTitle: String
    let bigReefmoryDescription: String
    var bigReefmoryIsUnlocked: Bool
}

final class BigReefmoryAchievementsManager {
    static let bigReefmoryShared = BigReefmoryAchievementsManager()
    
    private init() {}
    
    private var bigReefmoryAchievements: [BigReefmoryAchievement] = [
        BigReefmoryAchievement(bigReefmoryId: "first_game", bigReefmoryTitle: "First Steps", bigReefmoryDescription: "Play your first game", bigReefmoryIsUnlocked: false),
        BigReefmoryAchievement(bigReefmoryId: "survive_5", bigReefmoryTitle: "Survivor", bigReefmoryDescription: "Survive 5 rounds in a row", bigReefmoryIsUnlocked: false),
        BigReefmoryAchievement(bigReefmoryId: "one_life_3", bigReefmoryTitle: "Precision Master", bigReefmoryDescription: "Complete 3 rounds with only one life", bigReefmoryIsUnlocked: false),
        BigReefmoryAchievement(bigReefmoryId: "score_10", bigReefmoryTitle: "Score Hunter", bigReefmoryDescription: "Reach 10 points in one game", bigReefmoryIsUnlocked: false),
        BigReefmoryAchievement(bigReefmoryId: "perfect_round", bigReefmoryTitle: "Perfect Memory", bigReefmoryDescription: "Complete a round without mistakes", bigReefmoryIsUnlocked: false)
    ]
    
    func bigReefmoryGetAchievements() -> [BigReefmoryAchievement] {
        bigReefmoryLoadAchievements()
        return bigReefmoryAchievements
    }
    
    func bigReefmoryUnlockAchievement(bigReefmoryId: String) {
        if let bigReefmoryIndex = bigReefmoryAchievements.firstIndex(where: { $0.bigReefmoryId == bigReefmoryId }) {
            bigReefmoryAchievements[bigReefmoryIndex].bigReefmoryIsUnlocked = true
            bigReefmorySaveAchievements()
        }
    }
    
    func bigReefmoryCheckGameStartAchievement() {
        bigReefmoryUnlockAchievement(bigReefmoryId: "first_game")
    }
    
    func bigReefmoryCheckRoundAchievements(bigReefmoryScore: Int, bigReefmoryRound: Int, bigReefmoryLives: Int) {
        if bigReefmoryScore >= 5 {
            bigReefmoryUnlockAchievement(bigReefmoryId: "survive_5")
        }
        
        if bigReefmoryScore >= 10 {
            bigReefmoryUnlockAchievement(bigReefmoryId: "score_10")
        }
        
        if bigReefmoryLives == 3 && bigReefmoryScore >= 3 {
            bigReefmoryUnlockAchievement(bigReefmoryId: "one_life_3")
        }
        
        bigReefmoryUnlockAchievement(bigReefmoryId: "perfect_round")
    }
    
    private func bigReefmorySaveAchievements() {
        let bigReefmoryAchievementIds = bigReefmoryAchievements.filter { $0.bigReefmoryIsUnlocked }.map { $0.bigReefmoryId }
        UserDefaults.standard.set(bigReefmoryAchievementIds, forKey: "BigReefmoryUnlockedAchievements")
    }
    
    private func bigReefmoryLoadAchievements() {
        let bigReefmoryUnlockedIds = UserDefaults.standard.array(forKey: "BigReefmoryUnlockedAchievements") as? [String] ?? []
        
        for bigReefmoryIndex in bigReefmoryAchievements.indices {
            if bigReefmoryUnlockedIds.contains(bigReefmoryAchievements[bigReefmoryIndex].bigReefmoryId) {
                bigReefmoryAchievements[bigReefmoryIndex].bigReefmoryIsUnlocked = true
            }
        }
    }
}