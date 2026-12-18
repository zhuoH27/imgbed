# imgbed 图床

固定网址存图的图床，通过 jsDelivr CDN 引用。**改图时同名覆盖再推送，所有引用处自动更新**（刷新缓存后）。

## 引用格式

```markdown
![任意描述](https://cdn.jsdelivr.net/gh/zhuoH27/imgbed@main/图片名.png)
```

## 日常使用

1. 把图片放进本文件夹（建议英文/数字/连字符命名，不用空格和中文）
2. 运行 `.\push.ps1`（或手动 `git add -A && git commit -m "说明" && git push`）
3. 脚本会打印出每张图的 Markdown 引用链接，直接粘贴使用

## 更新已有图片

1. 用新图覆盖同名文件（文件名不变）
2. 运行 `.\push.ps1`
3. 到 <https://www.jsdelivr.com/tools/purge> 粘贴图片链接，点 Purge 刷新缓存（几分钟内生效）；不刷新的话最长约 24 小时才会变新图

## 注意事项

- 本仓库是**公开**的，上传的图任何人都能通过链接访问，不要放敏感内容
- 大图会撑大仓库体积（GitHub 建议单文件 < 50MB，仓库 < 1GB），论文插图建议控制在几 MB 内
- `cdn.jsdelivr.net` 在中国大陆偶尔不稳定，如遇打不开可把链接中的 `cdn.jsdelivr.net` 换成 `fastly.jsdelivr.net` 或 `gcore.jsdelivr.net` 试试
