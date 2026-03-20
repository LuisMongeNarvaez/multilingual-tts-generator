import tkinter as tk
from tkinter import ttk, messagebox
import asyncio
import edge_tts
import re
import time

voices = {
    "English (Aria)": "en-US-AriaNeural",
    "Spanish (Elvira)": "es-ES-ElviraNeural",
    "Portuguese (Francisca)": "pt-BR-FranciscaNeural"
}

async def generate_audio(text, voice, filename):
    communicate = edge_tts.Communicate(text, voice)
    await communicate.save(filename)

def safe_filename(text):
    name = re.sub(r'[^A-Za-z0-9_-]', '', text[:20].replace(" ", "_"))
    if not name:
        name = f"speech_{int(time.time())}"
    return name

def run_tts():
    text = text_box.get("1.0", tk.END).strip()
    voice_name = voice_combo.get()

    if not text:
        messagebox.showerror("Error", "Please enter some text.")
        return

    voice = voices[voice_name]
    filename = f"{safe_filename(text)}.mp3"

    status_label.config(text="Generating audio...")

    try:
        asyncio.run(generate_audio(text, voice, filename))
        status_label.config(text=f"✅ Created: {filename}")
    except Exception as e:
        messagebox.showerror("Error", str(e))
        status_label.config(text="Error generating audio")

# GUI Window
root = tk.Tk()
root.title("AI Voice Generator")
root.geometry("420x350")

title = tk.Label(root, text="Multilingual TTS Generator", font=("Arial", 14))
title.pack(pady=10)

voice_combo = ttk.Combobox(root, values=list(voices.keys()), state="readonly")
voice_combo.set("English (Aria)")
voice_combo.pack(pady=5)

text_box = tk.Text(root, height=8, width=45)
text_box.pack(pady=10)

generate_btn = tk.Button(root, text="Generate Audio", command=run_tts)
generate_btn.pack(pady=10)

status_label = tk.Label(root, text="")
status_label.pack()

root.mainloop()
