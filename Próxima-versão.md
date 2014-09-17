Telecorpo é uma suíte de ferramentas para captura e transmissão de vídeo em redes de baixa latência desenvolvido no [Grupo de Pesquisa Poéticas Tecnológicas](http://www.poeticatecnologica.ufba.br/) com o propósito de telepresença na arte em rede, especialmente dança telemática.

Outras ferramentas similares utilizadas para arte em rede são [Arthron](http://gtavcs.lavid.ufpb.br/downloads/), [UltraGrid](www.ultragrid.cz) e [LOLA](http://www.conservatorio.trieste.it/artistica/lola-project/lola-low-latency-audio-visual-streaming-system).

As ferramentas são independentes entre si, podendo serem usadas individual e separadamente. Por exemplo, pode-se utilizar o comando `telecorpo switcher ...` como mesa de corte para quaisquer fluxos RTSP, não apenas os oriundos do Telecorpo. Da mesma maneira, um fluxo de vídeo disponibilizado pelo `telecorpo broadcast ...` pode ser assitido no VLC, QuickTime Player ou Max/MSP.

comando | descrição
--------|----------
broadcast | captura vídeo e os disponibiliza como fluxos RTSP
switcher | alterna entre fluxos RTSP
bridge | recebe um fluxo em uma webcam falsa para usar com Pure Data, Skype e etc
youtube | envia um fluxo para o Youtube Live

# Hardware suportado
* Dispositivos abrangidos pelos drivers Video4Linux (ex. webcams, etc, v4l2loopback)
* Câmeras IEEE 1394 em modo DV
* GStreamer video source elements/bins quaisquer

# Exemplos
### lista os dispositivos de captura encontrados em uma máquina
    $ telecorpo broadcast
    video0     UVC video camera     v4l2src device=/dev/video0
    video1     UVC video camera     v4l2src device=/dev/video1
    fw1        Sony HVR-1000        dv1394src ! dvdemux ! dvdec
    desktop    Desktop              ximagesrc
    smpte      SMPTE color bars     videotestsrc is-live=true

### disponibiliza vários fluxos na rede
    # João em 10.0.1.1 inicia 2 fluxos
    $ telecorpo broadcast -d video1 fw1
    Serving video at...
      rtsp://0.0.0.0:13371/video1
      rtsp://0.0.0.0:13371/fw1

    # Lucas em 10.0.2.1 inicia 1 fluxos
    $ telecorpo broadcast -d fw1
    Serving video at...
      rtsp://0.0.0.0:13371/fw1

### mesa de corte alternando entre dois fluxos
    $ telecorpo switcher -s rtsp://10.0.1.1:13371/fw1 -s rtsp://10.0.2.1:13371/fw1

### salva um fluxo num arquivo
    $ telecorpo dump -s rtsp://10.0.1.1:13371/fw1 -o backup.mp4

### recebe um fluxo numa webcam virtual (para usar com Pure Data ou Skype) 
    $ sudo modprobe v4l2loopback video_nr=31
    $ telecorpo bridge -s rtsp://10.0.1.1:13371/fw1 -o /dev/video31

### transmite um fluxo para o Youtube ao vivo
    $ telecorpo youtube -r 720p -b 4000 -t yourname.a1b2-c3d4-e5f6-g7h8 -s rtsp://10.0.1.1:13371/fw1
