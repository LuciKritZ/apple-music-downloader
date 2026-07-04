#!/bin/bash

# amdl Automated Setup Script

echo "========================================="
echo "    amdl Automated Setup Script"
echo "========================================="
echo ""

# 1. am-wrapper setup
echo "Checking for am-wrapper service..."
if systemctl --user list-unit-files | grep -q 'am-wrapper.service' || systemctl list-unit-files | grep -q 'am-wrapper.service' || systemctl is-active --quiet am-wrapper; then
    echo "am-wrapper service is already detected on your system."
    read -p "Do you want to run the am-wrapper setup again? [y/N]: " setup_wrapper
    if [[ "$setup_wrapper" =~ ^[Yy]$ ]]; then
        echo "Running am-wrapper setup..."
        curl -fsSL https://raw.githubusercontent.com/LuciKritZ/am-wrapper/main/install.sh | bash
    else
        echo "Skipping am-wrapper setup."
    fi
else
    echo "am-wrapper service not found. Running setup..."
    curl -fsSL https://raw.githubusercontent.com/LuciKritZ/am-wrapper/main/install.sh | bash
fi

echo ""
# 2. Build amdl binary
echo "Building amdl binary from source..."
go build -o amdl main.go
if [ $? -eq 0 ]; then
    mkdir -p ~/.local/bin
    mv amdl ~/.local/bin/amdl
    echo "Successfully built and installed amdl to ~/.local/bin/amdl"
else
    echo "Failed to build amdl binary!"
    exit 1
fi

echo ""
# 3. Configure amdl
echo "Configuring amdl..."
mkdir -p ~/.config/amdl

read -p "Do you want to use the current config.yaml as the standard configuration? [y/N]: " use_current_config
if [[ "$use_current_config" =~ ^[Yy]$ ]]; then
    if [ -f "config.yaml" ]; then
        cp config.yaml ~/.config/amdl/config.yaml
        echo "Copied config.yaml to ~/.config/amdl/config.yaml"
    else
        echo "Error: config.yaml not found! Using config.yaml.bkp instead."
        cp config.yaml.bkp ~/.config/amdl/config.yaml
        echo "Copied config.yaml.bkp to ~/.config/amdl/config.yaml"
    fi
else
    if [ -f "config.yaml.bkp" ]; then
        cp config.yaml.bkp ~/.config/amdl/config.yaml
        echo "Copied config.yaml.bkp to ~/.config/amdl/config.yaml"
    else
        echo "Error: config.yaml.bkp not found! Using config.yaml instead."
        cp config.yaml ~/.config/amdl/config.yaml
        echo "Copied config.yaml to ~/.config/amdl/config.yaml"
    fi
fi

echo ""
echo "========================================="
echo "Setup Complete!"
echo "Automated steps performed:"
echo " - Checked/installed am-wrapper decryption service"
echo " - Compiled and installed amdl binary to ~/.local/bin"
echo " - Set up global configuration in ~/.config/amdl/config.yaml"
echo "========================================="
echo "You can now run 'amdl' from anywhere!"
