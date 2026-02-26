#!/bin/bash

# AI Infrastructure Monitoring System - Vercel Deployment Script
# This script automates the Vercel deployment process

set -e

echo "🚀 Starting Vercel Deployment..."
echo ""

# Check if Vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "⚠️  Vercel CLI not found. Installing..."
    npm install -g vercel
fi

# Check if user is logged in
if ! vercel whoami &> /dev/null; then
    echo "🔐 Please login to Vercel..."
    vercel login
fi

echo "📦 Installing frontend dependencies..."
cd frontend
npm install

echo ""
echo "🏗️  Building frontend..."
npm run build

echo ""
echo "🌐 Deploying to Vercel..."
cd ..
vercel --prod

echo ""
echo "✅ Deployment complete!"
echo ""
echo "⚠️  Important: Don't forget to set environment variables in Vercel Dashboard:"
echo "   1. Go to your project settings"
echo "   2. Navigate to Environment Variables"
echo "   3. Add: OPENAI_API_KEY"
echo "   4. Add: DATABASE_URL (if using external database)"
echo ""
echo "📝 Note: Vercel has limitations for WebSocket and background workers."
echo "   Consider deploying backend separately on Railway or a VPS."
echo ""
