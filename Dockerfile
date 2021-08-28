FROM debian

RUN apt-get update && \
    apt-get install -y \
        build-essential \
        texlive-fonts-extra \
        texlive-lang-portuguese \
        wget

WORKDIR /latex