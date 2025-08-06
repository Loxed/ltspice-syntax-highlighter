# Change Log

All notable changes to the "ltspice-syntax" extension will be documented in this file.

## [1.0.0] - 2024-01-01

### Added
- Complete syntax highlighting for LTspice schematic files (.asc)
- Syntax highlighting for LTspice library files (.lib)
- Syntax highlighting for LTspice symbol files (.asy)
- Syntax highlighting for LTspice subcircuit files (.sub)
- Theme compatibility with all VS Code themes
- Smart recognition of SPICE directives and commands
- Highlighting for components, parameters, and attributes
- Support for comments (semicolon and asterisk styles)
- Proper numeric value and coordinate highlighting
- String literal support with escape sequences

### Features
- **Schematic Files (.asc)**: Highlights VERSION, SHEET, WIRE, FLAG, SYMBOL, SYMATTR, WINDOW, TEXT directives
- **Library Files (.lib)**: Highlights .MODEL, .SUBCKT, .ENDS, .PARAM, .INCLUDE directives and SPICE parameters
- **Symbol Files (.asy)**: Highlights drawing commands (LINE, RECTANGLE, CIRCLE, ARC), PIN definitions, and attributes
- **Subcircuit Files (.sub)**: Highlights component declarations and model calls

### Technical Details
- Uses semantic token scopes for maximum theme compatibility
- Supports case-insensitive matching for SPICE keywords
- Proper bracket matching and auto-closing pairs
- Smart indentation rules for subcircuit definitions
- Word pattern optimized for SPICE syntax

## [Unreleased]
- Future enhancements and bug fixes will be listed here