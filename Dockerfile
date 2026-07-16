# syntax=docker/dockerfile:1.7

ARG BASE_IMAGE=ghcr.io/openai/codex-universal:latest
FROM ${BASE_IMAGE}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    TZ=Etc/UTC \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1 \
    PYTHONUNBUFFERED=1 \
    PLAYWRIGHT_BROWSERS_PATH=/opt/playwright-browsers \
    CODEX_ENV_PYTHON_VERSION=3.12 \
    CODEX_ENV_NODE_VERSION=22 \
    CODEX_ENV_RUST_VERSION=1.94.0 \
    CODEX_ENV_GO_VERSION=1.25.1 \
    CODEX_ENV_JAVA_VERSION=21 \
    CODEX_ENV_RUBY_VERSION=3.4.4 \
    CODEX_ENV_PHP_VERSION=8.4

RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt-get update && apt-get install -y --no-install-recommends \
      bash-completion zsh fish tmux screen htop less man-db tree file locales \
      nano vim neovim \
      shellcheck gdb valgrind strace ltrace clang-format clang-tidy \
      autoconf automake libtool meson scons \
      patch diffutils dos2unix \
      p7zip-full zstd brotli cabextract unrar-free \
      iproute2 net-tools socat traceroute nmap whois \
      postgresql-client default-mysql-client redis-tools \
      texlive-base texlive-binaries texlive-latex-base \
      texlive-latex-recommended texlive-latex-extra texlive-fonts-recommended \
      texlive-pictures texlive-xetex latexmk lmodern \
      pandoc libreoffice \
      poppler-utils qpdf ghostscript mupdf-tools \
      imagemagick inkscape graphviz \
      ffmpeg libimage-exiftool-perl mediainfo \
      tesseract-ocr tesseract-ocr-eng tesseract-ocr-vie \
      fonts-dejavu fonts-liberation fonts-noto-core fonts-noto-cjk \
      fonts-noto-color-emoji fonts-noto-mono \
      python3-venv python3-dev \
      xvfb xauth dbus-x11 \
    && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/agent-venv \
    && /opt/agent-venv/bin/python -m pip install --upgrade pip setuptools wheel \
    && /opt/agent-venv/bin/python -m pip install \
      ipython jupyterlab \
      pytest pytest-cov hypothesis \
      ruff black mypy \
      numpy pandas scipy sympy \
      matplotlib seaborn plotly \
      pillow opencv-python-headless scikit-image \
      requests httpx aiohttp beautifulsoup4 lxml html5lib \
      pydantic sqlalchemy duckdb polars pyarrow \
      openpyxl xlsxwriter odfpy \
      python-docx python-pptx \
      pypdf pymupdf pdfplumber reportlab weasyprint \
      pytesseract camelot-py tabula-py \
      markdown pyyaml rich typer tqdm \
      playwright \
    && /opt/agent-venv/bin/playwright install --with-deps chromium \
    && chmod -R a+rX /opt/agent-venv /opt/playwright-browsers \
    && ln -s /opt/agent-venv/bin/python /usr/local/bin/agent-python \
    && ln -s /opt/agent-venv/bin/pip /usr/local/bin/agent-pip \
    && ln -s /opt/agent-venv/bin/jupyter /usr/local/bin/agent-jupyter \
    && ln -s /opt/agent-venv/bin/playwright /usr/local/bin/agent-playwright

COPY AGENTS.md /workspace/AGENTS.md

WORKDIR /workspace

CMD ["bash"]
