#!/bin/bash

echo "Building LTspice Syntax Highlighter Extension..."
echo

# Check if vsce is installed
if ! command -v vsce &> /dev/null; then
    echo "Installing @vscode/vsce..."
    npm install -g @vscode/vsce
    if [ $? -ne 0 ]; then
        echo "Failed to install @vscode/vsce. Please check your Node.js installation."
        exit 1
    fi
fi

# Package the extension
echo "Packaging extension..."
vsce package --allow-missing-repository

if [ $? -eq 0 ]; then
    echo
    echo "✓ Extension packaged successfully!"
    echo
    echo "To install:"
    echo "1. Open VS Code"
    echo "2. Press Ctrl+Shift+P (or Cmd+Shift+P on Mac)"
    echo "3. Type 'Extensions: Install from VSIX...'"
    echo "4. Select the .vsix file created in this directory"
    echo
else
    echo
    echo "✗ Failed to package extension"
    echo
fi