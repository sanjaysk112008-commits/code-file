#!/bin/bash

while true
do
    echo "===== VPN MANAGER ====="
    echo "1. Connect VPN"
    echo "2. Disconnect VPN"
    echo "3. Show My IP"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in
        1)
            echo "Start VPN using your configured VPN profile."
            sudo wg-quick up wg0
            ;;
        2)
            echo "Disconnecting VPN..."
            sudo wg-quick down wg0
            ;;
        3)
            curl -s https://api.ipify.org
            echo
            ;;
        4)
            exit 0
            ;;
        *)
            echo "Invalid choice!"
            ;;
    esac
done
