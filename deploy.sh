#!/bin/bash

# Quick deployment script for Vercel
# This script guides you through deploying both backend and frontend

set -e

echo "🚀 ATS Resume Tracker - Vercel Deployment Helper"
echo "================================================"
echo ""

# Check if vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI not found!"
    echo ""
    echo "Please install it first:"
    echo "  npm install -g vercel"
    echo ""
    exit 1
fi

echo "✅ Vercel CLI found"
echo ""

# Function to deploy backend
deploy_backend() {
    echo "📦 Deploying Backend..."
    echo "----------------------"
    cd backend
    
    echo ""
    echo "⚠️  IMPORTANT: Make sure you've set these environment variables in Vercel:"
    echo "  - GEMINI_API_KEY"
    echo "  - DATABASE_URL (PostgreSQL recommended for production)"
    echo ""
    read -p "Press Enter to continue with backend deployment..."
    
    vercel --prod
    
    echo ""
    echo "✅ Backend deployed!"
    echo "📝 Note your backend URL for the next step"
    echo ""
    
    cd ..
}

# Function to deploy frontend
deploy_frontend() {
    echo "🎨 Deploying Frontend..."
    echo "----------------------"
    cd frontend
    
    echo ""
    echo "⚠️  IMPORTANT: Set the VITE_API_URL environment variable:"
    echo "  This should be your backend URL from the previous step"
    echo "  Example: https://your-backend.vercel.app/api"
    echo ""
    read -p "Press Enter to continue with frontend deployment..."
    
    vercel --prod
    
    echo ""
    echo "✅ Frontend deployed!"
    echo ""
    
    cd ..
}

# Main menu
echo "What would you like to deploy?"
echo "1) Both backend and frontend"
echo "2) Backend only"
echo "3) Frontend only"
echo "4) Exit"
echo ""
read -p "Enter your choice (1-4): " choice

case $choice in
    1)
        deploy_backend
        deploy_frontend
        ;;
    2)
        deploy_backend
        ;;
    3)
        deploy_frontend
        ;;
    4)
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid choice!"
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "✨ Deployment Complete!"
echo "=========================================="
echo ""
echo "📋 Post-deployment checklist:"
echo "  □ Test resume upload functionality"
echo "  □ Verify API connectivity"
echo "  □ Check database connection"
echo "  □ Monitor Vercel logs for errors"
echo ""
echo "📚 For detailed instructions, see DEPLOYMENT.md"
echo ""
