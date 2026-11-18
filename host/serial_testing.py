import glob, serial

ports = glob.glob("/dev/cu.usbmodem*")
if not ports:
    raise SystemExit("volume knob not found")

port = serial.Serial(ports[0], 115200, timeout=1)

try:
    while True:
        line = port.readline().decode("utf-8", errors="ignore").strip()
        if not line:
            continue
        args = line.split(":")
        if (len(args)) != 2:
            continue
        if (args[0] == "BUTTON"):
            if (args[1] == "1"):
                print("Button Pressed")
            elif (args[1] == "0"):
                print("Button Unpressed")
        elif (args[0] == "POT"):
            try:
                val = float(args[1])
                print(f"POT is at {val * 100:.2f}%")
            except ValueError:
                continue
except KeyboardInterrupt:
    pass
finally:
    port.close()
