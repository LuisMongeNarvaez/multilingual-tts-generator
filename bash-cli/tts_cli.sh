#!/bin/bash

# --- FORCE UTF-8 (Crucial for accents like ñ, á, é, ç) ---
export LANG=C.UTF-8
export LC_ALL=C.UTF-8

# Function to handle the generation process
generate_audio() {
    echo "------------------------------------------"
    echo "Select Voice Artist:"
    echo "1) 🇺🇸 Aria (English)"
    echo "2) 🇪🇸 Elvira (Spanish - Working!)"
    echo "3) 🇧🇷 Francisca (Portuguese)"
    echo "q) Exit App"
    
    # -r prevents backslashes from being interpreted incorrectly
    read -r -p "Select [1-3 or q]: " choice

    case $choice in
        1) voice="en-US-AriaNeural"; lang="English" ;;
        2) voice="es-ES-ElviraNeural"; lang="Spanish" ;;
        3) voice="pt-BR-FranciscaNeural"; lang="Portuguese" ;;
        q|Q) echo "Goodbye!"; exit 0 ;;
        *) echo "❌ Invalid selection"; return ;;
    esac

    # Using -p here keeps the prompt and input on the same line
    read -r -p "Enter $lang text: " user_text

    if [ -z "$user_text" ]; then
        echo "❌ Error: No text entered."
        return
    fi

    # 🛠️ Temporary file strategy
    input_temp=$(mktemp)
    printf '%s' "$user_text" > "$input_temp"

    # 📁 Generate safe filename
    # tr -s '_' squeezes multiple underscores into one
    safe_name=$(echo "$user_text" | head -c 20 | tr ' ' '_' | tr -cd '[:alnum:]_-' | tr -s '_')
    
    if [ -z "$safe_name" ]; then 
        safe_name="speech_$(date +%s)"
    fi
    
    filename="${lang}_${safe_name}.mp3"

    echo "🔄 Generating $lang audio with $voice..."

    # Run edge-tts
    if edge-tts --file "$input_temp" --voice "$voice" --write-media "$filename"; then
        echo "✅ SUCCESS: '$filename' created."
    else
        echo "❌ ERROR: Generation failed. Check connection or edge-tts install."
    fi

    # Cleanup temp file (|| true ensures script continues even if rm fails)
    rm -f "$input_temp" || true
}

# --- MAIN LOOP ---
while true; do
    generate_audio
    echo "" 
done
