<!--
SPDX-FileCopyrightText: Copyright (c) 2019–2026 Maulik Mistry
SPDX-License-Identifier: Apache-2.0
-->
# G502 Volume Bridge

This project lets you map Logitech G502 mouse buttons to control PipeWire based volume.

On Linux with PipeWire, the system and KDE typically apply volume changes only to the default audio sink. However, many users run setups where the default sink is not the actual output device (for example, EasyEffects as the default sink). In that case, volume keys and KDE controls do not affect the real audio output. This project provides a simple shell script that directly controls volume and mute on the correct PipeWire sink, so it can be tied to your Logitech G502 mouse buttons.

Recreate the KDE volume control shortcuts so they call this script with `up`, `down`, or `mute`, using `System Settings` and your desired mouse or keyboard buttons. Using the default media control buttons makes mapping easy.

Copyright © 2019–2026 Maulik Mistry

This project is licensed under Apache License 2.0. See the [LICENSE.txt](LICENSE.txt) file for details.

Please share support:
- [PayPal](https://www.paypal.com/paypalme/m1st0)
- [Venmo](https://venmo.com/code?user_id=3319592654995456106&created=1753283702)

## Features

- Use side buttons to raise and lower volume
- Optionally add a toggle mute button
- Keeps the KDE volume OSD showing the real output level

## Requirements

- PipeWire (with `pactl`)
- EasyEffects
- KDE Plasma
- zsh

## Setup

1. Clone this repository and make the script executable:

   ```zsh
   git clone <repository-url>
   cd <repository-folder>
   chmod +x volume_bridge.zsh
   ```

2. Check your sink names and edit the top of `volume_bridge.zsh` if needed:

   ```zsh
   pactl list short sinks
   ```

   `HW` is your real output (it defaults to the first non-EasyEffects sink) and `EE` is the EasyEffects sink name.

3. Test it from a terminal:

   ```zsh
   ./volume_bridge.zsh up
   ./volume_bridge.zsh down
   ./volume_bridge.zsh mute
   ```

4. Make sure the G502 buttons send volume keys (Volume Up, Volume Down, Mute). Tools such as Piper can map mouse buttons to these keys.

5. Create three custom shortcuts, one each for `up`, `down` and `mute`. In `System Settings` > `Keyboard` > `Shortcuts`:

   1. Click `Add New` > `Command or Script...`
   2. Click `Choose...`, select `volume_bridge.zsh` from where you cloned this repository, then click `Open`.
   3. In the command field, add a space and the action after the path, for example:

      ```text
      /path/to/volume_bridge.zsh up
      ```

   4. Give it a name (for example `Volume Bridge Up`) and click `Add`.
   5. Select the new entry, click its trigger button (`Input...` or `Add custom shortcut`, depending on your Plasma version), and press the key or mouse button you want to use.
   6. Repeat for `down` and `mute`.

   If your path contains spaces, wrap it in quotes, for example `"/path/with spaces/volume_bridge.zsh" up`.

6. If KDE reports a conflict with the built-in "Increase Volume", "Decrease Volume" or "Mute" actions, choose `Reassign` so only this script runs.
