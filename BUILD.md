# Building the LTspice Syntax Highlighter Extension

## Prerequisites

1. **Node.js** (version 14 or higher)
   - Download from: https://nodejs.org/
   - Verify installation: `node --version`

2. **npm** (comes with Node.js)
   - Verify installation: `npm --version`

3. **Visual Studio Code Extension Manager (@vscode/vsce)**
   - Install globally: `npm install -g @vscode/vsce`

## Build Steps

### 1. Install @vscode/vsce (if not already installed)
```bash
npm install -g @vscode/vsce
```

### 2. Package the Extension
Navigate to your extension directory and run:
```bash
vsce package
```

This will create a `.vsix` file (e.g., `ltspice-syntax-1.0.0.vsix`)

### 3. Install the Extension Locally

**Option A: Via VS Code Command Palette**
1. Open VS Code
2. Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
3. Type "Extensions: Install from VSIX..."
4. Select your `.vsix` file

**Option B: Via Command Line**
```bash
code --install-extension ltspice-syntax-1.0.0.vsix
```

### 4. Test the Extension

1. **Create test files** with these extensions:
   - `test.asc` (schematic)
   - `test.lib` (library)
   - `test.asy` (symbol)
   - `test.sub` (subcircuit)

2. **Verify syntax highlighting** works with different themes:
   - Dark+ (default dark)
   - Light+ (default light)
   - Gruvbox
   - Material Theme
   - Any other installed theme

## Development Mode Testing

### Option 1: Extension Development Host
1. Open the extension folder in VS Code
2. Press `F5` to launch Extension Development Host
3. Create test files in the new window
4. Verify highlighting works

### Option 2: Manual Installation
1. Copy the extension folder to:
   - **Windows**: `%USERPROFILE%\.vscode\extensions\`
   - **macOS**: `~/.vscode/extensions/`
   - **Linux**: `~/.vscode/extensions/`
2. Restart VS Code
3. Test with your LTspice files

## Publishing (Optional)

### To Visual Studio Code Marketplace
1. Create a publisher account at: https://marketplace.visualstudio.com/
2. Get a Personal Access Token from Azure DevOps
3. Login: `vsce login <publisher-name>`
4. Publish: `vsce publish`

### To GitHub Releases
1. Upload the `.vsix` file to your GitHub repository releases
2. Users can download and install manually

## Troubleshooting

### Common Issues

**"vsce: command not found"**
- Install @vscode/vsce globally: `npm install -g @vscode/vsce`
- Restart your terminal

**"Publisher name missing"**
- Update `package.json` with your publisher name
- Or use: `vsce package --allow-missing-repository`

**"Repository field missing"**
- Add repository field to `package.json`:
```json
"repository": {
  "type": "git",
  "url": "https://github.com/yourusername/ltspice-syntax.git"
}
```

### Validation
Before packaging, validate your extension:
```bash
vsce ls
```

This shows all files that will be included in the package.