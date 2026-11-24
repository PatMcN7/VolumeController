import Foundation

guard let portPath = SerialPort.findFeatherPort() else {
    print("Connect the Volume Knob")
    exit(1)
}

guard let serial = SerialPort(path: portPath) else {
    print("Couldn't open port")
    exit(1)
}

while let line = serial.readLine() {
    if let event = parseMessage(line) {
        switch event {
            case .button(let pressed):
                print("Button:", pressed)
            case .pot(let value):
                print("Pot:", value)
                setSystemVolume(value)
        }
    }
}

print("Disconnected")
