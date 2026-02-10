#!/bin/bash

# Project Initialization Script (Unix/Mac)
# Run this at the start of each development session
#
# Based on: https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents

echo "=== Starting Development Environment ==="
echo ""

# Check if we're in the right directory
if [ ! -f "CLAUDE.md" ]; then
    echo "ERROR: CLAUDE.md not found. Are you in the project root?"
    exit 1
fi

# Install dependencies (uncomment and modify for your tech stack)
# if [ ! -d "node_modules" ]; then
#     echo "Installing dependencies..."
#     npm install
# fi

# Start development server (uncomment and modify for your tech stack)
# echo "Starting dev server..."
# npm run dev &
# sleep 5

# Verify build (uncomment and modify for your tech stack)
# echo "Verifying build..."
# npx tsc --noEmit && echo "Build: OK" || echo "WARNING: Build has errors"

echo ""
echo "=== Environment Ready ==="
echo ""
echo "Next steps:"
echo "  1. Read claude-progress.txt for current state"
echo "  2. Read features.json for next feature to implement"
echo "  3. Begin work on ONE feature"
echo ""
