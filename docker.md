---
type: Learning
Status: In progress
date: 2026-08-14
tags: [devops/docker]
---
# Docker

[[https://ithelp.ithome.com.tw/articles/10340821](https://ithelp.ithome.com.tw/articles/10340821)]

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
