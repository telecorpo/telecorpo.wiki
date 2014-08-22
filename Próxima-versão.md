O Telecorpo é uma suíte de ferramentas para captura e transmissão de vídeo em redes de baixa latência desenvolvido no [Grupo de Pesquisa Poéticas Tecnológicas](http://www.poeticatecnologica.ufba.br/).

A suíte gira em torno de duas ferramentas principais:
* **broadcaster** disponibiliza dispositivos de captura de vídeo como fluxos RTSP
* **index** mantém um registro dos broadcasters ativos na rede

Demais ferramentas consumem eou exibem os fluxos registrados no index:
* **dump** salva um fluxo num arquivo
* **bridge** conecta os fluxos à uma webcam virtual
* **switcher** mesa de corte virtual
* **youtube** envia um fluxo ao vivo para o Youtube

# Problemas conhecidos

* Pequena variedade de hardware suportado
* Incompatibilidade com firewalls
* https://github.com/pslacerda/telecorpo/issues

# Hardware suportado

* Dispositivos compatíveis com os drivers Video4Linux (ex. webcams)
* Câmeras IEEE 1394 em modo DV

# Exemplos

Esses exemplos são um rápido mockup da funcionalidade.

Lista os dispositivos reconhecidos pelo broadcaster e inicia uma transmissão:

    $ telecorpo broadcaster --list
    video0     UVC video camera     v4l2src device=/dev/video0
    video1     UVC video camera     v4l2src device=/dev/video1
    fw1        Sony HVR-1000        dv1394src ! dvdemux ! dvdec
    desktop    Desktop              ximagesrc
    smpte      SMPTE color bars      videotestsrc is-live=true
    
    $ telecorpo broadcaster --devices desktop,fw1,video0 --index 10.0.0.1
    Straming 3 sources...
     rtsp://0.0.0.0:13371/desktop
     rtsp://0.0.0.0:13371/fw1
     rtsp://0.0.0.0:13371/video0

Abre uma mesa de corte virtual que alterna entre todos os fluxos registrados no index:

    $ telecorpo swicher --index 10.0.0.1

Salva um fluxo num arquivo:

    $ telecorpo dump --source rtsp://10.0.0.2:13371/video1 --output output.mp4

Conecta um fluxo à uma webcam virtual (para usar com o Pure Data ou Skype):

    $ sudo modprobe v4l2loopback video_nr=31
    $ telecorpo bridge --latency=30 --source rtsp://127.1.1.1:13371/video0 --output /dev/video31

Transmite um fluxo ao vivo no Youtube:

    telecorpo youtube --resolution=720p --bitrate=4000 --token=yourname.a1b2-c3d4-e5f6-g7h8 --source rtsp://127.0.0.3:13371/dv1394


