#!/usr/bin/env bash
# ----------------------------------------------------------------------
# FILE:        02-colors.sh
# AUTHOR:      Sigmachad
# DATE:        2025-11-20
# DESCRIPTION: Defines color-related variables and functions.
# USAGE:       Sourced by ~/.bashrc. Do not execute directly.
# ----------------------------------------------------------------------

# --- FILE CONTENT STARTS HERE --- #

# ANSI Select Graphic Rendition (SGR) parameters
SGR_RESET="0"
SGR_BLACK="30"
SGR_RED="31"
SGR_GREEN="32"
SGR_YELLOW="33"
SGR_BLUE="34"
SGR_PURPLE="35"
SGR_CYAN="36"
SGR_WHITE="37"

# Bright colors
SGR_BRIGHT_BLACK="90"
SGR_BRIGHT_RED="91"
SGR_BRIGHT_GREEN="92"
SGR_BRIGHT_YELLOW="93"
SGR_BRIGHT_BLUE="94"
SGR_BRIGHT_PURPLE="95"
SGR_BRIGHT_CYAN="96"
SGR_BRIGHT_WHITE="97"

# Text attributes
SGR_BOLD="1"
SGR_ITALIC="3"
SGR_UNDERLINE="4"

# Generate ANSI escape sequence from SGR parameters
ansi() {
    printf '\033[%sm' "$1"
}

# ANSI escape sequences
RESET=$(ansi "$SGR_RESET")
BLACK=$(ansi "$SGR_BLACK")
RED=$(ansi "$SGR_RED")
GREEN=$(ansi "$SGR_GREEN")
YELLOW=$(ansi "$SGR_YELLOW")
BLUE=$(ansi "$SGR_BLUE")
PURPLE=$(ansi "$SGR_PURPLE")
CYAN=$(ansi "$SGR_CYAN")
WHITE=$(ansi "$SGR_WHITE")

# Bright colors
BRIGHT_BLACK=$(ansi "$SGR_BRIGHT_BLACK")
BRIGHT_RED=$(ansi "$SGR_BRIGHT_RED")
BRIGHT_GREEN=$(ansi "$SGR_BRIGHT_GREEN")
BRIGHT_YELLOW=$(ansi "$SGR_BRIGHT_YELLOW")
BRIGHT_BLUE=$(ansi "$SGR_BRIGHT_BLUE")
BRIGHT_PURPLE=$(ansi "$SGR_BRIGHT_PURPLE")
BRIGHT_CYAN=$(ansi "$SGR_BRIGHT_CYAN")
BRIGHT_WHITE=$(ansi "$SGR_BRIGHT_WHITE")

# Text attributes
BOLD=$(ansi "$SGR_BOLD")
ITALIC=$(ansi "$SGR_ITALIC")
UNDERLINE=$(ansi "$SGR_UNDERLINE")

# Colored GCC diagnostics
GCC_COLORS="error=${SGR_BOLD};${SGR_RED}"
GCC_COLORS+=":warning=${SGR_BOLD};${SGR_PURPLE}"
GCC_COLORS+=":note=${SGR_BOLD};${SGR_CYAN}"
GCC_COLORS+=":caret=${SGR_BOLD};${SGR_GREEN}"
GCC_COLORS+=":locus=${SGR_BOLD};${SGR_WHITE}"
GCC_COLORS+=":quote=${SGR_BOLD};${SGR_YELLOW}"

export GCC_COLORS