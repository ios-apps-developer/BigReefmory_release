import UIKit
import AudioToolbox

final class BigReefmorySoundManager {
    static let bigReefmoryShared = BigReefmorySoundManager()
    
    private init() {}
    
    var bigReefmorySoundEnabled: Bool {
        get {
            return UserDefaults.standard.bool(forKey: "BigReefmorySoundEnabled")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "BigReefmorySoundEnabled")
        }
    }
    
    var bigReefmoryHapticsEnabled: Bool {
        get {
            return UserDefaults.standard.bool(forKey: "BigReefmoryHapticsEnabled")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "BigReefmoryHapticsEnabled")
        }
    }
    
    func bigReefmoryPlayButtonSound() {
        if bigReefmorySoundEnabled {
            AudioServicesPlaySystemSound(1104)
        }
    }
    
    func bigReefmoryPlayDropSound() {
        if bigReefmorySoundEnabled {
            AudioServicesPlaySystemSound(1105)
        }
    }
    
    func bigReefmoryPlayHaptic() {
        if bigReefmoryHapticsEnabled {
            let bigReefmoryImpactFeedback = UIImpactFeedbackGenerator(style: .medium)
            bigReefmoryImpactFeedback.impactOccurred()
        }
    }
    
    func bigReefmorySetupDefaultSettings() {
        if !UserDefaults.standard.bool(forKey: "BigReefmorySettingsInitialized") {
            bigReefmorySoundEnabled = true
            bigReefmoryHapticsEnabled = true
            UserDefaults.standard.set(true, forKey: "BigReefmorySettingsInitialized")
        }
    }
}