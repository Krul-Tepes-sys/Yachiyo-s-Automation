# YACHIYO'S AUTOMATION
为Minecraft服务器打造的自动化小工具，基于PowerShell

## 功能
- 针对开机自启的服务端设计（需要自行添加启动项）
- 崩服自动重启
- 防循环崩服，15分钟内连崩三次触发保护（可自定义时间）
- 防循环死机，服务端问题导致电脑死机，重启后不会再次开服导致死机
- 多语言支持
- 全配置化驱动，通用所有MC服务端
- 通过Windows通知报告问题
- 支持标记服务器名，单机多服务端管理友好

## 依赖项
- 标注的版本只是作者正在用的，不一定非要该版本
- PowerShell 7.6.2（不是Windows Powershell）
- PSToml 0.5.0
- BurntToast 1.1.0

## 使用方法
### 安装依赖项
ℹ️如果你是知道怎么装上面那些依赖项的大佬，那你可以不用看这一节了
1. `右键->在终端中打开` / `WIN+R->cmd->回车` / `WIN+R->powershell->回车`
2. 安装PowerShell（winget用不了的去浏览器下安装包吧）
```
winget install Microsoft.PowerShell
```
3. `WIN+R->pwsh->回车`
4. 安装模块
```powershell
Install-Module -Name PSToml
```
```powershell
Install-Module -Name BurntToast
```
5. 完成！
### 安装本体
1. 找到右上角区域的「Code」展开点「Download ZIP」下载压缩包
2. 解压到你的服务端根目录（.git、.gitignore、LICENSE、readme.md这些可以不要）
3. 打开「ya_module\config.toml」进行配置，示例：
```toml
# 语言包，不填默认为english.toml
language_pack = "simplified_chinese.toml"
# 服务器名，用于在终端和Windows通知里标记
server_name = "GregTech Leisure 1.4.5.1"
# Java路径，要具体到java.exe的完整路径
java_path = "C:\\Users\\Kaguya\\Appdata\\Local\\Programs\\java\\graalvm_jdk_25.0.3+9.1\\bin\\java.exe"
# Java参数，在服务端原本的开服脚本（通常是.bat）里有，拷过来
java_param = "@user_jvm_args.txt @libraries/net/minecraftforge/forge/1.20.1-47.4.16/win_args.txt"
# 在（ ）分钟内崩溃三次进入安全模式
safe_crash_threshold = 15
```
4. 双击「ya_run.bat」，Enjoy！
5. （可选）为「ya_run.bat」设置开机自启动

## 许可证
GPLv3

## 其它说明
- 除简体中文外，其它语言是由AI翻译的
- 「yachiyo.png」来自电影《超时空辉夜姬》在约24:16处截的图