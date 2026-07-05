# run_ai_trend.ps1
# AI 트렌드 리포트 일일 자동 생성 + 대시보드 갱신 스크립트
# Windows 작업 스케줄러에 의해 매일 오전 7시 자동 실행됨

# 스크립트가 있는 폴더를 프로젝트 폴더로 사용 (경로 하드코딩 제거)
$projectDir = $PSScriptRoot
$today      = Get-Date -Format "yyyy-MM-dd"
$logDir     = Join-Path $projectDir "logs"
$logFile    = Join-Path $logDir "ai_trend_run_$today.log"

# logs 폴더 생성 (없을 경우)
if (-not (Test-Path $logDir)) {
    New-Item -ItemType Directory -Force $logDir | Out-Null
}

function Log($msg) {
    $ts = Get-Date -Format "HH:mm:ss"
    "$today $ts  $msg" | Tee-Object -FilePath $logFile -Append
}

Log "=== AI 트렌드 리포트 생성 시작 ==="
Log "프로젝트 폴더: $projectDir"

# 작업 디렉터리 이동
Set-Location $projectDir

# Claude Code CLI 실행 — ai-trend-analysis 스킬 호출 + 대시보드 갱신
# --print(-p) 플래그로 비대화형 실행
$prompt = @"
/ai-trend-analysis
오늘 날짜의 AI 트렌드 리포트(AI_트렌드_리포트_$today.html)를 생성한 뒤, 반드시 AI_AX_대시보드.html도 함께 갱신할 것:
1. TREND_REPORTS 배열 마지막에 새 리포트 파일명 추가
2. '오늘의 AI 헤드라인' 4건과 '카드뉴스 요약' 5건을 오늘 리포트 내용으로 교체
3. 트렌드 섹션 헤더의 날짜 배지를 오늘 날짜로 변경
"@

try {
    $output = & claude --print $prompt 2>&1
    Log "완료. 출력 라인 수: $($output.Count)"

    # 생성된 리포트 파일 확인
    $reportFile = "AI_트렌드_리포트_$today.html"
    if (Test-Path (Join-Path $projectDir $reportFile)) {
        Log "✅ 리포트 생성 확인: $reportFile"
    } else {
        Log "⚠️  리포트 파일 미확인 (스킬 내부에서 저장됐을 수 있음): $reportFile"
    }
} catch {
    Log "❌ 오류 발생: $_"
}

Log "=== 종료 ==="
