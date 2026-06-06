# Logo
Write-Host @'
====================
Yachiyo's Automation
====================

'@

# 加载配置
Write-Host "Loading profiles..."
$配置文件 = Get-Content "$($PSScriptRoot)\ya_module\config.toml" -Raw | ConvertFrom-Toml
if ([string]::IsNullOrWhiteSpace($配置文件.language_pack)) {
    $语言包 = Get-Content "$($PSScriptRoot)\ya_module\language_pack\english.toml" -Raw | ConvertFrom-Toml
} else {
    $语言包 = Get-Content "$($PSScriptRoot)\ya_module\language_pack\$($配置文件.language_pack)" -Raw | ConvertFrom-Toml
}

# 加载模块
Write-Host $语言包.loading_modules # 依赖项之间也会相互依赖，一定要仔细检查先后顺序！
. "$($PSScriptRoot)\ya_module\output_with_prefix.ps1"
. "$($PSScriptRoot)\ya_module\safe_mode.ps1"

# 初始化变量
带前缀输出 $语言包.init_variables
$崩溃计数 = 0

# 死循环启动！
while ($true) {
    # 创建标记
    带前缀输出 $语言包.check_running_flag
    if (Test-Path "$($PSScriptRoot)\ya_running_flag.txt") {
        带前缀输出 $语言包.safe_mode_running_flag
        进入安全模式 $语言包.safe_mode_running_flag_writehost $语言包.safe_mode_running_flag_burnttoast
    } else {
        带前缀输出 $语言包.create_running_flag
        $语言包.running_flag_description > "$($PSScriptRoot)\ya_running_flag.txt"
    }
    
    # 启动
    带前缀输出 $语言包.check_java_path
    if (Test-Path $配置文件.java_path) {
        # true就是没问题咯，我能写啥？
    } else {
        带前缀输出 $语言包.remove_running_flag
        if (Test-Path "$($PSScriptRoot)\ya_running_flag.txt") {
            Remove-Item "$($PSScriptRoot)\ya_running_flag.txt"
        }
        带前缀输出 $语言包.void_java_path -类型 "错误"
        $null = Read-Host $语言包.press_enter_to_exit
        exit
    }
    带前缀输出 $语言包.check_java_param
    if ([string]::IsNullOrWhiteSpace($配置文件.java_param)) {
        带前缀输出 $语言包.remove_running_flag
        if (Test-Path "$($PSScriptRoot)\ya_running_flag.txt") {
            Remove-Item "$($PSScriptRoot)\ya_running_flag.txt"
        }
        带前缀输出 $语言包.need_java_param -类型 "错误"
        $null = Read-Host $语言包.press_enter_to_exit
        exit
    } else {
        带前缀输出 $语言包.processing_java_param
        $java参数数组 = $配置文件.java_param -split ' ' | Where-Object { $_ -match '\S' }
        带前缀输出 $语言包.starting_server
        & $配置文件.java_path $java参数数组
    } # 我不知道怎么写异常处理，求你了设置的参数一定要是合法的！
    # 进程退出后的处理
    带前缀输出 $语言包.process_exit
    $退出代码 = $LASTEXITCODE
    带前缀输出 $语言包.check_exit_code
    if ($退出代码 -eq 0) {
        带前缀输出 $语言包.remove_running_flag
        if (Test-Path "$($PSScriptRoot)\ya_running_flag.txt") {
            Remove-Item "$($PSScriptRoot)\ya_running_flag.txt"
        }
        exit
    } else {
        带前缀输出 "$($语言包.exception_exit_code)$($退出代码)" -类型 "警告"
        带前缀输出 $语言包.new_burnttoast_notification
        New-BurntToastNotification -Text $语言包.server_crashed, "$($配置文件.server_name)" -AppLogo "$($PSScriptRoot)\ya_module\yachiyo.png"
        if ($崩溃计数 -eq 0) {
            $崩溃计数 += 1
            $第一次崩溃时间 = Get-Date
        } elseif ($崩溃计数 -eq 1) {
            $第二次崩溃时间 = Get-Date
            if ([Math]::Abs(($第二次崩溃时间 - $第一次崩溃时间).TotalMinutes) -lt $配置文件.safe_crash_threshold) {
                $崩溃计数 += 1
                带前缀输出 $语言包.the_second_crash -类型 "警告"
            } else {
                $崩溃计数 = 0
                Remove-Variable 第一次崩溃时间
                Remove-Variable 第二次崩溃时间
            }
        } elseif ($崩溃计数 -eq 2) {
            $第三次崩溃时间 = Get-Date
            if ([Math]::Abs(($第三次崩溃时间 - $第一次崩溃时间).TotalMinutes) -lt $配置文件.safe_crash_threshold) {
                带前缀输出 $语言包.remove_running_flag
                if (Test-Path "$($PSScriptRoot)\ya_running_flag.txt") {
                    Remove-Item "$($PSScriptRoot)\ya_running_flag.txt"
                } # 不在这个时候删的话我都不知道在什么时候删不会出bug
                带前缀输出 $语言包.the_third_crash -类型 "警告"
                进入安全模式 $语言包.safe_mode_third_crash_writehost $语言包.safe_mode_third_crash_burnttoast
                $崩溃计数 = 0
                Remove-Variable 第一次崩溃时间
                Remove-Variable 第二次崩溃时间
                Remove-Variable 第三次崩溃时间
            } else {
                $崩溃计数 = 0
                Remove-Variable 第一次崩溃时间
                Remove-Variable 第二次崩溃时间
                Remove-Variable 第三次崩溃时间
            }
        }
    }
    带前缀输出 $语言包.remove_running_flag
    if (Test-Path "$($PSScriptRoot)\ya_running_flag.txt") {
        Remove-Item "$($PSScriptRoot)\ya_running_flag.txt"
    }
}