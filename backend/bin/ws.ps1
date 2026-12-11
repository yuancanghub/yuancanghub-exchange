$ErrorActionPreference = 'Stop'

$php = 'D:\ymkuzhan\php7.3.9nts\php.exe'
$root = Split-Path -Parent $PSScriptRoot
$entry = Join-Path $PSScriptRoot 'ws.php'
$huobiEntry = Join-Path $PSScriptRoot 'huobi.php'
$schedulerEntry = Join-Path $PSScriptRoot 'scheduler.php'

$roles = @(
    @('option', 'register'),
    @('swap', 'register'),
    @('option', 'gateway'),
    @('swap', 'gateway'),
    @('option', 'business'),
    @('swap', 'business')
)

$ports = [ordered]@{
    'option-register' = 1236
    'swap-register'   = 1238
    'option-gateway'  = 2346
    'swap-gateway'    = 2348
}

function Get-WsProcesses {
    Get-CimInstance Win32_Process -Filter "Name='php.exe'" | Where-Object { $_.CommandLine -match 'bin\\(ws|huobi|scheduler)\.php' }
}

function Show-Status {
    Write-Host '--- 进程 ---'
    $procs = Get-WsProcesses
    if (-not $procs) {
        Write-Host '无运行中的 wss 进程'
    } else {
        foreach ($p in $procs) {
            if ($p.CommandLine -match 'huobi\.php') {
                $role = 'huobi market'
            } elseif ($p.CommandLine -match 'scheduler\.php') {
                $role = 'scheduler'
            } else {
                $role = ($p.CommandLine -split '\s+')[-2..-1] -join ' '
            }
            Write-Host ('PID {0,-6} {1}' -f $p.ProcessId, $role)
        }
    }
    Write-Host '--- 端口 ---'
    foreach ($name in $ports.Keys) {
        $listening = Get-NetTCPConnection -LocalPort $ports[$name] -State Listen -ErrorAction SilentlyContinue
        if ($listening) {
            Write-Host ('{0,-16} {1} 监听中' -f $name, $ports[$name])
        } else {
            Write-Host ('{0,-16} {1} 未监听' -f $name, $ports[$name])
        }
    }
}

function Start-Ws {
    $running = Get-WsProcesses
    foreach ($r in $roles) {
        $service = $r[0]
        $role = $r[1]
        $name = "$service-$role"
        $exists = $running | Where-Object { $_.CommandLine -match "ws\.php\s+$service\s+$role\s*$" }
        if ($exists) {
            Write-Host "[跳过] $name 已在运行 PID=$($exists.ProcessId)"
            continue
        }
        $result = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{
            CommandLine      = "`"$php`" `"$entry`" $service $role"
            CurrentDirectory = $root
        }
        if ($result.ReturnValue -eq 0) {
            Write-Host "[启动] $name PID=$($result.ProcessId)"
        } else {
            Write-Host "[失败] $name 返回码 $($result.ReturnValue)"
        }
        Start-Sleep -Milliseconds 1000
    }

    $huobiRunning = $running | Where-Object { $_.CommandLine -match 'huobi\.php' }
    if ($huobiRunning) {
        Write-Host "[跳过] huobi-market 已在运行 PID=$($huobiRunning.ProcessId)"
    } else {
        $result = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{
            CommandLine      = "`"$php`" `"$huobiEntry`""
            CurrentDirectory = $root
        }
        if ($result.ReturnValue -eq 0) {
            Write-Host "[启动] huobi-market PID=$($result.ProcessId)"
        } else {
            Write-Host "[失败] huobi-market 返回码 $($result.ReturnValue)"
        }
    }

    $schedulerRunning = $running | Where-Object { $_.CommandLine -match 'scheduler\.php' }
    if ($schedulerRunning) {
        Write-Host "[跳过] scheduler 已在运行 PID=$($schedulerRunning.ProcessId)"
    } else {
        $result = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{
            CommandLine      = "`"$php`" `"$schedulerEntry`""
            CurrentDirectory = $root
        }
        if ($result.ReturnValue -eq 0) {
            Write-Host "[启动] scheduler PID=$($result.ProcessId)"
        } else {
            Write-Host "[失败] scheduler 返回码 $($result.ReturnValue)"
        }
    }

    Start-Sleep -Seconds 3
    Show-Status
}

function Stop-Ws {
    $procs = Get-WsProcesses
    if (-not $procs) {
        Write-Host '未发现运行中的 wss 进程'
        return
    }
    foreach ($p in $procs) {
        Stop-Process -Id $p.ProcessId -Force -ErrorAction SilentlyContinue
        Write-Host "[停止] PID=$($p.ProcessId)"
    }
}

switch ($args[0]) {
    'start' { Start-Ws }
    'stop' { Stop-Ws }
    'restart' { Stop-Ws; Start-Sleep -Seconds 1; Start-Ws }
    'status' { Show-Status }
    default { Write-Host '用法: ws.bat {start|stop|restart|status}' }
}
