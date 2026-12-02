
$ErrorActionPreference = "Stop"

$SiteDir = "C:\Users\vamZ\vamsi-site"
$DeployDir = "C:\Users\vamZ\vamsi-deploy"

function Run-Git {
    & git @args
    if ($LASTEXITCODE -ne 0) {
        throw "Git command failed: git $($args -join ' ')"
    }
}

try {
    Set-Location $SiteDir

    Write-Host "`n[1/5] Checking repository..." -ForegroundColor Cyan

    if ((git branch --show-current) -ne "main") {
        throw "Source repository must be on main."
    }

    if ((git -C $DeployDir branch --show-current) -ne "gh-pages") {
        throw "Deployment worktree must be on gh-pages."
    }

    Write-Host "`n[2/5] Building website..." -ForegroundColor Cyan

    & hugo --cleanDestinationDir
    if ($LASTEXITCODE -ne 0) {
        throw "Hugo build failed."
    }

    New-Item -Path "$SiteDir\public\.nojekyll" -ItemType File -Force | Out-Null

    if (-not (Test-Path "$SiteDir\public\index.html")) {
        throw "Hugo output is missing index.html."
    }

    Write-Host "`n[3/5] Publishing source code..." -ForegroundColor Cyan

    Run-Git add -A

    $changes = git status --porcelain

    if ($changes) {
        $message = "Update portfolio $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
        Run-Git commit -m $message
    }

    Run-Git push origin main

    Write-Host "`n[4/5] Preparing deployment..." -ForegroundColor Cyan

    # Stop if the deployment worktree contains uncommitted changes.
    $deployChanges = git -C $DeployDir status --porcelain
    if ($LASTEXITCODE -ne 0) {
        throw "Cannot read deployment worktree status."
    }

    if ($deployChanges) {
        throw "Deployment worktree has uncommitted changes. Review them first."
    }

    # Synchronize generated website without touching Git metadata.
    & robocopy "$SiteDir\public" "$DeployDir" /MIR /XF .git /XD .git /R:2 /W:1 /NFL /NDL /NJH /NJS

    if ($LASTEXITCODE -ge 8) {
        throw "Robocopy deployment synchronization failed."
    }

    if (-not (Test-Path "$DeployDir\index.html")) {
        throw "Deployment index.html is missing."
    }

    Write-Host "`n[5/5] Publishing website..." -ForegroundColor Cyan

    Run-Git -C $DeployDir add -A

    $deployChanges = git -C $DeployDir status --porcelain

    if ($deployChanges) {
        Run-Git -C $DeployDir commit -m "Deploy latest portfolio"
    }

    Run-Git -C $DeployDir push origin gh-pages

    Write-Host "`nSUCCESS: Portfolio published!" -ForegroundColor Green
    Write-Host "https://vamsi-tangirala.github.io/vamsi/"
}
catch {
    Write-Host "`nPUBLISH FAILED: $_" -ForegroundColor Red
    exit 1
}
finally {
    Set-Location $SiteDir
}
