# Minimal static file server for local preview (no Python/Node needed).
# -Lan also accepts phones on the same Wi-Fi (needs a one-time URL reservation: netsh http add urlacl url=http://+:PORT/).
param([int]$Port = 8080, [string]$Root = (Split-Path -Parent $PSScriptRoot), [switch]$Lan)
$types = @{'.html'='text/html; charset=utf-8';'.css'='text/css';'.js'='application/javascript';'.jpg'='image/jpeg';'.png'='image/png';'.svg'='image/svg+xml';'.xml'='application/xml';'.txt'='text/plain; charset=utf-8';'.ico'='image/x-icon';'.webp'='image/webp'}
$l = New-Object System.Net.HttpListener
if ($Lan) { $l.Prefixes.Add("http://+:$Port/") } else { $l.Prefixes.Add("http://localhost:$Port/") }
$l.Start()
Write-Host "Serving $Root at http://localhost:$Port/"
if ($Lan) { Get-NetIPAddress -AddressFamily IPv4 -PrefixOrigin Dhcp,Manual -ErrorAction SilentlyContinue | Where-Object { $_.IPAddress -notlike '127.*' } | ForEach-Object { Write-Host "  On your phone: http://$($_.IPAddress):$Port/" } }
while ($l.IsListening) {
  $c = $l.GetContext(); $p = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath).TrimStart('/')
  if ($p -eq '' -or $p.EndsWith('/')) { $p += 'index.html' }
  $f = Join-Path $Root $p
  # Never serve dot-folders/files (.git, .claude) - they are not part of the site.
  $hidden = ($p -split '[\\/]') | Where-Object { $_.StartsWith('.') }
  if (-not $hidden -and (Test-Path $f -PathType Leaf) -and ([IO.Path]::GetFullPath($f).StartsWith([IO.Path]::GetFullPath($Root)))) {
    $b = [IO.File]::ReadAllBytes($f); $e = [IO.Path]::GetExtension($f).ToLower()
    $c.Response.ContentType = $(if ($types[$e]) { $types[$e] } else { 'application/octet-stream' })
    $c.Response.OutputStream.Write($b, 0, $b.Length)
  } else { $c.Response.StatusCode = 404 }
  Write-Host "$($c.Response.StatusCode) /$p"
  $c.Response.Close()
}
