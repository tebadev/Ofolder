#!/bin/bash

cd "$HOME/Downloads" || exit
shopt -s nocaseglob

# Detect size 
PREDIR_SIZE=-1
SIZENOW=$(du -s . 2>/dev/null | cut -f1)

while [ "$PREDIR_SIZE" -ne "$SIZENOW" ]; do
    PREDIR_SIZE="$SIZENOW"
    sleep 10
    SIZENOW=$(du -s . 2>/dev/null | cut -f1)
done

# Definimos arreglos
DOCUMENTS=(txt md pdf odt doc docx xls xlsx ppt pptx rtf csv epub tex)
PICTURES=(jpg jpeg png webp gif bmp svg tiff ico)
COMPRESS=(zip rar 7z tar gz bz2 xz zst lz lzma z tar.gz tar.bz2 tar.xz tar.zst tgz tbz2 txz iso cab rpm deb pkg)
AUDIOS=(mp3 wav flac ogg m4a aac wma aiff alac opus amr m4r midi mid ac3 dts mka ra)
VIDEOS=(mp4 mkv avi mov webm flv wmv m4v 3gp ts m2ts vob ogv f4v srt sub)
SOFTWARE=(AppImage deb rpm run flatpak snap pkg bin msi exe pkg.tar.zst tar.zst)
CODE=(sh py cpp c h js ts html css json yml yaml xml sql lua rb php java rs go bash zsh)
DISK=(iso img dmg vhd vhdx qcow2 cue bin)

# DOCUMENTS
for ext in "${DOCUMENTS[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Documents
        mv -n *."$ext"* Documents/ 2>/dev/null
    fi
done

# PICTURES
for ext in "${PICTURES[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Pictures
        mv -n *."$ext"* Pictures/ 2>/dev/null
    fi
done

# COMPRESS
for ext in "${COMPRESS[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Compress
        mv -n *."$ext"* Compress/ 2>/dev/null
    fi
done

# AUDIOS 
for ext in "${AUDIOS[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Audios
        mv -n *."$ext"* Audios/ 2>/dev/null
    fi
done

# VIDEOS
for ext in "${VIDEOS[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Videos
        mv -n *."$ext"* Videos/ 2>/dev/null
    fi
done

# SOFTWARE 
for ext in "${SOFTWARE[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Software
        mv -n *."$ext"* Software/ 2>/dev/null
    fi
done

# CODE
for ext in "${CODE[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Code
        mv -n *."$ext"* Code/ 2>/dev/null
    fi
done

# DISK
for ext in "${DISK[@]}"; do
    if compgen -G *."$ext"* > /dev/null; then
        mkdir -p Disks
        mv -n *."$ext"* Disks/ 2>/dev/null
    fi
done

# OTHER
for file in *; do
    if [ -f "$file" ]; then
        mkdir -p Other
        mv -n "$file" Other/ 2>/dev/null
    fi
done

shopt -u nocaseglob
