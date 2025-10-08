#!/bin/bash

# Quick Setup - Just install dependencies and fix TypeScript errors
# For full setup with database, use ./setup.sh

echo "🚀 Quick Setup - Installing dependencies..."
echo ""

npm install

echo ""
echo "✅ Dependencies installed!"
echo ""
echo "TypeScript errors should now be resolved."
echo ""
echo "Next steps:"
echo "1. Create .env file: cp .env.example .env"
echo "2. Add your database URL to .env"
echo "3. Run full setup: ./setup.sh"
echo ""
echo "Or start coding right away - the app is ready!"
