#!/usr/bin/env bash
#
# organize-downloads.sh - Organize files in a Downloads folder by type
#
# Usage:
#   ./organize-downloads.sh [DIRECTORY]
#
# If no directory is given, defaults to ~/Downloads.
# Files are sorted into subdirectories based on their extension.
# A log of all moves is printed to stdout.

set -euo pipefail

TARGET_DIR="${1:-$HOME/Downloads}"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory '$TARGET_DIR' does not exist." >&2
    exit 1
fi

# Map extensions to category folders
get_category() {
    local ext="${1,,}" # lowercase
    case "$ext" in
        jpg|jpeg|png|gif|bmp|svg|webp|ico|tiff|tif|heic|heif|raw|psd|ai)
            echo "Images" ;;
        mp4|mkv|avi|mov|wmv|flv|webm|m4v|mpg|mpeg|3gp)
            echo "Videos" ;;
        mp3|wav|flac|aac|ogg|wma|m4a|opus|aiff)
            echo "Music" ;;
        pdf|doc|docx|xls|xlsx|ppt|pptx|odt|ods|odp|txt|rtf|csv|epub|mobi)
            echo "Documents" ;;
        zip|tar|gz|bz2|xz|7z|rar|tgz|zst|lz4|cab)
            echo "Archives" ;;
        exe|msi|dmg|pkg|deb|rpm|appimage|snap|flatpak)
            echo "Installers" ;;
        iso|img|vmdk|vdi|qcow2)
            echo "DiskImages" ;;
        py|js|ts|sh|bash|rb|go|rs|c|cpp|h|hpp|java|kt|swift|cs|php|pl|lua|r|m|sql|html|css|scss|less|xml|json|yaml|yml|toml|ini|cfg|conf|md|rst|tex|ipynb)
            echo "Code" ;;
        ttf|otf|woff|woff2|eot)
            echo "Fonts" ;;
        torrent|metalink)
            echo "Torrents" ;;
        *)
            echo "Other" ;;
    esac
}

moved=0

# Process only regular files in the top level of the target directory
for filepath in "$TARGET_DIR"/*; do
    [ -f "$filepath" ] || continue

    filename="$(basename "$filepath")"

    # Skip hidden files and this script itself
    [[ "$filename" == .* ]] && continue

    # Extract extension (empty if no dot)
    if [[ "$filename" == *.* ]]; then
        ext="${filename##*.}"
    else
        ext=""
    fi

    category="$(get_category "$ext")"
    dest_dir="$TARGET_DIR/$category"

    # Create category directory if needed
    mkdir -p "$dest_dir"

    # Handle name collisions by appending a number
    dest_path="$dest_dir/$filename"
    if [ -e "$dest_path" ]; then
        base="${filename%.*}"
        suffix="${filename##*.}"
        counter=1
        while [ -e "$dest_dir/${base}_${counter}.${suffix}" ]; do
            counter=$((counter + 1))
        done
        dest_path="$dest_dir/${base}_${counter}.${suffix}"
    fi

    mv "$filepath" "$dest_path"
    echo "  $filename -> $category/"
    moved=$((moved + 1))
done

echo ""
echo "Done. Moved $moved file(s) in '$TARGET_DIR'."
