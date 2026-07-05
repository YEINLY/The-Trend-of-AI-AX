# AI/AX 세미나·박람회 대시보드

마케팅운영팀 AI/AX 역량 강화 프로그램의 일정 관리 및 AI 뉴스 안내 챗봇 대시보드입니다.

---

## 파일 구성

```
박람회 일정/
├── AI_AX_대시보드.html                ← 메인 대시보드 (브라우저로 바로 열기)
├── AI_트렌드_리포트_2026-06-28.html   ← AI 트렌드 리포트 (대시보드와 같은 폴더 유지)
├── config.example.js                  ← API 키 설정 템플릿 (아래 안내 참고)
├── run_ai_trend.ps1                   ← 일일 자동 업데이트 스크립트 (매일 07:00)
├── setup_task_scheduler.ps1           ← Windows 작업 스케줄러 등록 스크립트
└── README.md
```

---

## 시작하기

### 1단계 — API 키 발급

1. [platform.openai.com](https://platform.openai.com) 접속 후 로그인
2. 우측 상단 프로필 → **API Keys** 클릭
3. **Create new secret key** 버튼 클릭
4. 생성된 키(`sk-proj-...` 형태)를 복사

### 2단계 — config.js에 키 입력

`config.example.js`를 복사해 `config.js`로 이름을 바꾼 뒤, 메모장(또는 VS Code)으로 열어 `여기에_API_키_입력` 부분을 복사한 키로 교체합니다.
(`config.js`는 `.gitignore`에 등록되어 있어 GitHub에 올라가지 않습니다)

**변경 전**
```js
const OPENAI_CONFIG = {
  API_KEY: '여기에_API_키_입력'
};
```

**변경 후**
```js
const OPENAI_CONFIG = {
  API_KEY: 'sk-proj-xxxxxxxxxxxxxxxx'
};
```

### 3단계 — 대시보드 열기

`AI_AX_대시보드.html` 파일을 더블클릭해서 브라우저로 엽니다.

> Chrome 또는 Edge 권장

---

## 챗봇 사용법

우측 하단 **🤖 버튼**을 클릭하면 챗봇이 열립니다.

| 질문 유형 | 예시 |
|-----------|------|
| 행사 일정 조회 | "7월 행사 알려줘", "ICML 언제야?" |
| 추천 행사 | "뭐 추천해줘", "핵심 행사는?" |
| 장소·비용 | "COEX 행사", "무료 행사 있어?" |
| AI 뉴스·트렌드 | "요즘 AI 트렌드 뭐야?", "GPT 최신 소식" |
| 자유 질문 | 위에 해당 없는 모든 질문 → AI가 답변 |

> API 키 없이도 행사 조회 기능은 정상 작동합니다.  
> AI 뉴스·트렌드 질문은 API 키가 있어야 답변 가능합니다.

---

## API 키 보안 주의사항

- `config.js`에 실제 키를 입력한 후에는 **타인과 파일을 공유하지 마세요**
- GitHub 등에 업로드할 경우 `.gitignore`에 `config.js`를 추가하세요

```
# .gitignore
config.js
.env
```

- 키가 유출된 경우 즉시 [platform.openai.com](https://platform.openai.com) → API Keys에서 삭제 후 재발급하세요
