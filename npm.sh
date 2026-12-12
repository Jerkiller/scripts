#!/usr/bin/env bash
# List common npm commands for package and dependency management.
# Covers proxy setup, package installation, updates, and publishing.
# Replace placeholder package names and versions before running a command.

# Version of NPM
npm -v

# Set Proxy in npm
npm config set proxy http://proxy.org:8080
npm config set https-proxy http://proxy.org:8080

# Create a package.json file
npm init --yes

# Install a package
npm i packageName@version

# List dependencies
npm list

# Show a package's dependencies
npm view mongoose dependencies

# Show available updates
npm outdated

# Update minor and patch versions reported by npm outdated
npm update

# Install a useful global package; global packages become system commands.
npm i -g npm-check-updates

# Check for available updates
ncu

# Update major versions in package.json; then run npm install
ncu -u

# Install a package for development only
npm i jshint --save-dev

# Uninstall a package
npm un packageName

# Check globally installed packages for updates
npm -g outdated

# Create an npmjs account
npm adduser

# Log in to npmjs
npm login

# Publish a package
npm publish

# Update the minor version
npm version minor

# Install Angular CLI
npm install -g @angular/cli
