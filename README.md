# kanata-omarchy

Home row mods for the Cyboard Imprint on Omarchy, done by [kanata](https://github.com/jtroo/kanata) and not by the keyboard.

The Cyboard Studio firmware has no way to tune hold-tap timing, so its home row mods misfire while typing. This config moves the hold logic to the computer and times it like the pre-Studio ZMK firmware. The keyboard sends plain letters on the home row.

## What it does

| Key | Tap | Hold | Hold time | Typing pause |
| --- | --- | ---------- | ------ | ------ |
| A   | a   | Left Ctrl  | 200 ms | 125 ms |
| S   | s   | Left Alt   | 200 ms | 125 ms |
| D   | d   | Left Super | 200 ms | 125 ms |
| F   | f   | Left Shift | 275 ms | 150 ms |
| J   | j   | Right Shift | 275 ms | 150 ms |
| K   | k   | Right Super | 200 ms | 125 ms |
| L   | l   | Right Alt  | 200 ms | 125 ms |
| ;   | ;   | Right Ctrl | 200 ms | 125 ms |

A held key becomes its modifier in two cases:

- A key of the other hand is pressed and released while the key is still down.
- The key stays down past its hold time.

A held key stays a letter in two cases:

- It is released before either of the above happens. Same-hand rolls land here.
- It is pressed within the typing pause after another key. Fast typing never triggers a modifier.

kanata only grabs the Imprint, named `ZMK Project Imprint Keyboard` over USB and `Imprint Keyboard` over Bluetooth. Other keyboards and the trackballs are untouched.

## Install

The Imprint must send plain `A S D F J K L ;` on its base layer. Remove any Mod-Tap or Layer-Tap bindings from those keys in Cyboard Studio first.

```
./install.sh
```

The script builds the `kanata` AUR package, copies `kanata.kbd` to `/etc/kanata.kbd`, loads the `uinput` module, and enables `kanata.service`.

## Change the config

Edit `kanata.kbd`, then run `./install.sh` again. It validates the file before it replaces the running config.

To see what kanata is doing:

```
journalctl -u kanata.service -f
```

## Uninstall

```
./uninstall.sh
```

## Notes

- Emergency exit: hold Left Ctrl + Space + Esc on the Imprint. kanata stops and the keyboard works without it. `sudo systemctl start kanata` brings it back.
- kanata sees key codes, not key positions. The hands in `defhands` describe a QWERTY layout, which matches the Imprint base layer.
- The Imprint is matched by name. If the mods stop working on a connection, look for `device [...] is ignored` in `journalctl -u kanata.service` and add that name to `linux-dev-names-include`.
- Only this computer gets the home row mods. On a machine without kanata the home row types plain letters.
