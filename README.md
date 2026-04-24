# mycfpass

适用于 VPS / Docker / GHCR 部署的 mypass 版本。

## 特性

- 去除 Hugging Face Spaces / Dataset 云同步依赖
- 使用本地持久化目录 `/data`
- 支持 Web 与 Scheduler 双角色容器部署
- 支持 GitHub Actions 自动发布到 GHCR

## 本地目录持久化

所有配置、日志、截图、cookie、任务状态统一保存在 `DATA_DIR`（默认 `/data`）。

## Docker Compose 部署

```bash
cp .env.example .env
mkdir -p data
docker compose pull
docker compose up -d
```

访问：

- `http://你的VPSIP:7860`

## 直接 docker run

### Web

```bash
docker run -d   --name mycfpass-web   -p 7860:7860   --env-file .env   -e APP_ROLE=web   -v $(pwd)/data:/data   ghcr.io/yilovesky/mycfpass:latest
```

### Scheduler

```bash
docker run -d   --name mycfpass-scheduler   --env-file .env   -e APP_ROLE=scheduler   -v $(pwd)/data:/data   ghcr.io/yilovesky/mycfpass:latest
```
