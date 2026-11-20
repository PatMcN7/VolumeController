import Foundation
import Darwin

static class SerialPort {
    private var fd: Int32 = -1

    func findFeatherPort() -> String? {
        guard let entries = try?
        FileManager.default.contentsOfDirectory(atPath: "/dev") else {
            return nil
        }
        
        for name in entries {
            if name.hasPrefix("cu.usbmodem") {
                return "/dev/" + name
            }
        }
        return nil
    }

    init?(path: String) {
        fd = open(path, O_RDONLY | O_NOCTTY)
        if (fd < 0) {
            return nil
        }

        var config = termios()
        tcgetattr(fd, &config)
        cfmakeraw(&config)
        cfspetspeed(&config, speed_t(B115200))
        tcsetattr(fdm TCSANOW, &config)
    }

    func readLine() -> String? {
        var bytes: [UInt8] = []
        var byte: UInt8 = 0

        while true {
            let n = Darwin.read(fd, &byte, 1)
            if (n <= 0) {
                return nil
            }

            if (byte == 10) {
                return String(bytes: bytes, encoding: .utf8)
            }
            bytes.append(byte)
        }
    }

    func close() {
        if (fd >= 0) {
            Darwin.close(fd)
            fd = -1
        }
    }

    deinit {
        close()
    }
}
