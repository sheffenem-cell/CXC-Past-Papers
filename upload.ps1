```powershell
Param(
    [string]$RemoteUrl = "https://github.com/sheffenem-cell/CXC-Past-Papers.git",
    [string]$Branch = "main"
)

if (-not (Test-Path ".git")) {
    git init
}

git add .
git commit -m "Add project files" -q

# set branch
git branch -M $Branch

# add remote if missing or update if different
$existing = git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0) {
    git remote add origin $RemoteUrl
} elseif ($existing -ne $RemoteUrl) {
    git remote remove origin
    git remote add origin $RemoteUrl
}

# attempt push; if remote diverged, pull then push
$push = git push -u origin $Branch
if ($LASTEXITCODE -ne 0) {
    Write-Host "Push failed, trying to pull remote and push again..."
    git pull origin $Branch --allow-unrelated-histories
    git push -u origin $Branch
}
Write-Host "Done."
```