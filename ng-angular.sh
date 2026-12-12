#!/usr/bin/env bash
# List common Angular CLI commands for project creation and development.
# Covers version checks, local serving, builds, and code generation.
# Replace placeholder values with the desired project or component names.

# Version of Angular CLI
ng -v

# Create angular project
ng new <project-name>

# Serve the project on host/port
ng serve --host 127.0.0.1 --port 4200

# Transpile project using the production profile
ng build –-prod

#	Generate Component
ng g c <path/component-name>

#	Generate Class
ng g class <path/class-name>

#	Generate Service
ng g s <path/service-name>
