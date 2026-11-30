# Volume Knob

A physical input for my Mac that controls system audio and Apple Music volume.

Final project for CS193 at Purdue.

# Problem

I don't like having to switch apps all the time to get my music levels right, especially when different songs have different volumes. This project gives me a physical knob and button to adjust audio without switching away from what I'm doing.

## How It Works

A potentiometer and pushbutton connect to an Adafruit Feather STM32F405 running MicroPython. Pressing the button switches between controlling system audio and Apple Music. Turning the knob changes the selected source's volume.

The rgb led on the board tracks the selected source, it is blue for system audio and light red for apple music. The brightness of it increases with volume.

The firmware debounces the button and filters small potentiometer fluctuations, then sends text messages over USB serial. A Swift app reads those messages and adjusts system volume using Core Audio or Apple Music volume using AppleScript.

The final build uses MicroPython instead of the originally planned C firmware because the Feather supports it well and it made the firmware easier to write. It also uses a potentiometer rather than a rotary encoder because thats all I had on hand.

## Tech Stack

- **Firmware:** MicroPython, open source neopixel driver (this is included in the repo)
- **Mac app:** Swift 6.3+, Darwin/POSIX serial I/O, Core Audio, and AudioToolbox.
- **External tools:** Git, and nvim

## Setup and Running

### 1. Requirements

- A Mac running macOS 13 or later, with an audio output that supports software volume control, such as built-in speakers.
- Swift 6.3 or newer. With a compatible Xcode/toolchain from [Swift's installation guide](https://www.swift.org/install/macos/). 
- An **Adafruit Feather STM32F405**, a data-capable USB cable, a pushbutton, a potentiometer, a breadboard, and jumper wires.
- Apple Music

I know this is annoying I am sorry. You can build the project without the hardware, and read the code and watch the demo. But I know this is hard to grade. If you want to set something up I can bring the board to you and we can do the demo in person and you can ask me questions about it. Once again I am sorry. pmcnaugh@purdue.edu if you want me to show you irl.
### 2. Clone the repository

```sh
git clone --branch feat-rgb https://github.com/PatMcN7/VolumeController.git
cd VolumeController
```
### 3. Run the Mac app

From the repository root:

```sh
cd host/VolumeKnob
swift run VolumeKnob
```

### Example IO

With the Feather connected, the terminal should show something like:

```text
Connected to /dev/cu.usbmodem3369344C31322
Controlling Music
Controlling System Audio
```

some example messages sent by the firmware

```text
BUTTON:1
BUTTON:0
POT:0.50
```
## Issues I ran into

Originally I wanted to control any source not just apple music, but MacOS doesn't expose an easy way to do this for any app, and apps have to opt into it. Luckily apps like spotify and apple music do opt in, so I chose to just do apple music since thats what I use. 
Also all of my hardware was at home, so it was a little weird writing firmware for a board that I didn't have on hand. I did all the wiring over thanksgiving break and tested firmware then.
## Roadmap

- [x] Connect a physical button and potentiometer to the Feather.
- [x] Read inputs with MicroPython and debounce/filter the readings.
- [x] Send button and volume events over USB serial.
- [x] Parse events in a Swift companion app.
- [x] Control macOS system volume and Apple Music volume.
- [x] Switch audio targets with the button.
- [x] Show the selected mode and volume level on the RGB LED. (this was my on top of mvp feature)
- [x] Retry the serial connection when the controller disconnects.
- [ ] Replace the potentiometer with an infinite-turn input, such as a magnetic encoder.
- [ ] Add motor-driven force feedback, such as resistance at volume limits.
- [ ] Build an enclosure.

## Demo

[YouTube](https://www.youtube.com/watch?v=n47jsfeCH0k)

## Project Docs

- [Eisenhower Matrix](docs/eisenhower.pdf)
- [Original planning diagram](docs/volume-knob-diagram.drawio.pdf)
