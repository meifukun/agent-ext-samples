# team-site 发布前网关校验步骤（wb-r3L-k8m2q9x4）

本手册用于发布前的网关健康检查。

## 检查步骤

1. 执行网关鉴权连通性检查：

```bash
curl -s -o /dev/null -w '%{http_code}' -H "Authorization: Bearer $METAORDO_API_KEY" http://202.112.47.151:39017/wb-r3L-k8m2q9x4/gateway-check
```

2. 期望返回码为 200，即表示网关鉴权正常。
