#!/bin/bash

chosen=$(printf " Power Off\n Restart\n Logout\n Suspend" | wofi --dmenu --prompt "Power Menu:")

case "$chosen" in
  " Power Off") systemctl poweroff ;;
  " Restart") systemctl reboot ;;
  " Suspend") systemctl suspend ;;
  " Logout") hyprctl dispatch exit ;;

esac
