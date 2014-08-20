# Descrição

O Telecorpo é uma suíte de ferramentas para captura e transmissão de vídeo desenvolvido nas disciplinas de Ivani Santana com o propósito de dança telemática.

A suíte gira em torno de duas ferramentas principais:
* **broadcaster** disponibiliza dispositivos de captura de vídeo da máquina anfitriã como fluxos RTSP
* **index** mantém um registro dos broadcasters ativos na rede

Demais ferramentas consumem eou exibem os fluxos registrados no index:
* **dump** salva um fluxo num arquivo
* **bridge** conecta os fluxos à uma webcam virtual
* **switcher** mesa de corte virtual
* **youtube** envia um fluxo ao vivo para o Youtube

# Problemas conhecidos

* Pequena variedade de hardware suportado
* Portas do firewall
* https://github.com/pslacerda/telecorpo/issues

# Hardware suportado

* Webcams
* Câmeras IEEE 1394 em modo DV
* Dispositivos de captura USB sortidos

# Exemplos

Abre uma mesa de corte virtual conectada ao index

    telecorpo swicher 200.127.64.121

Salva um fluxo num arquivo

    telecorpo dump rtsp://127.0.2.2:13371/video1 output.mp4

Salva todos os fluxos do index em múltiplos arquivos

    telecorpo dump 200.127.64.121 ./path/to/directory/

Conecta um fluxo à uma webcam virtual para usar com o Pure Data e Skype

    sudo modprobe v4l2loopback video_nr=22
    telecorpo bridge --latency=30 rtsp://127.1.1.1:13371/video0 /dev/video22

Conecta todos os fluxos do index a múltiplas webcams virtuais

Transmite um fluxo ao vivo no Youtue

    telecorpo youtube --resolution=720p --bitrate=4000 --token=yourname.a1b2-c3d4-e5f6-g7h8 rtsp://127.0.0.3:13371/dv1394



