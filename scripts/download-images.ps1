# Script to download product images from Unsplash (run locally)
# Usage: Open PowerShell and run: .\scripts\download-images.ps1
# Note: If your environment blocks certificate revocation checks you may get errors; try running with an admin shell or use the --ssl-no-revoke flag in curl.exe (not recommended for long term).

$dir = Join-Path -Path $PSScriptRoot -ChildPath "..\images" | Resolve-Path -Relative
if(-not (Test-Path $dir)){
  New-Item -ItemType Directory -Path $dir | Out-Null
}

Write-Host "Downloading images into: $dir"

# Try curl.exe first (follows redirects). If curl isn't available, try Invoke-WebRequest.
$urls = @(
  @{url = 'https://source.unsplash.com/1600x900/?dolma,grape-leaves'; out = "$dir\warak_baladi.jpg"},
  @{url = 'https://source.unsplash.com/1600x900/?meat,dolma'; out = "$dir\warak_lahm.jpg"},
  @{url = 'https://source.unsplash.com/1600x900/?vegetarian,dolma'; out = "$dir\warak_nabati.jpg"}
)

foreach($u in $urls){
  try{
    if(Test-Path "$env:windir\System32\curl.exe"){
      Write-Host "Using curl to download $($u.url)"
      & "$env:windir\System32\curl.exe" -L --silent --show-error --fail "$($u.url)" -o "$($u.out)"
    } else {
      Write-Host "Using Invoke-WebRequest to download $($u.url)"
      Invoke-WebRequest -Uri $u.url -OutFile $u.out -UseBasicParsing
    }
    Write-Host "Saved: $($u.out)"
  } catch {
    Write-Warning "Failed to download $($u.url): $_"
  }
}

Write-Host "Done. If images are placeholders, run this script locally to fetch the real photos from Unsplash."
