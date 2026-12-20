<h1>Qual a necessidade?</h1>
<p>
  Por ser um usuário iniciante na tecnologia Linux, sempre mudava de distribuição a fim de conhecer novos projetos ou quando "brickava" o sistema. Durante essas migrações, uma das minhas maiores dificuldades e perda de tempo era na instalação de programas e na reconfiguração dos atalhos que utilizo no meu dia a dia. Visto isso, resolvi criar estes scripts para automatizar essas tarefas. Atualmente, os scripts detectam automaticamente o gerenciador de pacotes e funcionam tanto no <strong>Fedora</strong> (<code>dnf</code>) quanto em distribuições baseadas em <strong>Debian/Ubuntu</strong> (<code>apt</code>) que utilizam o ambiente gráfico GNOME.
</p>

<h2>Programas que serão instalados</h2>
<p>
  Como é dito na inicialização e nos comentários, o script foi desenvolvido pensando na utilização do criador, ou seja, os programas instalados são focados no uso diário do desenvolvedor. Segue a lista com os programas e suas respectivas fontes:
</p>

<ul>
  <li><strong>Blanket</strong> (Flatpak - Flathub): Reprodutor de sons relaxantes;</li>
  <li><strong>Flatpak</strong> (Repositório oficial da distro): Gerenciador de aplicativos em sandbox para sistemas Linux;</li>
  <li><strong>GIMP</strong> (Flatpak - Flathub): Editor de imagens;</li>
  <li><strong>GNOME Tweaks</strong> (Repositório oficial da distro): Customizador avançado do GNOME;</li>
  <li><strong>Google Chrome</strong> (Flatpak - Flathub): Navegador Web do Google;</li>
  <li><strong>OBS Studio</strong> (Flatpak - Flathub): Ferramenta para gravação e streaming;</li>
  <li><strong>PyCharm Community Edition</strong> (Flatpak - Flathub): IDE para desenvolvimento em Python;</li>
  <li><strong>Spotify</strong> (Flatpak - Flathub): Streaming de música;</li>
  <li><strong>VLC</strong> (Flatpak - Flathub): Reprodutor de mídia;</li>
  <li><strong>Visual Studio Code</strong> (Pacote externo <code>.rpm</code> / <code>.deb</code>): Editor de código-fonte;</li>
  <li><strong>Wget</strong> (Repositório oficial da distro): Download de arquivos via terminal.</li>
</ul>

<h2>Atalhos e preferências (GNOME)</h2>
<p>
  O projeto também conta com um script para configurar atalhos e comportamentos semelhantes ao Windows em sistemas com GNOME:
</p>

<ul>
  <li><strong>Win + E:</strong> Abre o gerenciador de arquivos (pasta pessoal);</li>
  <li><strong>Win + D:</strong> Minimiza todos os aplicativos (mostrar área de trabalho);</li>
  <li><strong>Ctrl + Alt + T:</strong> Abre o terminal (detecta automaticamente <code>ptyxis</code>, <code>gnome-terminal</code> ou <code>x-terminal-emulator</code>);</li>
  <li><strong>Minimizar com o botão direito:</strong> Configura o clique direito na barra de título para minimizar a janela;</li>
  <li><strong>Exclusão de palavras no terminal:</strong> Configura o <code>~/.inputrc</code> para apagar palavras inteiras com <strong>Ctrl + Backspace</strong> e <strong>Ctrl + Delete</strong>.</li>
</ul>