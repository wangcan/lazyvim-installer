# 第一阶段：构建 Neovim（使用 Ubuntu）
FROM ubuntu:24.04 AS builder

# 安装编译依赖
RUN apt-get update && apt-get install -y \
    autoconf \
    automake \
    cmake \
    curl \
    g++ \
    gettext \
    git \
    libtool \
    make \
    ninja-build \
    pkg-config \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# 克隆 Neovim 源码（或从本地复制）
# 如果从本地复制，确保 neovim 目录在构建上下文中
COPY neovim /tmp/neovim
WORKDIR /tmp/neovim

# 编译安装（使用 nightly 分支）
RUN git checkout nightly \
    && make CMAKE_BUILD_TYPE=RelWithDebInfo CMAKE_INSTALL_PREFIX=/usr/local \
    && make install \
    && strip /usr/local/bin/nvim

# 第二阶段：运行时环境（同样使用 Ubuntu）
FROM ubuntu:24.04 AS stage-1

# 避免交互式提示
ENV DEBIAN_FRONTEND=noninteractive

# 安装运行时依赖 + 最新版本的工具
RUN apt-get update && apt-get install -y --no-install-recommends \
    unzip \
    gzip \
    git \
    bash \
    curl \
    clang \
    libstdc++6 \
    libunwind-dev \
    ncurses-term \
    file \
    ca-certificates \
    # ---- 新增工具 ----
    # 1. Python（Ubuntu 24.04 自带 Python 3.12，额外安装 pip）
    python3 \
    python3-pip \
    python3-venv \
    # 2. Java（OpenJDK 21 LTS）
    openjdk-21-jdk \
    # 3. PHP 8.4（通过 ondrej/php PPA 获取最新版）
    software-properties-common \
    && add-apt-repository ppa:ondrej/php -y \
    && apt-get update \
    && apt-get install -y php8.4 php8.4-cli php8.4-common php8.4-curl php8.4-mbstring php8.4-xml php8.4-zip \
    # 4. Node.js 22 LTS + npm（通过 NodeSource）
    && curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y nodejs \
    # 清理缓存
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    # 5. 全局安装 Composer（最新版）
    && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer \
    # 6. 全局安装 pnpm（通过 npm）
    && npm install -g pnpm

# 创建软链接（方便直接使用）
RUN ln -s /usr/local/bin/nvim /usr/bin/nvim

# 复制构建好的 Neovim 文件（从 builder 阶段）
COPY --from=builder /usr/local /usr/local/

# 设置工作目录（使用 root，放在 /workspace 下）
WORKDIR /workspace

# 验证安装（可选）
RUN php --version \
    && composer --version \
    && node --version \
    && npm --version \
    && pnpm --version \
    && java -version \
    && python3 --version \
    && pip3 --version \
    && nvim --version

# 默认命令
CMD ["/usr/local/bin/nvim"]
