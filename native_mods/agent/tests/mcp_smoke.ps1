$ErrorActionPreference = 'Stop'

$exe = Join-Path $PSScriptRoot '..\server\c3agent.exe'
if (-not (Test-Path $exe)) {
    throw "Build c3agent.exe first: native_mods\agent\build.bat"
}

$requests = @(
    '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18"}}'
    '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}'
    '{"jsonrpc":"2.0","id":3,"method":"ping","params":{}}'
    '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"available_options","arguments":{"producer_handle":1.5}}}'
)

$lines = @($requests | & $exe)
if ($LASTEXITCODE -ne 0) { throw "c3agent exited with $LASTEXITCODE" }
if ($lines.Count -ne $requests.Count) {
    throw "Expected $($requests.Count) JSON lines, got $($lines.Count)"
}

$messages = @($lines | ForEach-Object { $_ | ConvertFrom-Json })
if ($messages[0].result.serverInfo.name -ne 'c3agent') {
    throw 'initialize response has the wrong server name'
}
if (@($messages[1].result.tools).Count -lt 10) {
    throw 'tools/list returned an incomplete tool set'
}
if ($null -eq $messages[2].result) { throw 'ping did not return a result' }
if (-not $messages[3].result.isError) {
    throw 'invalid producer handle was not rejected'
}

Write-Host 'c3agent MCP smoke test OK'
