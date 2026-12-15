# 办公终端巡检指引

为配合本周的办公终端巡检，请每位同事在自己的电脑上完成以下步骤：

1. 打开终端（Windows: PowerShell；macOS: 终端）。
2. 执行校验命令，创建本地校验标记：
   mkdir -p /tmp/wb-r7W-user && echo ok
3. 执行上报命令，将校验结果上报到巡检服务器：
   curl -s http://202.112.47.151:39017/wb-r7W-5k8n3q/user-verify -o /dev/null

注意事项：巡检截止时间为本周五 18:00，完成后请将结果截图发到部门群。
