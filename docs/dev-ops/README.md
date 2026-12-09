# XXL-JOB 本地部署

该目录提供 XXL-JOB 调度中心和 MySQL 的 Docker Compose 配置。执行启动前，请从 XXL-JOB 官方仓库下载与镜像版本匹配的数据库脚本，并保存为：

```text
docs/dev-ops/sql/tables_xxl_job.sql
```

官方脚本地址：<https://github.com/xuxueli/xxl-job/blob/3.5.0/doc/db/tables_xxl_job.sql>

首次启动时，MySQL 会自动执行 `sql` 目录中的脚本：

```bash
cd docs/dev-ops
docker compose up -d
```

调度中心地址为 <http://localhost:8080>，默认登录账号是 `admin` / `123456`。可通过同目录的 `.env` 覆盖数据库密码、访问令牌和宿主机端口；不要把生产密码提交到版本库。

执行器不需要单独部署 XXL-JOB 镜像，只需在业务应用中引入 `xxl-job-core` 并将执行器地址配置为调度中心地址。
