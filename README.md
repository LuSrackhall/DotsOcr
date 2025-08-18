# Step 0. 安装Pixi包管理器

要安装 pixi，您可以在终端中运行以下命令:

* 可以使用 curl

  ```bash
  curl -fsSL https://pixi.sh/install.sh | sh
  ```

  或者

  可以使用 wget：

  ```bash
  wget -qO- https://pixi.sh/install.sh | sh
  ```

# Step 1. 环境部署

* 下载当前依赖管理仓库到本地, 并进入此仓库

  ```bash
  git clone https://github.com/LuSrackhall/DotsOcr.git
  ```

  ```bash
  cd DotsOcr
  ```

* 下载dots.ocr源码仓库到本地
  
  ```bash
  git clone https://github.com/rednote-hilab/dots.ocr.git
  ```

* 安装所有环境依赖
  `注意, 如果您不使用vllm进行部署, 则可以注释掉本仓库中pixi.toml中的相关配置, 以降低安装时间。`

  ```bash
  pixi i
  ```
  
* 下载模型权重

  * 激活虚拟环境

    ```bash
    pixi shell
    ```

  * 进入dots.ocr的源码仓库目录

    ```bash
    cd dots.ocr 
    ```
  
  * 下载模型权重

    ```bash
    python tools/download_model.py
    ```

    or
  
    ```bash
    python tools/download_model.py --type modelscope
    ```

# 部署与使用

至此, 环境依赖及模型权重均以备好, 后续步骤请依据[dots.ocr官方仓库](https://github.com/rednote-hilab/dots.ocr)进行。
> 若Step 1 和 Step 2 的步骤您懒得手动执行, 可以考虑使用本仓库目录下的Dockerfile进行自动构建, 并同样参考官方仓库进行后续使用。

