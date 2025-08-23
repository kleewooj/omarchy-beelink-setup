## how to enable and activate automatically on bootup in BRCM-WiFi
- sudo SYSTEMD_EDITOR=nvim systemctl edit wpa_supplicant@wlan0
    - this file shows which file is looked at
- add the below file : /etc/wpa_supplicant/wpa_supplicant-wlan0.conf
    - need to have wifi profiles that you need (ATCEXT5G, BRCM-WiFi)
- reload systemd and restart
  sudo systemctl daemon-reexec
  sudo systemctl restart wpa_supplicant@wlan0
  systemctl status wpa_supplicant@wlan0

## pure-bash install
- install
  ```
  make -p ~/.config/pure-prompt-bash
  git clone https://github.com/krashikiworks/pure-prompt-bash.git
  # pure-bash-prompt
  source $HOME/.config/pure-prompt-bash/pure.bash
  ```

## atuin install for bash
- curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh
- add the below for .bashrc
  ```
  # ---- autin config at the end of .bashrc ----
  . "$HOME/.atuin/bin/env"
  [[ -f ~/.bash-preexec.sh ]] && source ~/.bash-preexec.sh
  # eval "$(atuin init bash)"
  eval "$(atuin init bash --disable-up-arrow)"
  ```

## ble install for auto suggestion
- yay -S blesh-git
- add the below for .bashrc
  ```
  [[ -r /usr/share/blesh/ble.sh ]] && source /usr/share/blesh/ble.sh
  ble-face -s auto_complete 'fg=245'
  ```
