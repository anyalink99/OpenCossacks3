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
    '{"jsonrpc":"2.0","id":5,"method":"tools/call","params":{"name":"trade_resources","arguments":{"market_handle":1,"sell_resource":"wood","buy_resource":"wood","amount":100}}}'
    '{"jsonrpc":"2.0","id":6,"method":"tools/call","params":{"name":"build","arguments":{"worker_handles":[1],"building_sid":"eurgol","x":0,"z":0}}}'
    '{"jsonrpc":"2.0","id":7,"method":"tools/call","params":{"name":"build_mine","arguments":{"worker_handles":[1],"deposit_handle":0}}}'
    '{"jsonrpc":"2.0","id":8,"method":"tools/call","params":{"name":"execute_batch","arguments":{"commands":[]}}}'
    '{"jsonrpc":"2.0","id":9,"method":"tools/call","params":{"name":"optimize_peasants","arguments":{"max_builders":26}}}'
    '{"jsonrpc":"2.0","id":10,"method":"tools/call","params":{"name":"cancel_production","arguments":{"building_handles":[1],"unit_sid":"bad sid"}}}'
    '{"jsonrpc":"2.0","id":11,"method":"tools/call","params":{"name":"optimize_peasants","arguments":{"claim_radius":161}}}'
    '{"jsonrpc":"2.0","id":12,"method":"tools/call","params":{"name":"queue_building","arguments":{"building_sid":"eurgol"}}}'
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
if (@($messages[1].result.tools).Count -lt 28) {
    throw 'tools/list returned an incomplete tool set'
}
$toolNames = @($messages[1].result.tools | ForEach-Object { $_.name })
foreach ($requiredTool in @('macro_status', 'economy_micro_status', 'stop_economy_micro', 'queue_building', 'clear_build_queue', 'poll_events', 'territory_status', 'execute_batch', 'observe_queues', 'build_near', 'build_mine', 'fill_mine', 'assist_construction', 'optimize_peasants', 'cancel_production')) {
    if ($requiredTool -notin $toolNames) { throw "tools/list is missing $requiredTool" }
}
if ($null -eq $messages[2].result) { throw 'ping did not return a result' }
if (-not $messages[3].result.isError) {
    throw 'invalid producer handle was not rejected'
}
if (-not $messages[4].result.isError) {
    throw 'trade of a resource into itself was not rejected'
}
if (-not $messages[5].result.isError) {
    throw 'generic Mine construction was not rejected'
}
if (-not $messages[6].result.isError) {
    throw 'invalid deposit handle was not rejected'
}
if (-not $messages[7].result.isError) {
    throw 'empty command batch was not rejected'
}
if (-not $messages[8].result.isError) {
    throw 'invalid Peasant optimizer policy was not rejected'
}
if (-not $messages[9].result.isError) {
    throw 'invalid cancellation SID was not rejected'
}
if (-not $messages[10].result.isError) {
    throw 'invalid automatic Mine claim radius was not rejected'
}
if (-not $messages[11].result.isError) {
    throw 'generic Mine SID entered the construction queue'
}
$attackTool = $messages[1].result.tools | Where-Object { $_.name -eq 'attack_units' }
if ($attackTool.inputSchema.properties.handles.maxItems -ne 4096) {
    throw 'large army group schema is not enabled'
}
Write-Host 'c3agent MCP smoke test OK'
