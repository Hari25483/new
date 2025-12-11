#!/bin/bash

# Build script for deploying ATS Resume Tracker to Vercel
# This script builds both backend and frontend components

set -e  # Exit on any error

echo "🚀 Starting ATS Resume Tracker build process..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[BUILD]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Get the current directory
PROJECT_ROOT=$(pwd)

# ============================================
# 1. BUILD BACKEND
# ============================================
print_status "Building backend..."

cd "$PROJECT_ROOT/backend"

# Install dependencies
print_status "Installing backend dependencies..."
npm ci --production=false

# Generate Prisma Client
print_status "Generating Prisma Client..."
npx prisma generate

# Build TypeScript
print_status "Compiling TypeScript..."
npm run build

# Ensure uploads directory exists in dist
mkdir -p dist/uploads

print_success "Backend build completed!"

# ============================================
# 2. BUILD FRONTEND
# ============================================
print_status "Building frontend..."

cd "$PROJECT_ROOT/frontend"

# Install dependencies
print_status "Installing frontend dependencies..."
npm ci --production=false

# Build with Vite
print_status "Building frontend with Vite..."
npm run build

print_success "Frontend build completed!"

# ============================================
# 3. DEPLOYMENT SUMMARY
# ============================================
cd "$PROJECT_ROOT"

echo ""
echo "=========================================="
echo "✅ BUILD COMPLETED SUCCESSFULLY"
echo "=========================================="
echo ""
echo "📦 Built artifacts:"
echo "  • Backend: ./backend/dist/"
echo "  • Frontend: ./frontend/dist/"
echo ""
echo "🔧 Next steps for Vercel deployment:"
echo ""
echo "1. Backend API deployment:"
echo "   cd backend"
echo "   vercel --prod"
echo ""
echo "2. Frontend deployment:"
echo "   cd frontend"
echo "   vercel --prod"
echo ""
echo "3. Update frontend API endpoint:"
echo "   Set VITE_API_URL environment variable in Vercel"
echo "   to point to your backend deployment URL"
echo ""
echo "4. Set backend environment variables in Vercel:"
echo "   • GEMINI_API_KEY"
echo "   • DATABASE_URL (for production database)"
echo "   • PORT (optional, defaults to 3001)"
echo ""
echo "=========================================="
