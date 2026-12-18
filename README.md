# Public_Aura_Manifestor
# Mac Startup Greeting

A lightweight macOS automation that uses Swift and a LaunchAgent to speak a greeting, the current date/time, and your daily agenda on login.

## What's Included
- `greeting.swift` — Reads the date, time, and agenda items using macOS text-to-speech.
- `com.example.greeting.plist` — LaunchAgent template to run the script at login.
- `agenda.example.txt` — Sample agenda file format.

## How to Use
1. Copy `agenda.example.txt` to `~/Scripts/agenda.txt` and add your own items.
2. Update the file paths in the `.plist` file with your macOS username.
3. Place the `.plist` file in `~/Library/LaunchAgents/` and load it with `launchctl`.

4. ## Tips
5. 1. The code is programed to use the Samantha voice available on mac. If you do not have that voice activated already then the code will not run. You have two options, change the code manually to the voice you have activated already or change the voice of you mac to Samantha.
   2. Hardcoded home path: ~/Scripts/agenda.txt
  
## Examples of use
DAILY: Review risk rules before session
2026-11-27: Walmart run
2026-11-27: By Tolstoys Book War and Peace on Amazon
2026-11-26: morning training session
DAILY: Read AI journals
MON:: Read Dostoyevsky and write a review of what you read.

## Explination
Above are all the ways you can program the voice to update. DAILY is a command that repeats every day, every time you close and open you computer. The dates you see are specified updates that only occur on the specified date. The three letter days you see are updates that occur on the specified day.

## Test
```bash
swift voice_unlock.swift
To test script activate, logout, reopen
  
   4. ## Optional Support (Pay What You Want)
The script is free to use. If it saves you time, you can leave an optional contribution here:
[Pay what you want](https://buy.stripe.com/28EeVf4Z495J06w3J55ZC00)
