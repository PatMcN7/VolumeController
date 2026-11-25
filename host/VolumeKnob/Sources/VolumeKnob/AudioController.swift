import Foundation
import CoreAudio
import AudioToolbox

func setSystemVolume(_ volume: Float) {
    var deviceID = AudioDeviceID(0)
    var deviceSize = UInt32(MemoryLayout<AudioDeviceID>.size)
    var deviceAddr = AudioObjectPropertyAddress(
        mSelector: kAudioHardwarePropertyDefaultOutputDevice,
        mScope: kAudioObjectPropertyScopeGlobal,
        mElement: kAudioObjectPropertyElementMain
    )
    _ = AudioObjectGetPropertyData(
        AudioObjectID(kAudioObjectSystemObject),
        &deviceAddr, 0, nil, &deviceSize, &deviceID
    )

    var vol = Float32(volume)
    var volSize = UInt32(MemoryLayout<Float32>.size)
    var volAddr = AudioObjectPropertyAddress(
        mSelector: kAudioHardwareServiceDeviceProperty_VirtualMainVolume,
        mScope: kAudioDevicePropertyScopeOutput,
        mElement: kAudioObjectPropertyElementMain
    )
    _ = AudioObjectSetPropertyData(deviceID, &volAddr, 0, nil, volSize, &vol)
}

func setMusicVolume(_ volume: Float) {
    let pct = Int(volume * 100)
    let script = "if application \"Music\" is running then tell application \"Music\" to set sound volume to \(pct)"
    let task = Process()
    task.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
    task.arguments = ["-e", script]
    try? task.run()
}
