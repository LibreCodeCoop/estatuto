FROM ubuntu:26.04

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        make \
        latexmk \
        poppler-utils \
        texlive-fonts-extra \
        texlive-lang-polish \
        texlive-lang-portuguese \
        texlive-latex-extra \
        texlive-plain-generic \
        texlive-publishers \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /latex
CMD ["make", "build"]
