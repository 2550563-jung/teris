# TERIS ARCADE

브라우저에서 바로 실행되는 모바일 대응 테트리스입니다. 별도 빌드 없이
저장소 루트의 `index.html`을 열거나 GitHub Pages로 배포할 수 있습니다.

## 기능

- 클래식 10 × 20 싱글플레이
- 키보드, 화면 버튼, 보드 스와이프/탭 조작
- Supabase Realtime Broadcast + Presence 기반 방 코드 2인 대전
- 상대 보드 실시간 표시와 2/3/4줄 삭제 공격
- Supabase 전체·싱글·대전 랭킹
- 7-bag 블록, 고스트, 홀드, 다음 블록, 레벨/점수 시스템

## 조작

| 동작 | 키보드 | 모바일 |
| --- | --- | --- |
| 이동 | `←` `→` | 버튼 또는 좌우 스와이프 |
| 내리기 | `↓` | `▽` |
| 바로 내리기 | `Space` | `▼` 또는 아래로 길게 스와이프 |
| 회전 | `↑` / `X`, `Z` | `↻` / `↺` 또는 보드 탭 |
| 홀드 | `C` | `HOLD` |
| 일시정지 | `P` | `PAUSE` (싱글만 가능) |

## Supabase

프런트엔드는 Supabase의 공개용 publishable key만 사용합니다. `service_role`
또는 secret key는 포함하지 않습니다.

랭킹 테이블 정의는 [`supabase/schema.sql`](supabase/schema.sql)에 있습니다.
멀티플레이 보드는 DB에 저장하지 않고 Realtime의 일시적인 Broadcast와
Presence 채널로만 교환합니다.

## 실행

간단한 로컬 서버에서 저장소를 열면 됩니다.

```powershell
python -m http.server 8080
```

그 후 `http://localhost:8080`에 접속하세요. ES 모듈을 사용하므로
`file://` 대신 HTTP 서버 또는 GitHub Pages에서 실행하는 것을 권장합니다.
