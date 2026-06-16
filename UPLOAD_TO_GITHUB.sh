#!/bin/bash

# ═══════════════════════════════════════════════════════════════════════════
# MADAR Platform - GitHub Upload Script
# ═══════════════════════════════════════════════════════════════════════════
# هذا السكريبت يرفع المشروع على GitHub بشكل آمن وتلقائي
# ═══════════════════════════════════════════════════════════════════════════

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Functions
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

# ═══════════════════════════════════════════════════════════════════════════
# STEP 1: Check Prerequisites
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}  MADAR Platform - GitHub Upload${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════════${NC}\n"

# Check Git
if ! command -v git &> /dev/null; then
    log_error "Git is not installed. Please install Git first."
    exit 1
fi
log_success "Git found"

# Check GitHub CLI (optional)
if command -v gh &> /dev/null; then
    log_success "GitHub CLI found (will use it)"
    USE_GH=true
else
    log_warning "GitHub CLI not found. Will use git remote (still works fine)"
    USE_GH=false
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 2: Get User Input
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}Step 1: GitHub Information${NC}"
echo "─────────────────────────────────────────────────────────────"

read -p "GitHub Username: " GITHUB_USERNAME
read -p "Repository Name (default: madar-platform): " REPO_NAME
REPO_NAME=${REPO_NAME:-madar-platform}

read -p "GitHub Token (from https://github.com/settings/tokens/new): " GITHUB_TOKEN

# Validate inputs
if [ -z "$GITHUB_USERNAME" ] || [ -z "$GITHUB_TOKEN" ]; then
    log_error "Username and token are required!"
    exit 1
fi

REPO_URL="https://${GITHUB_USERNAME}:${GITHUB_TOKEN}@github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"
REPO_DISPLAY_URL="https://github.com/${GITHUB_USERNAME}/${REPO_NAME}"

log_success "GitHub details configured"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 3: Initialize Git
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}Step 2: Initialize Git Repository${NC}"
echo "─────────────────────────────────────────────────────────────"

# Check if git is already initialized
if [ -d ".git" ]; then
    log_warning "Git repository already exists"
    read -p "Reinitialize? (y/n): " REINIT
    if [ "$REINIT" = "y" ]; then
        rm -rf .git
        log_success "Git repo removed"
    fi
fi

# Initialize if not exists
if [ ! -d ".git" ]; then
    git init
    log_success "Git repository initialized"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 4: Configure Git User (if needed)
# ═══════════════════════════════════════════════════════════════════════════

CURRENT_GIT_USER=$(git config user.email)
if [ -z "$CURRENT_GIT_USER" ]; then
    log_warning "Git user not configured"
    read -p "Git Email: " GIT_EMAIL
    read -p "Git Name: " GIT_NAME
    
    git config user.email "$GIT_EMAIL"
    git config user.name "$GIT_NAME"
    
    log_success "Git user configured"
else
    log_success "Git user already configured: $(git config user.email)"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 5: Add Files
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}Step 3: Add Files${NC}"
echo "─────────────────────────────────────────────────────────────"

# Count files
FILE_COUNT=$(git add . && git diff-index --cached --quiet HEAD || echo "$(git diff-index --cached --name-only HEAD | wc -l) files")

git add .
log_success "Files staged (adding all files)"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 6: Initial Commit
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}Step 4: Create Initial Commit${NC}"
echo "─────────────────────────────────────────────────────────────"

COMMIT_MESSAGE="chore: initial MADAR platform setup

- Complete project structure (monorepo)
- Comprehensive documentation
- CI/CD pipeline configuration
- Docker setup for local development
- Git workflow and contributing guidelines
- Architecture documentation
- Setup automation scripts

Ready for Phase 1 development!"

git commit -m "$COMMIT_MESSAGE"
log_success "Initial commit created"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 7: Create Repository on GitHub
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}Step 5: Create Repository on GitHub${NC}"
echo "─────────────────────────────────────────────────────────────"

if [ "$USE_GH" = true ]; then
    log_info "Using GitHub CLI to create repository..."
    
    if gh repo create "$REPO_NAME" --public --source=. --remote=origin --push 2>/dev/null; then
        log_success "Repository created and pushed via GitHub CLI"
        SKIP_MANUAL_CREATE=true
    else
        log_warning "GitHub CLI failed. Will try manual method..."
        USE_GH=false
    fi
fi

if [ "$USE_GH" = false ]; then
    echo -e "\n${YELLOW}⚠️  Manual Step Required:${NC}"
    echo ""
    echo "1. Open: https://github.com/new"
    echo "2. Repository name: $REPO_NAME"
    echo "3. Description: منصة ذكاء التسويق المتكاملة"
    echo "4. Choose: Public"
    echo "5. DO NOT initialize with README/gitignore/license"
    echo "6. Click: Create repository"
    echo ""
    read -p "Press Enter after creating the repository on GitHub... "
    
    SKIP_MANUAL_CREATE=false
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 8: Add Remote & Push
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}Step 6: Push to GitHub${NC}"
echo "─────────────────────────────────────────────────────────────"

# Remove existing remote if any
git remote remove origin 2>/dev/null || true

# Add remote
git remote add origin "$REPO_URL"
log_success "Remote URL configured"

# Rename branch to main
git branch -M main
log_success "Branch renamed to main"

# Push
log_info "Pushing to GitHub (this may take a minute)..."
if git push -u origin main; then
    log_success "Successfully pushed to GitHub!"
else
    log_error "Failed to push. Check your token and try again:"
    log_info "git push -u origin main"
    exit 1
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 9: Setup GitHub Settings (Optional)
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${BLUE}Step 7: GitHub Settings (Optional)${NC}"
echo "─────────────────────────────────────────────────────────────"

read -p "Would you like to configure branch protection? (y/n): " SETUP_BRANCH_PROTECTION

if [ "$SETUP_BRANCH_PROTECTION" = "y" ]; then
    echo -e "\n${YELLOW}To setup branch protection:${NC}"
    echo "1. Go to: $REPO_DISPLAY_URL/settings/branches"
    echo "2. Click 'Add rule'"
    echo "3. Branch name: main"
    echo "4. Check: 'Require pull request reviews before merging'"
    echo "5. Check: 'Require status checks to pass'"
    echo "6. Save"
    echo ""
    echo "See GITHUB_SETUP.md for detailed instructions"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 10: Success
# ═══════════════════════════════════════════════════════════════════════════

echo -e "\n${GREEN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ MADAR Platform successfully uploaded to GitHub!${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════════${NC}\n"

echo -e "📍 Repository URL:"
echo -e "   ${BLUE}$REPO_DISPLAY_URL${NC}"
echo ""

echo -e "🚀 Next Steps:"
echo "1. Open your repository: $REPO_DISPLAY_URL"
echo "2. Configure branch protection rules (see GITHUB_SETUP.md)"
echo "3. Add collaborators in Settings > Collaborators"
echo "4. Clone on another machine:"
echo "   git clone https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
echo ""

echo -e "📖 Documentation:"
echo "   • COMPLETE_SETUP.md - Complete setup guide"
echo "   • GITHUB_SETUP.md - GitHub configuration"
echo "   • GETTING_STARTED.md - Quick start (5 steps)"
echo "   • README.md - Project overview"
echo ""

echo -e "${GREEN}Happy coding! 🎉${NC}\n"

# ═══════════════════════════════════════════════════════════════════════════
# CLEANUP: Unset sensitive variables
# ═══════════════════════════════════════════════════════════════════════════

unset GITHUB_TOKEN
unset REPO_URL

log_success "Setup complete"
