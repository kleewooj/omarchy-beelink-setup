## how to enable and activate automatically on bootup in BRCM-WiFi
- sudo SYSTEMD_EDITOR=nvim systemctl edit wpa_supplicant@wlan0
    - this file shows which file is looked at
- add the below file : /etc/wpa_supplicant/wpa_supplicant-wlan0.conf
    - need to have wifi profiles that you need (ATCEXT5G, BRCM-WiFi)
- reload systemd and restart
  sudo systemctl daemon-reexec
  sudo systemctl restart wpa_supplicant@wlan0
  systemctl status wpa_supplicant@wlan0
