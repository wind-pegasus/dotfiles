#!/usr/bin/env zsh

set -eo pipefail

DIR="$HOME/Pictures/Wallhaven"
API_KEY="${WALLHAVEN_API_KEY:?Set WALLHAVEN_API_KEY first}"
mkdir -p "$DIR"

URL="https://wallhaven.cc/api/v1/search?sorting=random&purity=100&categories=100&atleast=1920x1080&q="
IMG_URL=$(curl -s -H "X-API-Key: $API_KEY" "$URL"| jq -r '.data[0].path // empty')

if [[ -z "$IMG_URL" ]]; then
    echo "No image found" >&2
    exit 1
fi

FILE="$DIR/${IMG_URL:t}"
curl -sf -o "$FILE" "$IMG_URL"
echo "$FILE"
matugen image $FILE -m dark
cp $FILE $HOME/.config/sway/wallpaper

echo "Save the wallpaper to the disk? type 'yes' or 'no'"
read "var?Your choice: "

case $var in
    yes)
	echo "File saved at $FILE"
	;;
    no)
	rm $FILE
	;;
    *)
	echo "BTW,I saved it anyway for you at $FILE"
	;;
    esac
