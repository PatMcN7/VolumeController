import Foundation

var controllingMusic = false

while true {
    guard let portPath = SerialPort.findFeatherPort() else {
        print("Connect volume knob")
        sleep(1)
        continue
    }

    guard let serial = SerialPort(path: portPath) else {
        sleep(1)
        continue
    }

    print("Connected to \(portPath)")

    while let line = serial.readLine() {
        if let event = parseMessage(line) {
            switch event {
            case .button(let pressed):
                if (pressed) {
                    controllingMusic = !controllingMusic
                    print(controllingMusic ? "Controlling Music" : "Controlling System Audio")
                }
            case .pot(let value):
                if (controllingMusic) {
                    setMusicVolume(value)
                } else {
                    setSystemVolume(value)
                }
            }
        } else {
            print("error:", line)
        }
    }

    serial.close()
    print("Disconnected")
    sleep(1)
}
