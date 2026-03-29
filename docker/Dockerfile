FROM nvidia/cuda:12.9.1-cudnn-devel-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai

RUN apt-get -y update && apt-get -y upgrade && \
    apt-get -y install \
    apt-utils \
    bison \
    build-essential \
    ca-certificates \
    ca-certificates-java \
    ca-certificates-mono \
    clang \
    clang-format \
    cmake \
    curl \
    dumb-init \
    emacs-nox \
    flex \
    gdb \
    git \
    git-lfs \
    gnupg \
    golang \
    help2man \
    htop \
    jq \
    libblas-dev \
    libbz2-dev \
    libnuma1 \
    libnuma-dev \
    libgtk2.0-dev \
    liblzma-dev \
    libmetis-dev \
    libncurses5-dev \
    libreadline-dev \
    libsqlite3-dev \
    libssl-dev \
    libtool \
    libtool-bin \
    locales \
    locales-all \
    lsb-release \
    net-tools \
    ninja-build \
    openssh-server \
    openssl \
    python-dev-is-python3 \
    python3-dev \
    rsync \
    screen \
    software-properties-common \
    sudo \
    tcl-dev \
    texinfo \
    tk-dev \
    tzdata \
    unzip \
    virtualenv \
    wget \
    zip \
    zsh \
    && rm -rf /var/lib/apt/lists/*

RUN echo '%sudo ALL=(ALL:ALL) NOPASSWD:ALL' > /etc/sudoers.d/nopasswd
RUN visudo -c -f /etc/sudoers.d/nopasswd

COPY authorized_keys /root/.ssh/authorized_keys
COPY my_entry.sh /my_entry.sh

RUN mkdir /var/run/sshd
RUN echo "Port 2222" >> /etc/ssh/sshd_config

EXPOSE 2222

ENTRYPOINT ["dumb-init", "--"]
