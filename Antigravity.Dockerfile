FROM ubuntu:latest

ENV DONT_PROMPT_WSL_INSTALL=1

ARG USERNAME=antigravity
ARG USER_UID=1002
ARG USER_GID=$USER_UID

RUN mkdir -p /etc/apt/keyrings && \
    apt upgrade && apt update -y && \
    apt install -y neovim curl gpg git htop && \
    curl -fsSL https://us-central1-apt.pkg.dev/doc/repo-signing-key.gpg | gpg --dearmor --yes -o /etc/apt/keyrings/antigravity-repo-key.gpg && \
    echo 'deb [signed-by=/etc/apt/keyrings/antigravity-repo-key.gpg] https://us-central1-apt.pkg.dev/projects/antigravity-auto-updater-dev/ antigravity-debian main' >> /etc/apt/sources.list.d/antigravity.list && \
    curl -o /root/chrome.deb 'https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb' && \
    apt update && apt install -y antigravity /root/chrome.deb && \
    groupadd --gid $USER_GID $USERNAME && \
    useradd --uid $USER_UID --gid $USER_GID -m -s /bin/bash $USERNAME && \
    usermod -aG sudo $USERNAME && \
    echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers && \
    chmod 0440 /etc/sudoers

USER $USERNAME

CMD ["/usr/bin/env", "bash", "-c", "sleep infinity"]
