param([string]$RepositoryPath = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($env:ACCESS_KEY_QUEUE_LAUNCHER)) { throw 'Missing ACCESS_KEY_QUEUE_LAUNCHER secret. No unsigned fallback is allowed.' }
$keyBytes = [Convert]::FromBase64String($env:ACCESS_KEY_QUEUE_LAUNCHER)
$env:ACCESS_KEY_QUEUE_LAUNCHER = $null
$rsa = New-Object Security.Cryptography.RSACryptoServiceProvider(3072, (New-Object Security.Cryptography.CspParameters -Property @{ ProviderType = 24 }))
$rsa.PersistKeyInCsp = $false
function Test-ReleaseVersion([object]$value) {
    if ($value -isnot [string] -or $value -cnotmatch '^(0|[1-9][0-9]{0,4})\.(0|[1-9][0-9]{0,4})\.(0|[1-9][0-9]{0,4})\z') { return $false }
    $parsed = [version]$value
    return $parsed.Major -le 65535 -and $parsed.Minor -le 65535 -and $parsed.Build -le 65535
}
try {
    try { $rsa.FromXmlString([Text.Encoding]::UTF8.GetString($keyBytes)) }
    finally { [Array]::Clear($keyBytes, 0, $keyBytes.Length) }
    if ($rsa.PublicOnly -or $rsa.KeySize -lt 2048) { throw 'Invalid signing key.' }
    if ($rsa.ToXmlString($false) -cne [IO.File]::ReadAllText((Join-Path $RepositoryPath 'access-public-key.xml')).Trim()) { throw 'Signing key mismatch.' }
    $serverId = '1546565418896859206'
    $allow = $legacyAllow = $false
    $minimum = $latest = '1.15.0'
    [string[]]$blocked = @()
    try {
        $control = Get-Content -LiteralPath (Join-Path $RepositoryPath 'owner-access.json') -Raw | ConvertFrom-Json
        if ($control.server_id -cne $serverId -or $control.allow -isnot [bool] -or
            !(Test-ReleaseVersion $control.minimum_version) -or !(Test-ReleaseVersion $control.latest_version) -or
            [version]$control.minimum_version -gt [version]$control.latest_version -or
            $control.blocked_versions -isnot [array] -or $control.blocked_versions.Count -gt 128) { throw 'Invalid controls.' }
        foreach ($version in $control.blocked_versions) { if (!(Test-ReleaseVersion $version)) { throw 'Invalid blocked version.' } }
        if (@($control.blocked_versions | Select-Object -Unique).Count -ne $control.blocked_versions.Count) { throw 'Duplicate blocked versions.' }
        $minimum = $control.minimum_version; $latest = $control.latest_version
        $blocked = @($control.blocked_versions); [Array]::Sort($blocked, [StringComparer]::Ordinal)
        $allow = $control.allow
        $legacyAllow = $allow -and $control.legacy_allow -is [bool] -and $control.legacy_allow
    } catch { $allow = $legacyAllow = $false }
    $now = [DateTime]::UtcNow
    $issued = $now.ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", [Globalization.CultureInfo]::InvariantCulture)
    $expires = $now.AddDays(7).ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", [Globalization.CultureInfo]::InvariantCulture)
    $legacyLiteral = if ($legacyAllow) { 'true' } else { 'false' }
    $legacyBytes = [Text.Encoding]::UTF8.GetBytes("WindowLauncher.Access.v1`n$serverId`n$legacyLiteral`n$issued`n$expires`n")
    $legacy = [ordered]@{ schema_version=1; server_id=$serverId; allow=$legacyAllow; issued_at=$issued; expires_at=$expires; signature=[Convert]::ToBase64String($rsa.SignData($legacyBytes, [Security.Cryptography.CryptoConfig]::MapNameToOID('SHA256'))) }
    $literal = if ($allow) { 'true' } else { 'false' }
    $download = 'https://github.com/rthom1814/QueueLauncher/releases/latest/download/Queue.Launcher.exe'
    $bytes = [Text.Encoding]::UTF8.GetBytes("QueueLauncher.Access.v2`n$serverId`n$literal`n$issued`n$expires`n$minimum`n$latest`n$($blocked -join ',')`n$download`n")
    $policy = [ordered]@{ schema_version=2; server_id=$serverId; allow=$allow; issued_at=$issued; expires_at=$expires; minimum_version=$minimum; latest_version=$latest; blocked_versions=@($blocked); download_url=$download; signature=[Convert]::ToBase64String($rsa.SignData($bytes, [Security.Cryptography.CryptoConfig]::MapNameToOID('SHA256'))) }
    $v2Directory = Join-Path $RepositoryPath 'v2'
    New-Item -ItemType Directory -Path $v2Directory -Force | Out-Null
    [IO.File]::WriteAllText((Join-Path $RepositoryPath 'access.json'), ($legacy | ConvertTo-Json), (New-Object Text.UTF8Encoding($false)))
    [IO.File]::WriteAllText((Join-Path $v2Directory 'access.json'), ($policy | ConvertTo-Json -Depth 4), (New-Object Text.UTF8Encoding($false)))
    Write-Output "Signed seven-day decisions: current allow=$literal; legacy allow=$legacyLiteral; minimum=$minimum; latest=$latest."
} finally { $rsa.Dispose() }
