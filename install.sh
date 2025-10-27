#!/bin/bash

# Claude Memory System - Installation Script
# Copies the memory system to your project

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔═══════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Claude Memory System - Installation          ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════╝${NC}"
echo ""

# Get target directory
if [ -z "$1" ]; then
    echo -e "${YELLOW}Usage: ./install.sh /path/to/your/project${NC}"
    echo ""
    echo "Example:"
    echo "  ./install.sh ~/projects/my-app"
    echo ""
    exit 1
fi

TARGET_DIR="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Verify target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "${RED}✗ Error: Directory not found: $TARGET_DIR${NC}"
    exit 1
fi

# Check if .claude already exists
if [ -d "$TARGET_DIR/.claude" ]; then
    echo -e "${YELLOW}⚠ Warning: .claude directory already exists in target${NC}"
    read -p "Overwrite? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${RED}Installation cancelled${NC}"
        exit 1
    fi
    rm -rf "$TARGET_DIR/.claude"
fi

echo -e "${BLUE}Installing to: $TARGET_DIR${NC}"
echo ""

# Copy .claude directory
echo -e "${GREEN}→${NC} Copying .claude/ directory..."
cp -r "$SCRIPT_DIR/.claude" "$TARGET_DIR/"

# Copy CLAUDE.md if it doesn't exist
if [ ! -f "$TARGET_DIR/CLAUDE.md" ]; then
    echo -e "${GREEN}→${NC} Copying CLAUDE.md template..."
    cp "$SCRIPT_DIR/CLAUDE.md" "$TARGET_DIR/"
else
    echo -e "${YELLOW}→${NC} CLAUDE.md already exists, skipping..."
fi

# Make scripts executable
echo -e "${GREEN}→${NC} Making scripts executable..."
chmod +x "$TARGET_DIR/.claude/scripts/memory-checkpoint"

# Create NOW.md from template
echo -e "${GREEN}→${NC} Creating NOW.md from template..."
CURRENT_DATE=$(date '+%Y-%m-%d')
cp "$TARGET_DIR/.claude/templates/session.template.md" "$TARGET_DIR/.claude/NOW.md"
sed -i.bak "s/\[YYYY-MM-DD\]/$CURRENT_DATE/g" "$TARGET_DIR/.claude/NOW.md"
sed -i.bak "s/\[What are you trying to accomplish today?\]/Initial setup - configuring Claude Memory System/g" "$TARGET_DIR/.claude/NOW.md"
rm "$TARGET_DIR/.claude/NOW.md.bak"

# Create archive directory
echo -e "${GREEN}→${NC} Creating archive directory..."
mkdir -p "$TARGET_DIR/.claude/archive"

echo ""
echo -e "${GREEN}✓ Installation complete!${NC}"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo ""
echo "1. Navigate to your project:"
echo -e "   ${YELLOW}cd $TARGET_DIR${NC}"
echo ""
echo "2. Edit .claude/NOW.md with your session goal:"
echo -e "   ${YELLOW}nano .claude/NOW.md${NC}"
echo ""
echo "3. Customize CLAUDE.md with your project details:"
echo -e "   ${YELLOW}nano CLAUDE.md${NC}"
echo ""
echo "4. Start Claude Code and say:"
echo -e "   ${YELLOW}\"Read .claude/NOW.md and tell me what we're working on\"${NC}"
echo ""
echo -e "${BLUE}Optional:${NC}"
echo ""
echo "• View the README for detailed usage:"
echo -e "  ${YELLOW}cat $(dirname $SCRIPT_DIR)/README.md | less${NC}"
echo ""
echo "• View prompt templates:"
echo -e "  ${YELLOW}cat .claude/prompts.md${NC}"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
