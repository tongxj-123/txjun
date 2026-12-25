# txjun
txjun1234

## 说明
这是一个用于测试 GitHub 连接、文件读写与提交流程的仓库。

## 文件
- `hello.txt`：用于验证新增文件与提交
- `tests/verify_repo.sh`：校验基础文件与提交历史的自检脚本
- `.gitignore`：忽略系统与编辑器临时文件

## 自检
在仓库根目录运行：

```sh
sh tests/verify_repo.sh
```

全部通过时输出 `All checks passed.` 并返回退出码 0。
