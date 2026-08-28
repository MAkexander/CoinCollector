# Tips and Tricks

- [Tips and Tricks](#tips-and-tricks)
    - [Good Tutorials](#good-tutorials)
    - [External Image Editor](#external-image-editor)
    - [Debugging](#debugging)
        - [Controlled Debugging](#controlled-debugging)

## Pico 8 Configuration

`C:\Users\Alexa\AppData\Roaming\pico-8\config.txt`

`root_path`: Pico 8 root folder.

## Good Tutorials

Everything by: [Kevin](https://www.youtube.com/@kevinmakesgames)

Everything by: [SpaceCat](https://www.youtube.com/@spacecat88)

## External Image Editor

To export an existing spritesheet:
(filename can differ, but filetype can not!)

```lua
export spritesheet.png
```

**NEEDS AN INDEX COLOR PALETTE!!!**

(What is that and how can I set it up?)

For changes to take effect, run:

```lua
import spritesheet.png
```

## Debugging

For saving log files in `directory/filename.p8l` and viewing them in real-time.

In Pico-8 in the code:
```lua
printh("data", "directory/filename", overwrite_file)
```

In the Terminal (Linux):
```bash
tail -f directory/filename.p8l
```

In the CMD (Windows):
```bash
powershell -Command "Get-Content '.\directory\filename.p8l' -Wait"
```

### Controlled Debugging

Programmes can be paused with:

```lua
stop()
```

In the opened Terminal, several commands can be executed:

```lua
.  -- next frame
? -- run game code (like print variables)
resume  -- continue
```
