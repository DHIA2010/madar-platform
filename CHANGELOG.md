# Changelog

جميع التغييرات الملحوظة على هذا المشروع سيتم توثيقها في هذا الملف.

يتبع هذا المشروع [Semantic Versioning](https://semver.org/).

---

## [Unreleased]

### Added
- Project setup and initial infrastructure
- GitHub repository structure
- Docker Compose configuration
- CI/CD pipeline (GitHub Actions)

### Planned
- Frontend: Dashboard implementation
- Backend: API development
- Integrations: Shopify, Meta, Google, TikTok

---

## [0.1.0] - 2026-06-16

### Added
- Initial project initialization
- Repository structure
- Development environment setup
- Documentation foundation
- GitHub workflows for CI/CD
- Docker support for local development

---

## Format Guide

### Types
- **Added** - New features
- **Changed** - Changes in existing functionality
- **Deprecated** - Soon-to-be removed features
- **Removed** - Removed features
- **Fixed** - Bug fixes
- **Security** - Security improvements

### Example Entry
```markdown
### Added
- Support for RTL languages (Arabic, Farsi)
- Dark mode toggle in dashboard

### Fixed
- Fixed ROAS calculation edge case when spend is 0
- Fixed authentication token refresh on page reload

### Changed
- Improved chart rendering performance
- Updated color palette for better contrast
```

---

## Release Process

1. Update version in `package.json`
2. Update `CHANGELOG.md` with changes
3. Create git tag: `git tag v0.1.0`
4. Push tag: `git push origin v0.1.0`
5. GitHub Actions will create a release

---

**Last Updated:** June 16, 2026
