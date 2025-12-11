#!/bin/bash

# Environment Setup Helper for Vercel Deployment
# This script helps you set up environment variables for Vercel

echo "🔧 Vercel Environment Variables Setup"
echo "======================================"
echo ""

# Check if vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI not found!"
    echo "Please install it: npm install -g vercel"
    exit 1
fi

echo "Choose project to configure:"
echo "1) Backend"
echo "2) Frontend"
echo "3) Both"
echo ""
read -p "Enter your choice (1-3): " choice

setup_backend_env() {
    echo ""
    echo "📦 Setting up Backend Environment Variables"
    echo "-------------------------------------------"
    cd backend
    
    echo ""
    echo "Setting GEMINI_API_KEY..."
    read -p "Enter your Gemini API Key: " gemini_key
    echo "$gemini_key" | vercel env add GEMINI_API_KEY production
    
    echo ""
    echo "Setting DATABASE_URL..."
    echo "For production, use PostgreSQL (e.g., from Vercel Postgres, Supabase, or Neon)"
    read -p "Enter your DATABASE_URL: " db_url
    echo "$db_url" | vercel env add DATABASE_URL production
    
    echo ""
    echo "✅ Backend environment variables set!"
    
    cd ..
}

setup_frontend_env() {
    echo ""
    echo "🎨 Setting up Frontend Environment Variables"
    echo "--------------------------------------------"
    cd frontend
    
    echo ""
    echo "Setting VITE_API_URL..."
    echo "This should be your deployed backend URL"
    echo "Example: https://your-backend.vercel.app/api"
    read -p "Enter your backend API URL: " api_url
    echo "$api_url" | vercel env add VITE_API_URL production
    
    echo ""
    echo "✅ Frontend environment variables set!"
    
    cd ..
}

case $choice in
    1)
        setup_backend_env
        ;;
    2)
        setup_frontend_env
        ;;
    3)
        setup_backend_env
        setup_frontend_env
        ;;
    *)
        echo "Invalid choice!"
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "✨ Environment setup complete!"
echo "=========================================="
echo ""
echo "You can now deploy your project using:"
echo "  ./deploy.sh"
echo ""
