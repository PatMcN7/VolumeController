from machine import Pin, ADC
import time

button = Pin("D5", Pin.IN, Pin.PULL_UP)
pot = ADC(Pin("A5"))
button_stable = button.value()
pot_prev = pot.read_u16()

bounceless_loops = 0

while True:
    button_curr = button.value()
    pot_curr = pot.read_u16()
    if (button_curr != button_stable):
        if (bounceless_loops >= 4):
            button_stable = button_curr
            bounceless_loops = 0
            print("BUTTON:", button_curr)
        else:
            bounceless_loops += 1
    else:
        bounceless_loops = 0

    if (abs(pot_prev - pot_curr) > 1000):
        print("POT:", pot_curr / 65535)
        pot_prev = pot_curr

    time.sleep_ms(10)

