FROM ubuntu:latest

ENV DONT_PROMPT_WSL_INSTALL=1
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8


# We just piggyback on nix repo. Thanks jacpone, without your work I'd be spending hours figuring out autoupdater and stuff
ENV VERSIONS_AT="https://raw.githubusercontent.com/jacopone/antigravity-nix/refs/heads/master/artifacts/versions.json"
ENV VERSIONS_JQ_KEY='."Antigravity IDE"."x86_64-linux"."url"'

ARG USERNAME=antigravity
ARG USER_UID=1002
ARG USER_GID=$USER_UID

ENV ANTIGRAVITY_INSTALL_DIR="/home/$USERNAME/.local/share/antigravity"
ENV PATH="$ANTIGRAVITY_INSTALL_DIR:$PATH"

RUN mkdir -p /etc/apt/keyrings && \
    apt upgrade && apt update -y && \
    apt install -y neovim curl gpg git htop jq ripgrep sudo && \
    curl -o /root/chrome.deb 'https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb' && \
    apt install -y /root/chrome.deb && \
    rm /root/chrome.deb && \
    groupadd --gid $USER_GID $USERNAME && \
    useradd --uid $USER_UID --gid $USER_GID -m -s /bin/bash $USERNAME && \
    usermod -aG sudo $USERNAME && \
    echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers && \
    chmod 0440 /etc/sudoers

USER $USERNAME

RUN curl -fsSL "$VERSIONS_AT" | jq -r "$VERSIONS_JQ_KEY" | xargs curl -o /tmp/antigravity.tar.gz && \
    mkdir -p /home/$USERNAME/.local/share/antigravity && \
    tar -xzf /tmp/antigravity.tar.gz -C "$ANTIGRAVITY_INSTALL_DIR" --strip-components=1 && \
    rm /tmp/antigravity.tar.gz && \
    mkdir -p /home/$USERNAME/.config/antigravity

CMD ["/usr/bin/env", "bash", "-c", "sleep infinity"]
