#!/bin/bash

# ============================================================================
# SiteBuddy Flutter Project - Directory Structure Creation Script
# ============================================================================
# 
# This script creates the Feature-First Clean Architecture directory structure
# for the SiteBuddy Industrial Engineering Suite Flutter application.
#
# Usage:
#   1. Save this file to the root of your Flutter project
#   2. Make it executable: chmod +x create_directory_structure.sh
#   3. Run it: ./create_directory_structure.sh
#
# Requirements:
#   - Bash shell (Linux, macOS, or WSL on Windows)
#   - Flutter SDK installed
# ============================================================================

set -e  # Exit on error

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Project base directory
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$PROJECT_ROOT/lib/src"

echo -e "${BLUE}==================================================${NC}"
echo -e "${BLUE}  SiteBuddy - Creating Directory Structure${NC}"
echo -e "${BLUE}==================================================${NC}"
echo ""

# Function to create directory with message
create_dir() {
    local dir="$1"
    if [ -d "$dir" ]; then
        echo -e "${YELLOW}  [SKIP]${NC} $dir (already exists)"
    else
        mkdir -p "$dir"
        echo -e "${GREEN}  [CREATED]${NC} $dir"
    fi
}

# Function to create directory tree
create_tree() {
    local base="$1"
    shift
    local dirs=("$@")
    for dir in "${dirs[@]}"; do
        create_dir "$base/$dir"
    done
}

echo -e "${YELLOW}Creating Core Module Structure...${NC}"
echo ""

# Core Theme
create_tree "$LIB_DIR" \
    "core/theme"

# Core Localization
create_tree "$LIB_DIR" \
    "core/localization"

# Core Constants
create_tree "$LIB_DIR" \
    "core/constants"

# Core Errors
create_tree "$LIB_DIR" \
    "core/errors"

# Core Routing
create_tree "$LIB_DIR" \
    "core/routing"

# Core Shared Widgets
create_tree "$LIB_DIR" \
    "core/shared/widgets"

echo ""
echo -e "${YELLOW}Creating Feature Module Structures...${NC}"
echo ""

# Feature: Home
create_tree "$LIB_DIR" \
    "features/home/domain/models" \
    "features/home/domain/repositories" \
    "features/home/domain/usecases" \
    "features/home/presentation/screens" \
    "features/home/presentation/widgets" \
    "features/home/presentation/providers" \
    "features/home/data/datasources" \
    "features/home/data/repositories" \
    "features/home/data/models"

# Feature: RCC Design
create_tree "$LIB_DIR" \
    "features/rcc_design/domain/models" \
    "features/rcc_design/domain/repositories" \
    "features/rcc_design/domain/usecases" \
    "features/rcc_design/presentation/screens" \
    "features/rcc_design/presentation/widgets" \
    "features/rcc_design/presentation/providers" \
    "features/rcc_design/data/datasources" \
    "features/rcc_design/data/repositories" \
    "features/rcc_design/data/models"

# Feature: Steel Design
create_tree "$LIB_DIR" \
    "features/steel_design/domain/models" \
    "features/steel_design/domain/repositories" \
    "features/steel_design/domain/usecases" \
    "features/steel_design/presentation/screens" \
    "features/steel_design/presentation/widgets" \
    "features/steel_design/presentation/providers" \
    "features/steel_design/data/datasources" \
    "features/steel_design/data/repositories" \
    "features/steel_design/data/models"

# Feature: Site Survey
create_tree "$LIB_DIR" \
    "features/site_survey/domain/models" \
    "features/site_survey/domain/repositories" \
    "features/site_survey/domain/usecases" \
    "features/site_survey/presentation/screens" \
    "features/site_survey/presentation/widgets" \
    "features/site_survey/presentation/providers" \
    "features/site_survey/data/datasources" \
    "features/site_survey/data/repositories" \
    "features/site_survey/data/models"

# Feature: Management
create_tree "$LIB_DIR" \
    "features/management/domain/models" \
    "features/management/domain/repositories" \
    "features/management/domain/usecases" \
    "features/management/presentation/screens" \
    "features/management/presentation/widgets" \
    "features/management/presentation/providers" \
    "features/management/data/datasources" \
    "features/management/data/repositories" \
    "features/management/data/models"

# Feature: Analytics
create_tree "$LIB_DIR" \
    "features/analytics/domain/models" \
    "features/analytics/domain/repositories" \
    "features/analytics/domain/usecases" \
    "features/analytics/presentation/screens" \
    "features/analytics/presentation/widgets" \
    "features/analytics/presentation/providers" \
    "features/analytics/data/datasources" \
    "features/analytics/data/repositories" \
    "features/analytics/data/models"

echo ""
echo -e "${YELLOW}Creating Assets Directories...${NC}"
echo ""

# Assets directories
create_dir "$PROJECT_ROOT/assets"
create_dir "$PROJECT_ROOT/assets/images"
create_dir "$PROJECT_ROOT/assets/images/logo"
create_dir "$PROJECT_ROOT/assets/images/onboarding"
create_dir "$PROJECT_ROOT/assets/images/placeholders"
create_dir "$PROJECT_ROOT/assets/images/backgrounds"
create_dir "$PROJECT_ROOT/assets/images/illustrations"
create_dir "$PROJECT_ROOT/assets/images/splash"
create_dir "$PROJECT_ROOT/assets/icons"
create_dir "$PROJECT_ROOT/assets/icons/navigation"
create_dir "$PROJECT_ROOT/assets/icons/actions"
create_dir "$PROJECT_ROOT/assets/icons/documents"
create_dir "$PROJECT_ROOT/assets/icons/ui"
create_dir "$PROJECT_ROOT/assets/icons/engineering"
create_dir "$PROJECT_ROOT/assets/animations"
create_dir "$PROJECT_ROOT/assets/fonts"

echo ""
echo -e "${YELLOW}Creating Test Directories...${NC}"
echo ""

# Test directories
create_tree "$PROJECT_ROOT/test" \
    "test/core" \
    "test/features/home" \
    "test/features/rcc_design" \
    "test/features/steel_design" \
    "test/features/site_survey" \
    "test/features/management" \
    "test/features/analytics"

echo ""
echo -e "${BLUE}==================================================${NC}"
echo -e "${GREEN}  Directory Structure Created Successfully!${NC}"
echo -e "${BLUE}==================================================${NC}"
echo ""
echo -e "Structure created at: ${YELLOW}$LIB_DIR${NC}"
echo ""
echo -e "Next steps:"
echo -e "  1. ${GREEN}flutter pub get${NC} - Install dependencies"
echo -e "  2. ${GREEN}flutter pub add go_router${NC} - Add routing package"
echo -e "  3. ${GREEN}flutter pub add flutter_riverpod${NC} - Add state management"
echo -e "  4. ${GREEN}flutter pub add freezed${NC} - Add code generation"
echo ""
echo -e "${BLUE}==================================================${NC}"
