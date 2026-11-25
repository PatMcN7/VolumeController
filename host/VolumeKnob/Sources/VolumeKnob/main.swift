import Foundation

guard let portPath = SerialPort.findFeatherPort() else {
    print("Connect the Volume Knob")
    exit(1)
}

guard let serial = SerialPort(path: portPath) else {
    print("Couldn't open port")
    exit(1)
}

print("Connected to \(portPath)")
print("Controlling System Audio")

var controllingMusic = false

while let line = serial.readLine() {
    if let event = parseMessage(line) {
        switch event {
            case .button(let pressed):
                if (pressed) {
                    controllingMusic = !controllingMusic
                    if (controllingMusic) {
                        print("Controlling Apple Music")
                    } else {
                        print("Controlling System Audio")
                    }
                }
            case .pot(let value):
                if (controllingMusic) {
                    setMusicVolume(value)
                } else {
                    setSystemVolume(value)
                }
        }
    }
}

print("Disconnected")
