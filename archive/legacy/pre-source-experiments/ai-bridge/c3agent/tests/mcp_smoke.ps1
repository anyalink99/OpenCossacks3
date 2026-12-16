$ErrorActionPreference = 'Stop'

$exe = Join-Path $PSScriptRoot '..\server\c3agent.exe'
if (-not (Test-Path $exe)) {
    throw "Build c3agent.exe first: c3ai\c3agent\build.bat"
}

# The injected DLL is a thin atomic bridge. Persistent policy, timers and
# construction queues must remain in c3agent.exe.
$controllerPath = Join-Path $PSScriptRoot '..\controller\agent_controller.cpp'
$controllerSource = Get-Content $controllerPath -Raw
foreach ($forbidden in @('service_background_micro', 'g_economy_policy', 'g_build_queue')) {
    if ($controllerSource.Contains($forbidden)) {
        throw "Injected controller contains forbidden persistent policy: $forbidden"
    }
}
$serverPath = Join-Path $PSScriptRoot '..\server\main.cpp'
$serverSource = Get-Content $serverPath -Raw
foreach ($forbidden in @('auto_claim_mines', 'auto_mine_upgrades', 'scan_upgrades', 'ensure_fields')) {
    if ($serverSource.Contains($forbidden)) {
        throw "External executor contains forbidden strategic policy: $forbidden"
    }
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
    '{"jsonrpc":"2.0","id":11,"method":"tools/call","params":{"name":"optimize_peasants","arguments":{"default_resource":"gold"}}}'
    '{"jsonrpc":"2.0","id":12,"method":"tools/call","params":{"name":"queue_building","arguments":{"building_sid":"eurgol"}}}'
    '{"jsonrpc":"2.0","id":13,"method":"tools/call","params":{"name":"economy_micro_status","arguments":{}}}'
    '{"jsonrpc":"2.0","id":14,"method":"tools/call","params":{"name":"queue_plan","arguments":{"steps":[{"id":"townhall","action":"build","building_sid":"huncen","builders":12,"after":[]},{"id":"mill","action":"build","building_sid":"eurmil","builders":6,"after":[]},{"id":"peasants","action":"produce","building_step_id":"townhall","unit_sid":"peapol","infinite":true},{"id":"food_rally","action":"set_rally","building_step_id":"townhall","resource":"food","near_step_id":"mill"},{"id":"mill_food_upgrade","action":"research","building_step_id":"mill","upgrade_sid":"eurmil.1","after":["townhall","mill"]},{"id":"storehouse","action":"build","building_sid":"eursto","after":["townhall","mill"]},{"id":"market","action":"build","building_sid":"eurmar","after":["storehouse"]}]}}}'
    '{"jsonrpc":"2.0","id":15,"method":"tools/call","params":{"name":"economy_micro_status","arguments":{}}}'
    '{"jsonrpc":"2.0","id":16,"method":"tools/call","params":{"name":"set_peasant_mode","arguments":{"mode":"economic","food_workers":20,"default_resource":"wood"}}}'
    '{"jsonrpc":"2.0","id":17,"method":"tools/call","params":{"name":"set_peasant_mode","arguments":{"mode":"free"}}}'
    '{"jsonrpc":"2.0","id":18,"method":"tools/call","params":{"name":"economy_micro_status","arguments":{}}}'
    '{"jsonrpc":"2.0","id":19,"method":"tools/call","params":{"name":"queue_plan","arguments":{"steps":[{"id":"cycle_a","action":"build","building_sid":"eursto","after":["cycle_b"]},{"id":"cycle_b","action":"build","building_sid":"eurmar","after":["cycle_a"]}]}}}'
    '{"jsonrpc":"2.0","id":20,"method":"tools/call","params":{"name":"clear_plan","arguments":{}}}'
    '{"jsonrpc":"2.0","id":21,"method":"tools/call","params":{"name":"set_simulation_control","arguments":{"enabled":true,"speed_multiplier":25}}}'
    '{"jsonrpc":"2.0","id":22,"method":"tools/call","params":{"name":"start_skirmish","arguments":{"player_country":"unknown"}}}'
    '{"jsonrpc":"2.0","id":23,"method":"tools/call","params":{"name":"set_game_paused","arguments":{"paused":"no"}}}'
)

