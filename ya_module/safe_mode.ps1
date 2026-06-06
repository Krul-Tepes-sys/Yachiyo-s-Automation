function 进入安全模式 {
    param (
        $writeHost内容,
        $windows通知内容
    )
    带前缀输出 "$($writeHost内容)" -类型 "警告"
    if ($null -eq $windows通知内容) {
        # 好问题！我能在这写啥？
    } else {
        New-BurntToastNotification -Text $语言包.safe_mode, "$($配置文件.server_name)", "$($windows通知内容)" -AppLogo "$($PSScriptRoot)\yachiyo.png"
    }
    while ($true) {
        $用户输入 = Read-Host $语言包.continue_or_exit
        if ($用户输入 -eq "C") {
            break
        } elseif ($用户输入 -eq "E") {
            exit
        } else {
            continue
        }
    }
}