$Message = "Update project files"
if ($args.Count -gt 0) {
    $Message = $args[0]
}

Write-Host "`n======================================" -ForegroundColor Cyan
Write-Host "Deploy to GitHub Pages" -ForegroundColor Cyan
Write-Host "======================================`n" -ForegroundColor Cyan

$gitExists = $null -ne (Get-Command git -ErrorAction SilentlyContinue)
if (-not $gitExists) {
    Write-Host "ERROR: Git not found" -ForegroundColor Red
    exit 1
}
Write-Host "Git OK`n" -ForegroundColor Green

Write-Host "Step 1/6: git add ." -ForegroundColor Green
git add .
if ($LASTEXITCODE -ne 0) { Write-Host "FAIL" -ForegroundColor Red; exit 1 }
Write-Host "OK`n" -ForegroundColor Green

Write-Host "Step 2/6: git commit" -ForegroundColor Green
git commit -m $Message
if ($LASTEXITCODE -ne 0) {
    $status = git status
    if ($status -match "nothing to commit") {
        Write-Host "No changes, skip`n" -ForegroundColor Cyan
    } else {
        Write-Host "FAIL" -ForegroundColor Red; exit 1
    }
} else {
    Write-Host "OK: $Message`n" -ForegroundColor Green
}

Write-Host "Step 3/6: git push origin main" -ForegroundColor Green
git push origin main
if ($LASTEXITCODE -ne 0) { Write-Host "FAIL" -ForegroundColor Red; exit 1 }
Write-Host "OK`n" -ForegroundColor Green

Write-Host "Step 4/6: git checkout gh-pages" -ForegroundColor Green
git checkout gh-pages
if ($LASTEXITCODE -ne 0) { Write-Host "FAIL" -ForegroundColor Red; exit 1 }
Write-Host "OK`n" -ForegroundColor Green

Write-Host "Step 5/6: git merge main --no-edit" -ForegroundColor Green
git merge main --no-edit
if ($LASTEXITCODE -ne 0) {
    Write-Host "FAIL" -ForegroundColor Red
    git checkout main
    exit 1
}
Write-Host "OK`n" -ForegroundColor Green

Write-Host "Step 6/6: git push origin gh-pages" -ForegroundColor Green
git push origin gh-pages
if ($LASTEXITCODE -ne 0) {
    Write-Host "FAIL" -ForegroundColor Red
    git checkout main
    exit 1
}
Write-Host "OK`n" -ForegroundColor Green

Write-Host "Back to main" -ForegroundColor Green
git checkout main
Write-Host "OK`n" -ForegroundColor Green

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Deploy completed!" -ForegroundColor Green
Write-Host "https://jerryli1546.github.io/html/" -ForegroundColor Yellow
Write-Host "======================================`n" -ForegroundColor Cyan