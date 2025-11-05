FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    wget unzip \
    libx11-6 libxext6 libxcb1 libxcomposite1 libxrandr2 \
    libxfixes3 libxdamage1 libxcb-xfixes0 libnss3 libatk1.0-0 libcups2 \
    libxss1 libasound2t64 libatk-bridge2.0-0 libgtk-3-0 libdrm2 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/grayjay

RUN wget -O grayjay.zip https://updater.grayjay.app/Apps/Grayjay.Desktop/Grayjay.Desktop-linux-x64.zip && \
    unzip grayjay.zip && \
    rm grayjay.zip && \
    mv Grayjay.Desktop-linux-x64-*/* . && \
    rm -rf Grayjay.Desktop-linux-x64-*

# Web UI port and Sync port
EXPOSE 11338 12315

ENV GRAYJAY_MODE=server

ENTRYPOINT ["/bin/bash", "-c", "mkdir -p /data && cp -r --update=none /opt/grayjay/* /data && cd /data && ./Grayjay --${GRAYJAY_MODE}"]
