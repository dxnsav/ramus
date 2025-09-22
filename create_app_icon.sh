#!/bin/bash

# Create a simple icon for RAMUS app
# This script creates a basic icon using ImageMagick if available

ICON_DIR="RAMUS.app/Contents/Resources"
ICON_FILE="$ICON_DIR/icon.icns"

# Create Resources directory if it doesn't exist
mkdir -p "$ICON_DIR"

# Check if ImageMagick is available (try modern 'magick' first, then legacy 'convert')
if command -v magick &> /dev/null; then
    MAGICK_CMD="magick"
elif command -v convert &> /dev/null; then
    MAGICK_CMD="convert"
    echo "Using legacy ImageMagick 'convert' command..."
else
    MAGICK_CMD=""
fi

if [ -n "$MAGICK_CMD" ]; then
    echo "Creating icon with ImageMagick..."
    
    # Create a simple icon (256x256 with text "R")
    $MAGICK_CMD -size 256x256 xc:blue \
            -fill white \
            -font Arial-Bold \
            -pointsize 180 \
            -gravity center \
            -annotate +0+0 "R" \
            "$ICON_DIR/icon.png"
    
    # Convert to icns format
    if command -v iconutil &> /dev/null; then
        # Create iconset directory
        mkdir -p "$ICON_DIR/icon.iconset"
        
        # Generate different sizes
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 16x16 "$ICON_DIR/icon.iconset/icon_16x16.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 32x32 "$ICON_DIR/icon.iconset/icon_16x16@2x.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 32x32 "$ICON_DIR/icon.iconset/icon_32x32.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 64x64 "$ICON_DIR/icon.iconset/icon_32x32@2x.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 128x128 "$ICON_DIR/icon.iconset/icon_128x128.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 256x256 "$ICON_DIR/icon.iconset/icon_128x128@2x.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 256x256 "$ICON_DIR/icon.iconset/icon_256x256.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 512x512 "$ICON_DIR/icon.iconset/icon_256x256@2x.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 512x512 "$ICON_DIR/icon.iconset/icon_512x512.png"
        $MAGICK_CMD "$ICON_DIR/icon.png" -resize 1024x1024 "$ICON_DIR/icon.iconset/icon_512x512@2x.png"
        
        # Create icns file
        iconutil -c icns "$ICON_DIR/icon.iconset" -o "$ICON_FILE"
        
        # Clean up
        rm -rf "$ICON_DIR/icon.iconset"
        rm "$ICON_DIR/icon.png"
        
        echo "Icon created successfully: $ICON_FILE"
    else
        echo "iconutil not found. Keeping PNG icon: $ICON_DIR/icon.png"
    fi
else
    echo "ImageMagick not found. Creating a simple text file as placeholder."
    echo "R" > "$ICON_DIR/icon.txt"
    echo "To create a proper icon, install ImageMagick: brew install imagemagick"
fi
