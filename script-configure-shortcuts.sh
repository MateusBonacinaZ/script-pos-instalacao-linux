#!/bin/bash

# --- FUNÇÕES -----------------------------------------

# FUNÇÃO PARA DETECTAR O COMANDO DO TERMINAL
detect_terminal() {
    if command -v ptyxis >/dev/null 2>&1; then
        echo "ptyxis"
    elif command -v gnome-terminal >/dev/null 2>&1; then
        echo "gnome-terminal"
    elif command -v x-terminal-emulator >/dev/null 2>&1; then
        echo "x-terminal-emulator"
    else
        echo "[error] no compatible terminal found..." >&2
        return 2
    fi
}



# --- [1] DETECTAR AMBIENTE E TERMINAL ---------------------------------
echo "[system] checking desktop environment..."
if [ "$XDG_CURRENT_DESKTOP" != *"GNOME"* ] && ! command -v gsettings >/dev/null 2>&1; then
    echo "[error] gsettings not found. this script is designed for gnome..." >&2
    exit 2
fi
TERMINAL_CMD=$(detect_terminal) || exit 2
echo -e "[system] detected terminal: $TERMINAL_CMD... \n"



# --- [2] CONFIGURAR ATALHOS DO SISTEMA --------------------------------
# ATALHO SUPER + E (ABRIR GERENCIADOR DE ARQUIVOS / HOME)
echo "[gsettings] configuring win + e shortcut (file manager)..."
gsettings set org.gnome.settings-daemon.plugins.media-keys home "['<Super>e']"
echo -e "[gsettings] win + e configured... \n"

# ATALHO SUPER + D (MINIMIZAR TODOS OS APLICATIVOS / MOSTRAR ÁREA DE TRABALHO)
echo "[gsettings] configuring win + d shortcut (show desktop)..."
gsettings set org.gnome.desktop.wm.keybindings show-desktop "['<Super>d']"
echo -e "[gsettings] win + d configured... \n"

# ATALHO CTRL + ALT + T (ABRIR TERMINAL)
echo "[gsettings] configuring ctrl + alt + t shortcut (open terminal)..."
CUSTOM_PATH="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/open-terminal/"
gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "['$CUSTOM_PATH']"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$CUSTOM_PATH name "Open Terminal"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$CUSTOM_PATH command "$TERMINAL_CMD"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$CUSTOM_PATH binding "<Primary><Alt>t"
echo -e "[gsettings] ctrl + alt + t configured... \n"



# --- [3] CONFIGURAR COMPORTAMENTO DAS JANELAS -------------------------
# MINIMIZAR JANELAS COM O BOTÃO DIREITO NA BARRA DE TÍTULO
echo "[gsettings] configuring right-click on titlebar to minimize..."
gsettings set org.gnome.desktop.wm.preferences action-right-click-titlebar 'minimize'
echo -e "[gsettings] right-click minimize configured... \n"



# --- [4] CONFIGURAR EXCLUSÃO DE PALAVRAS NO TERMINAL ------------------
# CONFIGURAR CTRL + BACKSPACE E CTRL + DELETE VIA INPUTRC
INPUTRC_FILE="$HOME/.inputrc"
echo "[inputrc] configuring word deletion shortcuts in terminal..."

if [ ! -f "$INPUTRC_FILE" ]; then
    touch "$INPUTRC_FILE"
fi

# INCLUI AS CONFIGURAÇÕES PADRÃO DO SISTEMA PARA NÃO PERDER ATALHOS EXISTENTES
if ! grep -q '\$include /etc/inputrc' "$INPUTRC_FILE"; then
    echo '$include /etc/inputrc' >> "$INPUTRC_FILE"
fi

# CTRL + BACKSPACE (APAGA PALAVRA PARA TRÁS)
if ! grep -q 'backward-kill-word' "$INPUTRC_FILE"; then
    echo '"\C-h": backward-kill-word' >> "$INPUTRC_FILE"
    echo '"\e[127;5u": backward-kill-word' >> "$INPUTRC_FILE"
fi

# CTRL + DELETE (APAGA PALAVRA PARA FRENTE)
if ! grep -q 'kill-word' "$INPUTRC_FILE"; then
    echo '"\e[3;5~": kill-word' >> "$INPUTRC_FILE"
fi

echo -e "[inputrc] terminal word deletion configured... \n"

echo -e "\nshortcuts and preferences script executed successfully!\n\n"