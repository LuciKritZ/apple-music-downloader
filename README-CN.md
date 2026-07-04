# Apple Music ALAC / 杜比全景声下载器

[English](./README.md) | [简体中文](./README-CN.md)

> **注意：** 本项目构建在 [zhaarey/apple-music-downloader](https://github.com/zhaarey/apple-music-downloader) 分支仓库的原创作者和维护者的出色工作之上。

---

## ⚠️ 前置要求

**必须首先安装：**

- **[MP4Box](https://gpac.io/downloads/gpac-nightly-builds/)** - 确保已正确添加到环境变量
- **[am-wrapper](https://github.com/LuciKritZ/am-wrapper)** - 解密服务必须在使用前运行。
  ```bash
  curl -fsSL https://raw.githubusercontent.com/LuciKritZ/am-wrapper/main/install.sh | bash
  ```

**可选（用于 MV 下载）：**

- **[mp4decrypt](https://www.bento4.com/downloads/)**

---

## ✨ 功能特性

1. **内嵌封面和 LRC 歌词** - 需要 `media-user-token`（见下方说明）
2. **逐词与未同步歌词** 支持
3. **歌手专辑下载** - 自动下载歌手的所有专辑
   ```bash
   go run main.go https://music.apple.com/us/artist/taylor-swift/159260351 --all-album
   ```
4. **流式解密** - 使用 Sendy McSenderson 的代码实现边下载边解密，解决大文件解密时内存不足问题
5. **MV 下载** - 需要安装 mp4decrypt
6. **交互式搜索** - 支持方向键导航搜索结果
   ```bash
   go run main.go --search [song/album/artist] "search_term"
   ```

---

## 🎵 支持的音频格式

| 格式           | 描述                    | 需要订阅 |
| -------------- | ----------------------- | -------- |
| `alac`         | audio-alac-stereo       | ✅       |
| `ec3`          | audio-atmos / audio-ec3 | ✅       |
| `aac`          | audio-stereo            | ✅       |
| `aac-lc`       | audio-stereo            | ✅       |
| `aac-binaural` | audio-stereo-binaural   | ✅       |
| `aac-downmix`  | audio-stereo-downmix    | ✅       |
| `MV`           | 音乐视频                | ✅       |

> **注意：** 对于 `aac-lc`、`MV` 和 `歌词`，必须提供有效订阅的 `media-user-token`。

---

## 📦 自动安装 (推荐)

您可以使用提供的安装脚本自动安装 `amdl` 和 `am-wrapper` 解密服务。
此脚本将编译下载器，将二进制文件安装到您的路径 (`~/.local/bin`)，并配置您的全局设置。

```bash
chmod +x setup.sh
./setup.sh
```
安装完成后，您可以直接在任何目录中使用 `amdl` 命令，而无需使用 `go run main.go`。

---

## 🚀 使用方法

### 本地运行 (Go)

1. 确保 [wrapper](https://github.com/LuciKritZ/am-wrapper) 解密程序正在运行

2. **下载专辑：**

   ```bash
   go run main.go https://music.apple.com/us/album/whenever-you-need-somebody-2022-remaster/1624945511
   ```

3. **下载单曲：**

   ```bash
   go run main.go --song https://music.apple.com/us/album/never-gonna-give-you-up-2022-remaster/1624945511?i=1624945512
   # 或
   go run main.go https://music.apple.com/us/song/you-move-me-2022-remaster/1624945520
   ```

4. **交互式选择：**

   ```bash
   go run main.go --select https://music.apple.com/us/album/whenever-you-need-somebody-2022-remaster/1624945511
   ```

   输入以空格分隔的曲目编号。

5. **下载播放列表：**

   ```bash
   go run main.go https://music.apple.com/us/playlist/taylor-swift-essentials/pl.3950454ced8c45a3b0cc693c2a7db97b
   # 或
   go run main.go https://music.apple.com/us/playlist/hi-res-lossless-24-bit-192khz/pl.u-MDAWvpjt38370N
   ```

6. **杜比全景声：**

   ```bash
   go run main.go --atmos https://music.apple.com/us/album/1989-taylors-version-deluxe/1713845538
   ```

7. **AAC 格式：**

   ```bash
   go run main.go --aac https://music.apple.com/us/album/1989-taylors-version-deluxe/1713845538
   ```

8. **查看音质信息：**

   ```bash
   go run main.go --debug https://music.apple.com/us/album/1989-taylors-version-deluxe/1713845538
   ```

9. **生成 M3U8 播放列表：**
   ```bash
   go run main.go --save-m3u8-playlist https://music.apple.com/us/playlist/taylor-swift-essentials/pl.3950454ced8c45a3b0cc693c2a7db97b
   ```
   > **注意：** 您也可以在 `config.yaml` 中设置 `create-m3u8-file: true` 和 `playlists-save-folder` 来自动为所有播放列表生成 `.m3u8` 文件。

📖 [中文教程 - 详见方法三](https://telegra.ph/Apple-Music-Alac%E9%AB%98%E8%A7%A3%E6%9E%90%E5%BA%A6%E6%97%A0%E6%8D%9F%E9%9F%B3%E4%B9%90%E4%B8%8B%E8%BD%BD%E6%95%99%E7%A8%8B-04-02-2)

---

## 📝 获取 media-user-token（用于歌词）

1. 打开 [Apple Music](https://music.apple.com) 并登录
2. 打开开发者工具（F12）
3. 导航到 `Application → Storage → Cookies → https://music.apple.com`
4. 找到名为 `media-user-token` 的 Cookie 并复制其值
5. 将该值粘贴到 `config.yaml` 中的 `media-user-token` 设置项
6. 保存文件并启动脚本

---

## 🌐 获取翻译和发音歌词（Beta）

> **注意：** 此功能目前处于测试阶段。

1. 打开 [Apple Music Beta](https://beta.music.apple.com) 并登录
2. 打开开发者工具（F12），切换到 **Network** 标签页
3. 搜索支持翻译/发音歌词的歌曲（推荐 K-Pop 歌曲）
4. 按 **Ctrl+R** 刷新页面，让开发者工具捕获网络数据
5. 播放歌曲并点击歌词按钮 - 查找名为 `syllable-lyrics` 的请求
6. 停止录制（点击左上角红色圆圈按钮），然后选择 **Fetch/XHR** 标签
7. 点击 `syllable-lyrics` 请求查看详情
8. 找到包含以下格式的 URL：`.../syllable-lyrics?l=<language_code>&extend=ttmlLocalizations`
9. 复制语言值并粘贴到 `config.yaml` 中
10. **可选：** 如需禁用发音，在 config.yaml 中移除对应值：`...%5D=<remove_this_value>&extend...`
11. 保存并照常运行脚本

---

## 👏 特别鸣谢

- **[zhaarey](https://github.com/zhaarey)** - 提供 [最初的 apple-music-downloader 项目](https://github.com/zhaarey/apple-music-downloader)
- **chocomint** - 编写 `agent-arm64.js`

---
