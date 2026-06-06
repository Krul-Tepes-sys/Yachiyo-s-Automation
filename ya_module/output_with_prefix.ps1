function 带前缀输出 {
    param (
        $内容,
        $类型 = "信息"
    )
    $时间前缀 = Get-Date -Format "[HH:mm:ss]"
    Write-Host "$($时间前缀) " -NoNewline
    if (-not [string]::IsNullOrWhiteSpace($配置文件.server_name)) {
        Write-Host "[$($配置文件.server_name)] " -NoNewline
    }
    if ($类型 -eq "信息") {
        $类型前缀 = "[INFO]"
    } elseif ($类型 -eq "警告") {
        $类型前缀 = "[WARN]"
    } elseif ($类型 -eq "错误") {
        $类型前缀 = "[ERROR]"
    } else {
        $类型前缀 = "[INFO]"
    }
    Write-Host "$($类型前缀) " -NoNewline
    Write-Host "$($内容)"
}