$oldTraceWindowSetting = $env:C3AGENT_NO_TRACE_WINDOWS
$env:C3AGENT_NO_TRACE_WINDOWS = '1'
try {
    $lines = @($requests | & $exe)
} finally {
    $env:C3AGENT_NO_TRACE_WINDOWS = $oldTraceWindowSetting
}
if ($LASTEXITCODE -ne 0) { throw "c3agent exited with $LASTEXITCODE" }
if ($lines.Count -ne $requests.Count) {
    throw "Expected $($requests.Count) JSON lines, got $($lines.Count)"
}

$messages = @($lines | ForEach-Object { $_ | ConvertFrom-Json })
if ($messages[0].result.serverInfo.name -ne 'c3agent') {
    throw 'initialize response has the wrong server name'
}
if ($messages[0].result.serverInfo.version -ne '0.25.0') {
    throw 'initialize response has the wrong server version'
}
if (@($messages[1].result.tools).Count -lt 30) {
    throw 'tools/list returned an incomplete tool set'
}
$toolNames = @($messages[1].result.tools | ForEach-Object { $_.name })
foreach ($requiredTool in @('simulation_status', 'set_simulation_control', 'start_skirmish', 'set_game_paused', 'macro_status', 'economy_micro_status', 'stop_economy_micro', 'set_peasant_mode', 'queue_building', 'queue_plan', 'clear_plan', 'clear_build_queue', 'poll_events', 'territory_status', 'execute_batch', 'observe_queues', 'build_near', 'build_mine', 'fill_mine', 'assist_construction', 'optimize_peasants', 'cancel_production')) {
    if ($requiredTool -notin $toolNames) { throw "tools/list is missing $requiredTool" }
}
$observeTool = $messages[1].result.tools | Where-Object { $_.name -eq 'observe_units' }
if ($null -eq $observeTool.inputSchema.properties.expected_snapshot_generation) {
    throw 'observe_units does not expose snapshot consistency'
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
    throw 'invalid explicit default resource was not rejected'
}
if (-not $messages[11].result.isError) {
    throw 'generic Mine SID entered the construction queue'
}
$microStatus = $messages[12].result.content[0].text | ConvertFrom-Json
if ($microStatus.microcontroller.architecture -ne 'external_process') {
    throw 'economy policy is not hosted by the external MCP process'
}
if ($messages[13].result.isError) { throw 'valid ordered execution plan was rejected' }
$planStatus = $messages[14].result.content[0].text | ConvertFrom-Json
if ($planStatus.microcontroller.queued_steps -ne 7) {
    throw 'dependency plan was not retained externally'
}
if (@($planStatus.microcontroller.steps | Where-Object { $_.id -in @('townhall','mill') }).Count -ne 2) {
    throw 'parallel plan roots were not retained'
}
if ($messages[15].result.isError) { throw 'economic Peasant mode was rejected' }
if ($messages[16].result.isError) { throw 'free Peasant mode was rejected' }
$freeStatus = $messages[17].result.content[0].text | ConvertFrom-Json
if ($freeStatus.microcontroller.worker_mode -ne 'free' -or
    $freeStatus.microcontroller.queued_steps -ne 7) {
    throw 'free mode unexpectedly stopped or changed the deterministic plan'
}
if (-not $messages[18].result.isError) { throw 'cyclic dependency plan was accepted' }
if ($messages[19].result.isError) { throw 'clear_plan was rejected' }
if (-not $messages[20].result.isError) { throw 'unsafe simulation speed was accepted' }
if (-not $messages[21].result.isError) { throw 'unknown skirmish country was accepted' }
if (-not $messages[22].result.isError) { throw 'non-boolean pause state was accepted' }
$attackTool = $messages[1].result.tools | Where-Object { $_.name -eq 'attack_units' }
if ($attackTool.inputSchema.properties.handles.maxItems -ne 4096) {
    throw 'large army group schema is not enabled'
}
Write-Host 'c3agent MCP smoke test OK'
