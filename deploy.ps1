
$ErrorActionPreference = "Stop"

$SiteDir = "C:\Users\vamZ\vamsi-site"
$DeployDir = "C:\Users\vamZ\vamsi-deploy"

Set-Location $SiteDir

Write-Host "Building Hugo website..."
hugo --cleanDestinationDir

if ($LASTEXITCODE -ne 0) {
    throw "Hugo build failed."
}

New-Item -Path "public\.nojekyll" -ItemType File -Force | Out-Null

Write-Host "Copying generated website..."

Set-Location $DeployDir

if ((git branch --show-current) -ne "gh-pages") {
    throw "Deployment worktree is not on gh-pages."
}

# Remove old generated files, preserving Git worktree metadata.
Get-ChildItem -Force |
    Where-Object { $_.Name -ne ".git" } |
    Remove-Item -Recurse -Force

Copy-Item -Path "$SiteDir\public\*" -Destination $DeployDir -Recurse -Force
Copy-Item -Path "$SiteDir\public\.nojekyll" -Destination $DeployDir -Force

if (-not (Test-Path "$DeployDir\index.html")) {
    throw "Deployment index.html is missing."
}

git add -A

$Changes = git status --porcelain

if ($Changes) {
    git commit -m "Deploy website updates"

    if ($LASTEXITCODE -ne 0) {
        throw "Deployment commit failed."
    }

    git push origin gh-pages

    if ($LASTEXITCODE -ne 0) {
        throw "Deployment push failed."
    }
}
else {
    Write-Host "No deployment changes detected."
}

Set-Location $SiteDir

Write-Host "Deployment complete."
