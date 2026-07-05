# setup_task_scheduler.ps1
# Windows 작업 스케줄러에 AI 트렌드 리포트 일일 자동 실행 태스크 등록
# ※ 반드시 관리자 권한으로 실행: 우클릭 → "PowerShell로 실행"

$taskName   = "AI_트렌드_리포트_일일_생성"
# 이 스크립트가 있는 폴더 기준 상대 경로 (경로 하드코딩 제거)
$scriptPath = Join-Path $PSScriptRoot "run_ai_trend.ps1"
$workDir    = $PSScriptRoot
$runAt      = "07:00"   # 오전 7시 (로컬 시간, KST)

Write-Host ""
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  AI 트렌드 리포트 작업 스케줄러 등록" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# ── 기존 태스크 제거 (재등록 방지) ──────────────────
$existing = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
if ($existing) {
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    Write-Host "  기존 태스크 제거됨." -ForegroundColor Yellow
}

# ── 액션 정의 ─────────────────────────────────────
$action = New-ScheduledTaskAction `
    -Execute  "powershell.exe" `
    -Argument "-WindowStyle Hidden -ExecutionPolicy Bypass -File `"$scriptPath`"" `
    -WorkingDirectory $workDir

# ── 트리거: 매일 오전 7시 ──────────────────────────
$trigger = New-ScheduledTaskTrigger -Daily -At $runAt

# ── 실행 설정 ─────────────────────────────────────
$settings = New-ScheduledTaskSettingsSet `
    -ExecutionTimeLimit    (New-TimeSpan -Minutes 30) `
    -RestartCount          2 `
    -RestartInterval       (New-TimeSpan -Minutes 3) `
    -StartWhenAvailable    `
    -RunOnlyIfNetworkAvailable

# ── 태스크 등록 ────────────────────────────────────
Register-ScheduledTask `
    -TaskName   $taskName `
    -Action     $action `
    -Trigger    $trigger `
    -Settings   $settings `
    -Description "매일 오전 7시 AI 트렌드 리포트 자동 생성 + 대시보드 갱신 (ai-trend-analysis.skill)" `
    -RunLevel   Highest `
    -Force | Out-Null

# ── 결과 확인 ─────────────────────────────────────
$task = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
if ($task) {
    Write-Host "  ✅ 등록 완료!" -ForegroundColor Green
    Write-Host ""
    Write-Host "  태스크 이름 : $taskName"
    Write-Host "  실행 시각   : 매일 오전 $runAt (KST)"
    Write-Host "  스크립트    : $scriptPath"
    Write-Host "  로그 폴더   : $workDir\logs\"
    Write-Host ""
    Write-Host "  작업 스케줄러 확인:" -ForegroundColor Cyan
    Write-Host "  taskschd.msc → 작업 스케줄러 라이브러리 → $taskName"
    Write-Host ""
    Write-Host "  지금 바로 테스트 실행:" -ForegroundColor Cyan
    Write-Host "  Start-ScheduledTask -TaskName '$taskName'"
} else {
    Write-Host "  ❌ 등록 실패. 관리자 권한으로 다시 실행하세요." -ForegroundColor Red
}

Write-Host ""
