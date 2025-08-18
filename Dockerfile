FROM ubuntu:24.04

# 设置默认 shell 为 bash
SHELL ["/bin/bash", "-c"]

RUN apt-get update && \
    apt-get install -y git rsync jq git-lfs vim curl wget unzip lsof nload htop net-tools dnsutils openssh-server build-essential && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Install Pixi, update PATH, clone repository, and run setup commands
RUN curl -fsSL https://pixi.sh/install.sh | sh &&\
    echo 'export PATH="$HOME/.pixi/bin:$PATH"' >> ~/.bashrc &&\
    source ~/.bashrc
RUN git clone https://github.com/LuSrackhall/DotsOcr.git
RUN git clone https://github.com/rednote-hilab/dots.ocr.git /DotsOcr/dots.ocr

WORKDIR /DotsOcr/dots.ocr

RUN export PATH=$HOME/.pixi/bin:$PATH && pixi run python tools/download_model.py --type modelscope

# 指定字符集支持命令行输入中文（根据需要选择字符集）
ENV LANG=C.UTF-8
ENV LANGUAGE=C.UTF-8