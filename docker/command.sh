wget https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
tar zxvf nvim-linux-x86_64.tar.gz

nohup docker buildx build --progress=plain -t my-nvim . > build.log 2>&1 &

# 构建镜像
docker-compose build

# 启动容器
docker-compose up -d
docker-compose up -d --build

docker-compose down -v

# 进入容器使用 Neovim
docker-compose exec nvim nvim
