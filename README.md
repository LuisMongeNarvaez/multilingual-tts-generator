# Multilingual AI Voice Generator

A lightweight multilingual text-to-speech application that converts text into with Bash CLI automation and a Python GUI 
using TTS Microsoft Edge neural voices.

This project includes:

• Bash CLI version for automation  
• Python GUI desktop application  

Supports multilingual voice generation including:

- English
- Spanish
- Portuguese

---

## Project Purpose

**multilingual-tts-generator** solves the problem of easily generating natural-sounding, multilingual speech audio without subscriptions, API keys, or heavy local models.

It leverages Microsoft’s free (unofficial) Edge neural TTS service — the same high-quality voices used in the Edge browser’s *Read Aloud* feature — to allow users to:

- Convert text into lifelike audio in multiple languages (English, Spanish, Portuguese, French, German, and many regional accents/variants)
- Automate text-to-speech workflows using simple scripts
- Properly support accented and UTF-8 characters (ideal for non-English languages)
- Avoid cloud costs or complex setups like Coqui/XTTS while still achieving high-quality speech output

This tool is useful for:

- Content creators
- Language learners
- Accessibility tools
- Video narration
- Language study aids
- Rapid prototyping of voice applications

After setup, the tool runs locally from the user’s perspective and only requires an internet connection to retrieve the neural TTS audio.

## Features

- Multilingual neural voices
- Command-line automation (Bash)
- Desktop graphical interface (Python Tkinter)
- UTF-8 encoding support for accented characters
- Automatic safe filename generation

---

## Technologies

- Bash
- Python
- Tkinter
- edge-tts
- UTF-8 encoding
- Linux CLI

---

## Installation

Clone the repository:

git clone github.com/LuisMongeNarvaez/multilingual-tts-generator

cd multilingual-tts-generator


Install dependencies:

pip install -r requirements.txt


---

## Run Bash CLI Version

cd bash-cli
bash tts_cli.sh


---

## Run Python GUI Version

cd python-gui
python tts_gui.py


---

## Example

Generate speech from text in multiple languages and export as `.mp3` files.

---

## Author

Luis Monge Narvaez
