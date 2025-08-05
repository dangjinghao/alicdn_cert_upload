# alicdn_cert_upload

借助aliyun CLI自动上传证书到阿里云CDN。

## 需求

- 安装阿里云客户端并用root用户通过`aliyun configure`成功配置，在root目录下生成了aliyun CLI的配置文件。
- jq程序。

## 配置

至少需要在脚本中填写以下部分：

- KEY_PATH
- CRT_PATH
- DOMAIN_LIST

否则无法正常运行。

## 其他

可以通过传递region/access key/access key secret的方式来操作aliyun CLI，代码有注释一个基于此的操作。但是需要修改一部分源码。

若本程序出现问题，欢迎提交issue和pull request。
