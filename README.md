# ansible-devops

通过 ansible 配置 jar 服务器运行环境。

## 基本步骤

- 安装 ansible 工具：`brew install ansible`
- 下载本 repo 到工作目录：~/work/somewhere/
- 将 jar 文件放入 ~/work/somewhere/files/ 中
- 进入 ~/work/somewhere/，
  - 编辑 inventories/hosts，在 `[servers]` 一节中加入远程服务器列表
    要求，远程服务器能够通过 ssh key 正确登录。
    如果需要登录参数，参考 Ansible 手册为其编写。
  - 编辑 site.yml，
  - 编辑 vars/data.yml，建立 jar - service - server 映射关系
  - 运行部署脚本 `make deploy`

## 在部署服务器上执行本脚本

- 安装 ansible 工具：`sudo apt-get install ansible`
  确认 `ansible-playbook` 能够被正确运行
- 下载本 repo 到工作目录：~/work/somewhere/
- 构造命令行参数，完成调用

### 命令行接口

可以直接构造命令行参数来调用 `site.yml`，从而完成一组 jars 的批量上传和部署：

```bash
ansible-playbook -i 'server01,server02' site.yaml -e '{
  "services": {
    "list": [
      {
        "jar_file": "/opt/zhuli-deploy-job/winstone-0.9.10.jar",
        "app_name": "winstone",
        "service_name": "winstone",
        "jar_port": 7221,
        "args": "--webroot /tmp",
        "validate_certs": "no",
        "host": "server01"
      },
      {
        "jar_file": "/opt/zhuli-deploy-job/fusion-0.9.10.jar",
        "app_name": "fusion",
        "service_name": "fusion",
        "jar_port": 7301,
        "args": "",
        "jvm_opts": "",
        "validate_certs": "no",
        "host": "server02"
      }
    ]
  }
}'
```

### hosts / inventories

默认情况下，我们认为目标服务器将能够被直接 SSH 登录（从部署服务器）。

如果目标服务器需要额外参数才能完成 SSH 登录，那么你需要一个 inventory.ini 文件来提供这些附加参数。例如：

```ini
other1.example.com     ansible_connection=ssh        ansible_ssh_user=mpdehaan
other2.example.com     ansible_connection=ssh        ansible_ssh_user=mdehaan
```

请参考：[Inventory檔案 — ansible中文權威指南 1.0.1 documentation](https://chusiang.github.io/ansible-docs-translate/intro_inventory.html)

此时，命令行接口调用方法如下：

```bash
ansible-playbook -i inventory.ini site.yaml -e '{
  "services": {
    "list": [
      ...
    ]
  }
}'
```

## LICENSE

Apache 2.0
