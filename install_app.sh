#!/bin/bash

# Install RAMUS.app to Applications folder

APP_NAME="RAMUS.app"
APPLICATIONS_DIR="/Applications"
CURRENT_DIR="$(pwd)"

echo "Installing RAMUS to Applications folder..."

# Check if the app exists
if [ ! -d "$CURRENT_DIR/$APP_NAME" ]; then
    echo "Error: $APP_NAME not found in current directory"
    exit 1
fi

# Remove existing installation if it exists
if [ -d "$APPLICATIONS_DIR/$APP_NAME" ]; then
    echo "Removing existing installation..."
    rm -rf "$APPLICATIONS_DIR/$APP_NAME"
fi

# Copy the app to Applications
echo "Copying $APP_NAME to $APPLICATIONS_DIR..."
cp -R "$CURRENT_DIR/$APP_NAME" "$APPLICATIONS_DIR/"

# Set proper permissions
chmod -R 755 "$APPLICATIONS_DIR/$APP_NAME"

echo "Installation complete!"
echo "You can now find RAMUS in your Applications folder and launch it from there."
echo ""
echo "Note: The app will still need to be in the project directory to work properly."
echo "Consider creating a symlink or copying the entire project to a permanent location."
