WGPT 一键启动脚本（持久化环境版）
# 功能：配置 Conda 环境变量 + 激活 lawgpt 环境 + 启动 WebUI + 国内镜像加速

# 1. 配置 Conda 环境变量（避免每日清空后失效）
echo "正在配置 Conda 环境变量..."
echo "export PATH=/mnt/workspace/miniconda3/bin:$PATH" >> ~/.bashrc
echo "source /mnt/workspace/miniconda3/bin/activate" >> ~/.bashrc
source ~/.bashrc

# 2. 启用 Hugging Face 国内镜像（加速模型下载）
echo "正在配置国内镜像源..."
export HF_ENDPOINT=https://hf-mirror.com

# 3. 激活 lawgpt 虚拟环境
echo "正在激活 lawgpt 环境..."
conda activate lawgpt-new

# 4. 启动 LaWGPT WebUI
# echo "正在启动 WebUI...（启动成功后按提示配置 DSW 端口转发）"
# bash scripts/webui.sh
