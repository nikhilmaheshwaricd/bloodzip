#!/bin/sh
# Package BloodZip for macOS
set -e

export PATH="$HOME/.blood/bin:$PATH"
export BLOOD_CC=/opt/homebrew/opt/llvm/bin/clang

# Build the desktop app
blood build bloodzip.desktop.main -o bin/bloodzip-desktop

# Build the CLI app
blood build bloodzip.main -o bin/bloodzip

# Get version from package.blood (first match only)
VERSION=$(grep -oE ' "[0-9]+\.[0-9]+\.[0-9]+"' package.blood | head -1 | tr -d '" ')
echo "VERSION: $VERSION"

# Create tarball name
TAG="bloodzip-${VERSION}-macos-arm64"

# Create build directory and tarball
mkdir -p build
tar czf "build/${TAG}.tar.gz" \
  bin/bloodzip \
  bin/bloodzip-desktop \
  README.md \
  CHANGELOG.md \
  LICENSE \
  assets/

# Build DMG using hdiutil
hdiutil create -volname "BloodZip" -srcfolder bin -format UDZO "build/BloodZip-${VERSION}.dmg"

# Generate SHA256SUMS
cd build
shasum -a 256 "BloodZip-${VERSION}.dmg" "bloodzip-${VERSION}-macos-arm64.tar.gz" > SHA256SUMS.txt

cd ..

echo "Packaging complete: BloodZip-${VERSION}"
