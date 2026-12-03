param([string]$RepositoryPath = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($env:ACCESS_KEY_QUEUE_LAUNCHER)) { throw 'Missing ACCESS_KEY_QUEUE_LAUNCHER secret. No unsigned fallback is allowed.' }
$keyBytes = [Convert]::FromBase64String($env:ACCESS_KEY_QUEUE_LAUNCHER)
$env:ACCESS_KEY_QUEUE_LAUNCHER = $null
$rsa = New-Object System.Security.Cryptography.RSACryptoServiceProvider(3072, (New-Object System.Security.Cryptography.CspParameters -Property @{ ProviderType = 24 }))
$rsa.PersistKeyInCsp = $false
try {
    try { $rsa.FromXmlString([Text.Encoding]::UTF8.GetString($keyBytes)) }
    finally { [Array]::Clear($keyBytes, 0, $keyBytes.Length) }
    if ($rsa.PublicOnly -or $rsa.KeySize -lt 2048) { throw 'Invalid signing key.' }
    $publicKey = [IO.File]::ReadAllText((Join-Path $RepositoryPath 'access-public-key.xml')).Trim()
    if ($rsa.ToXmlString($false) -cne $publicKey) { throw 'Signing secret does not match app verification key.' }
    # Missing/invalid controls must never produce Allow, including on scheduled renewal.
    $allow = $false
    $serverId = '1546565418896859206'
    $controlPath = Join-Path $RepositoryPath 'owner-access.json'
    if (Test-Path -LiteralPath $controlPath) {
        try {
            $control = Get-Content -LiteralPath $controlPath -Raw | ConvertFrom-Json
            $allow = $control.server_id -ceq $serverId -and $control.allow -is [bool] -and $control.allow -eq $true
        } catch { $allow = $false }
    }
    $now = [DateTime]::UtcNow
    $issued = $now.ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", [Globalization.CultureInfo]::InvariantCulture)
    $expires = $now.AddDays(7).ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", [Globalization.CultureInfo]::InvariantCulture)
    $literal = if ($allow) { 'true' } else { 'false' }
    $bytes = [Text.Encoding]::UTF8.GetBytes("WindowLauncher.Access.v1`n$serverId`n$literal`n$issued`n$expires`n")
    $signature = $rsa.SignData($bytes, [Security.Cryptography.CryptoConfig]::MapNameToOID('SHA256'))
    $policy = [ordered]@{ schema_version = 1; server_id = $serverId; allow = $allow; issued_at = $issued; expires_at = $expires; signature = [Convert]::ToBase64String($signature) }
    [IO.File]::WriteAllText((Join-Path $RepositoryPath 'access.json'), ($policy | ConvertTo-Json), (New-Object Text.UTF8Encoding($false)))
    Write-Output "Signed owner decision: allow=$literal; expires=$expires."
} finally { $rsa.Dispose() }
