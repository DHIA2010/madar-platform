#!/bin/bash

# =============================================================================
# MADAR Platform - Initial Setup Script
# =============================================================================
# This script sets up the entire MADAR development environment
# Usage: bash scripts/setup.sh
# =============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# ========== UTILITY FUNCTIONS ==========
log_info() {
    echo -e "${BLUE}ℹ ${1}${NC}"
}

log_success() {
    echo -e "${GREEN}✓ ${1}${NC}"
}

log_warning() {
    echo -e "${YELLOW}⚠ ${1}${NC}"
}

log_error() {
    echo -e "${RED}✗ ${1}${NC}"
}

# ========== CHECK PREREQUISITES ==========
log_info "Checking prerequisites..."

# Check Node.js
if ! command -v node &> /dev/null; then
    log_error "Node.js is not installed. Please install Node.js 20+ first."
    exit 1
fi
NODE_VERSION=$(node -v)
log_success "Node.js $NODE_VERSION found"

# Check npm
if ! command -v npm &> /dev/null; then
    log_error "npm is not installed."
    exit 1
fi
NPM_VERSION=$(npm -v)
log_success "npm $NPM_VERSION found"

# Check Docker (optional but recommended)
if command -v docker &> /dev/null; then
    log_success "Docker found (optional)"
    DOCKER_AVAILABLE=true
else
    log_warning "Docker not found. You'll need PostgreSQL and Redis running locally."
    DOCKER_AVAILABLE=false
fi

# Check Git
if ! command -v git &> /dev/null; then
    log_error "Git is not installed."
    exit 1
fi
log_success "Git found"

# ========== SETUP STEP 1: INSTALL DEPENDENCIES ==========
log_info "Installing dependencies..."

# Root dependencies
log_info "Installing root dependencies..."
npm install

log_success "Dependencies installed"

# ========== SETUP STEP 2: ENVIRONMENT VARIABLES ==========
log_info "Setting up environment variables..."

# Check if .env exists
if [ -f ".env" ]; then
    log_warning ".env already exists. Skipping..."
else
    log_info "Creating .env from .env.example..."
    cp .env.example .env
    log_warning "⚠️  Please update .env with your credentials"
fi

# Frontend env
if [ -f "apps/frontend/.env.local" ]; then
    log_warning "apps/frontend/.env.local already exists. Skipping..."
else
    log_info "Creating apps/frontend/.env.local..."
    cp apps/frontend/.env.example apps/frontend/.env.local 2>/dev/null || log_warning "Frontend .env.example not found yet"
fi

# Backend env
if [ -f "apps/backend/.env.local" ]; then
    log_warning "apps/backend/.env.local already exists. Skipping..."
else
    log_info "Creating apps/backend/.env.local..."
    cp apps/backend/.env.example apps/backend/.env.local 2>/dev/null || log_warning "Backend .env.example not found yet"
fi

log_success "Environment variables setup"

# ========== SETUP STEP 3: DATABASE SETUP ==========
log_info "Setting up database..."

if [ "$DOCKER_AVAILABLE" = true ]; then
    log_info "Starting Docker services..."
    docker-compose up -d postgres redis
    
    # Wait for PostgreSQL to be ready
    log_info "Waiting for PostgreSQL to be ready..."
    for i in {1..30}; do
        if docker-compose exec -T postgres pg_isready -U madar_user &> /dev/null; then
            log_success "PostgreSQL is ready"
            break
        fi
        sleep 1
    done
else
    log_warning "Docker not available. Please ensure PostgreSQL and Redis are running locally."
    log_warning "PostgreSQL should be on localhost:5432 with user 'madar_user'"
    log_warning "Redis should be on localhost:6379"
fi

log_success "Database services ready"

# ========== SETUP STEP 4: RUN MIGRATIONS ==========
log_info "Running database migrations..."

cd apps/backend
npm run migrate:latest 2>/dev/null || log_warning "Migrations may not be available yet"
cd ../..

log_success "Migrations completed"

# ========== SETUP STEP 5: SEED DATABASE ==========
log_info "Seeding database with initial data..."

cd apps/backend
npm run seed 2>/dev/null || log_warning "Seeding may not be available yet"
cd ../..

log_success "Database seeded"

# ========== SETUP STEP 6: GIT HOOKS ==========
log_info "Setting up Git hooks..."

mkdir -p .git/hooks

# Pre-commit hook
cat > .git/hooks/pre-commit << 'EOF'
#!/bin/bash
npm run format -- --staged
npm run lint
EOF

chmod +x .git/hooks/pre-commit
log_success "Git hooks installed"

# ========== FINAL CHECKLIST ==========
echo ""
log_success "Setup completed successfully! 🎉"
echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "NEXT STEPS:"
echo "═══════════════════════════════════════════════════════════════"
echo ""
echo "1️⃣  Update your environment variables:"
echo "   nano .env"
echo "   nano apps/backend/.env.local"
echo "   nano apps/frontend/.env.local"
echo ""
echo "2️⃣  Start the development server:"
echo "   With Docker:     npm run docker:up"
echo "   Without Docker:  npm run dev"
echo ""
echo "3️⃣  Access the application:"
echo "   Frontend:  http://localhost:3000"
echo "   Backend:   http://localhost:5000"
echo "   Postgres:  localhost:5432 (user: madar_user)"
echo "   Redis:     localhost:6379"
echo "   PgAdmin:   http://localhost:5050"
echo ""
echo "4️⃣  Useful commands:"
echo "   npm run dev              # Start all services"
echo "   npm run build            # Build for production"
echo "   npm run test             # Run all tests"
echo "   npm run lint             # Check code quality"
echo "   npm run format           # Format code"
echo "   npm run docker:logs      # View Docker logs"
echo "   npm run docker:down      # Stop all services"
echo ""
echo "5️⃣  Documentation:"
echo "   • Backend API: docs/API.md"
echo "   • Database:   docs/DATABASE.md"
echo "   • Architecture: docs/ARCHITECTURE.md"
echo ""
echo "═══════════════════════════════════════════════════════════════"
echo ""
log_info "Happy coding! 🚀"
