#!/bin/bash

# --- FUNÇÕES -----------------------------------------

# FUNÇÃO PARA DETECTAR O GERENCIADOR DE PACOTES
detect_manager() {
    if command -v dnf >/dev/null 2>&1; then
        echo "dnf"
    elif command -v apt-get >/dev/null 2>&1; then
        echo "apt"
    else
        echo "[error] unknown manager..." >&2
        return 2
    fi
}



# FUNÇÃO PARA GERAR OS COMANDOS DE ACORDO COM O GERENCIADOR DE PACOTES
run_command() {
    sudo $MANAGER $COMMAND
}



# --- [1] DETECTAR GERENCIADOR -----------------------------------------
MANAGER=$(detect_manager) || exit 2



# --- [2] ATUALIZAÇÃO DO SISTEMA ---------------------------------------
echo "[$MANAGER] updating repository list..."
COMMAND="update -y"
run_command $MANAGER $COMMAND
echo -e "[$MANAGER] repository list updated... \n"

echo "[$MANAGER] upgrading packages..."
COMMAND="upgrade -y"
run_command $MANAGER $COMMAND
echo -e "[$MANAGER] packages upgraded... \n"



# --- [3] PACOTES DO GERENCIADOR --------------------------------------
echo "[$MANAGER] installing packages from package manager..."
PACKAGES_MANAGER=(
    "flatpak"
	"wget"
	"gnome-tweaks"
)
for PACKAGE_NAME in ${PACKAGES_MANAGER[@]}; do
    echo "[$MANAGER] installing package $PACKAGE_NAME..."
    COMMAND="install $PACKAGE_NAME"
    run_command $MANAGER $COMMAND
    echo -e "[$MANAGER] package $PACKAGE_NAME installed... \n"
done
echo -e "[$MANAGER] packages from package manager installed... \n"



# --- [4] PACOTES DE TERCEIROS -----------------------------------------
DOWNLOAD_DIRECTORY=$HOME/Downloads/Instaladores
echo "[mkdir] creating installers directory..."
mkdir $DOWNLOAD_DIRECTORY
echo -e "[mkdir] directory ok... \n"
# LISTANDO O LINK DOS PACOTES QUE SERÃO BAIXADOS PELO WGET E INSTALADOS PELO DNF
if [ "$MANAGER" = "dnf" ]; then
    PACKAGES_LINKS=(
        "https://code.visualstudio.com/sha/download?build=stable&os=linux-rpm-x64"
    )
else
    PACKAGES_LINKS=(
        "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64"
    )
fi
# VERIFICAMOS SE UM DETERMINADO PACOTE JÁ ESTÁ INSTALADO, CASO NÃO ESTEJA ELE SERÁ INSTALADO
for PACKAGE_LINK in ${PACKAGES_LINKS[@]}; do
	RPM_PACKAGE="${PACKAGE_LINK##*/}"
	RPM_PACKAGE="${RPM_PACKAGE%.*}"
	echo $RPM_PACKAGE
    echo "[wget] downloading package $PACKAGE_LINK..."
    wget --content-disposition $PACKAGE_LINK -P $DOWNLOAD_DIRECTORY
    echo -e "[wget] download completed... \n"
done
echo -e "[$MANAGER] installing packages... \n"
if [ "$MANAGER" = "dnf" ]; then
    COMMAND="install -y $DOWNLOAD_DIRECTORY/*.rpm"
    run_command $MANAGER $COMMAND
else
    COMMAND="install -y $DOWNLOAD_DIRECTORY/*.deb"
    run_command $MANAGER $COMMAND
fi
echo -e "[$MANAGER] package installed... \n"



# --- [5] PACOTES FLATPAK ----------------------------------------------
echo "[flatpak] installing packages from flatpak..."
PACKAGES_FLATPAK=(
	"com.spotify.Client"
	"org.gimp.GIMP"
	"com.rafaelmardojai.Blanket"
	"com.obsproject.Studio"
	"org.videolan.VLC"
	"com.jetbrains.PyCharm-Community"
	"com.google.Chrome"
)
for PACKAGE_NAME in ${PACKAGES_FLATPAK[@]}; do
    echo "[flatpak] installing package $PACKAGE_NAME..."
    sudo flatpak install -y flathub $PACKAGE_NAME
    echo -e "[flatpak] package $PACKAGE_NAME installed... \n"
done
echo -e "[flatpak] packages from flatpak installed... \n"

echo -e "\npost-installation script executed successfully!\n\n"