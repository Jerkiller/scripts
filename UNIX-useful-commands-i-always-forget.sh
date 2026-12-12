#!/usr/bin/env bash
# Collect commonly used Unix commands for shell configuration and server work.
# Includes examples for editing aliases, copying files, and restarting Tomcat.
# Run only the command needed rather than executing this file as a script.

# Edit my custom aliases
sudo nano ~/.bashrc

# Push local file to server 
scp file.txt user@0.0.0.0:file.txt

# Tomcat restart
sudo systemctl restart tomcat
