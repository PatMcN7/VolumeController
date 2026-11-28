from machine import Pin, ADC
import neopixel
import time

button = Pin("D5", Pin.IN, Pin.PULL_UP)
pot = ADC(Pin("A5"))
led = neopixel.NeoPixel(Pin("NEOPIXEL"), 1)

button_stable = button.value()
pot_prev = pot.read_u16()
if (pot_prev < 400):
    pot_prev = 0
elif (pot_prev > 65100):
    pot_prev = 65535
controlling_music = False
bounceless_loops = 0


def update_led(is_music, level):
    if is_music:
        r, g, b = 255, 40, 100
    else:
        r, g, b = 0, 100, 255
    led[0] = (int(r * level), int(g * level), int(b * level))
    led.write()


update_led(controlling_music, pot_prev / 65535)

while True:
    button_curr = button.value()
    pot_curr = pot.read_u16()
    if (button_curr != button_stable):
        if (bounceless_loops >= 4):
            button_stable = button_curr
            bounceless_loops = 0
            print(f"BUTTON:{1 - button_stable}")
            if (button_stable == 0):
                controlling_music = not controlling_music
                update_led(controlling_music, pot_prev / 65535)
        else:
            bounceless_loops += 1
    else:
        bounceless_loops = 0

    if (pot_curr < 400):
        pot_curr = 0
    elif (pot_curr > 65100):
        pot_curr = 65535

    if (abs(pot_prev - pot_curr) > 1000 or (pot_curr in (0, 65535) and pot_curr != pot_prev)):
        print(f"POT:{pot_curr / 65535:.2f}")
        pot_prev = pot_curr
        update_led(controlling_music, pot_curr / 65535)

    time.sleep_ms(10)
