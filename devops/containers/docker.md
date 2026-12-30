---
type: Learning
belongs_to: "[[devops/devops-學習索引]]"
Status: In progress
date: 2026-08-14
tags: [devops/docker]
---
# Docker

[[https://ithelp.ithome.com.tw/articles/10340821](https://ithelp.ithome.com.tw/articles/10340821)]

[https://kucw.io/blog/docker-command/](https://kucw.io/blog/docker-command/)

[https://calpa.me/blog/github-actions-docker-image-deployment/](https://calpa.me/blog/github-actions-docker-image-deployment/)

### Image (映像檔)

### 指令

- docker image pull - 拉取image
- docker image ls - 查看image
- docker image rm [ID] - 刪除image
- docker image prune - 刪除當下沒有容器的映像檔
- docker container create {各種參數} {映像檔 id | 映像檔名稱:標籤}

```bash
docker container create --name MyDockerTutorial -p 80:80 3e43
```

> **--name MyDockerTutorial**：將容器取名為「MyDockerTutorial」。
> **-p 80:80**：將主機在 80 port 收到的請求，轉發給容器的 80 port。左邊是主機，右邊則是容器的 port。
> **3e43**：用來辨認映像檔的 id。此處亦可寫成「getting-started:latest」。

- docker container ls -a -查看所有容器
- docker ps -a：查看所有 container 的運行狀態
- docker container rm {容器 id | 容器名稱} - 刪除容器
- docker container prune -f -強制刪除停止中的容器
- docker container start {容器 id | 容器名稱} - 啟動
- docker container stop {容器 id | 容器名稱} - 停止

合併指令

- docker container run {各種參數} {映像檔 id | 映像檔名稱:標籤} -建立容器後立即啟動

有下載image

```
docker container run -d --rm --name MyDockerTutorial -p 80:80 3e4394f6b72f
```

> `-d`：讓該容器在背景運行。否則 command line 會被該容器給占用（需按 `Ctrl + C` 停止）。
> `--rm`：讓容器停止後，自動刪除。

沒有下載image

```
docker container run -d --rm --name MyDockerTutorial -p 80:80 docker/getting-started:latest
```

```
# pull: 從倉庫中拉取 image 下來
docker pull hello-world
docker pull hello-world:1.28

# run: 創建並運行 container（run 有許多參數可擴展，此處先略過沒介紹）
docker run hello-world:1.28

# start: 運行 container（以下的 f10ff7cdfb54 皆為 container id）
docker start f10ff7cdfb54

# stop: 結束 container
docker stop f10ff7cdfb54

# ps -a: 查看所有 container 的運行狀態
docker ps -a

# exec: 對正在運行的 container 下達指令
docker exec -it f10ff7cdfb54 /bin/bash  # 登入進該 container

# logs: 查看該 container 輸出的 log
docker logs f10ff7cdfb54
docker logs -f f10ff7cdfb54  # 持續列出最新的 log
docker logs -f --tail 10 f10ff7cdfb54  # 持續列出最新的 log，並且只顯示最後 10 筆

# inspect: 查看該 container 的詳細資訊
docker inspect f10ff7cdfb54

# rm: 刪除某個 container
docker rm f10ff7cdfb54

# rmi: 刪除某個 image
docker rmi 1c48965c5eed  # 根據 image id 刪除
docker rmi hello-world:1.28  # 根據 image name 和 tag 刪除

# images: 查看目前已下載了哪些 image
docker images
```

## DockerFile

[https://www.taki.com.tw/blog/dockerfile-best-practices/](https://www.taki.com.tw/blog/dockerfile-best-practices/)

Layer cache、lock file、Multi-stage build、縮小 runtime image、非 root、避免不必要檔案進 image

```
             Docker build
                  │
                  ▼
          ┌──────────────┐
          │ Stage 1 deps │
          └──────────────┘
                  │
            package.json
         package-lock.json
                  │
                  ▼
               npm ci
                  │
                  ▼
             node_modules
                  │
                  │
                  ▼
        ┌─────────────────┐
        │ Stage 2 builder │
        └─────────────────┘
                  │
           node_modules
                 +
            Source Code
                  │
                  ▼
            npm run build
                  │
                  ▼
               .output
                  │
                  │
                  ▼
        ┌─────────────────┐
        │ Stage 3 runner  │
        └─────────────────┘
                  │
            node:22-alpine
                 +
               .output
                  │
            USER = nuxt
                  │
                  ▼
  node .output/server/index.mjs
                  │
                  ▼
             Port 3000
                  │
                  ▼
              Nuxt 4
```

- docker build

![image.png](../../attachments/1786791651490-image.png)

![image.png](../../attachments/1786791807976-image.png)

[https://ithelp.ithome.com.tw/articles/10329119](https://ithelp.ithome.com.tw/articles/10329119)
