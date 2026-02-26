#!/bin/bash

# AI Infrastructure Monitoring System - Railway Deployment Script
# This script automates the Railway deployment process

set -e

echo "🚀 Starting Railway Deployment..."
echo ""

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null; then
    echo "⚠️  Railway CLI not found. Installing..."
    npm install -g @railway/cli
fi

# Check if user is logged in
if ! railway whoami &> /dev/null; then
    echo "🔐 Please login to Railway..."
    railway login
fi

echo "📋 Initializing Railway project..."
railway init

echo ""
echo "🗄️  Adding PostgreSQL database..."
railway add --database postgres

echo ""
echo "🔴 Adding Redis..."
railway add --database redis

echo ""
echo "⚙️  Setting environment variables..."
read -p "Enter your OpenAI API Key: " OPENAI_KEY
railway variables set OPENAI_API_KEY="$OPENAI_KEY"

echo ""
echo "🚂 Deploying backend..."
cd backend
railway up

echo ""
echo "🎨 Deploying frontend..."
cd ../frontend
npm install
railway up

echo ""
echo "✅ Deployment complete!"
echo ""
echo "📍 Your application is now live on Railway!"
echo "   Run 'railway open' to view your deployment"
echo ""
echo "🔧 Useful commands:"
echo "   railway logs        - View logs"
echo "   railway status      - Check deployment status"
echo "   railway open        - Open in browser"
echo "   railway variables   - Manage environment variables"
echo ""
