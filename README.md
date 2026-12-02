# 경동관 나주곰탕 — 공식 GEO 웹페이지

`경동관 나주곰탕`(서울 동대문구 고산자로 428, 용두동 24-2)의 AI 검색(ChatGPT·Perplexity·Gemini·Claude)과 Google GEO 최적화를 위한 1페이지 정적 사이트입니다. 서버·자바스크립트 없이 HTML 본문만으로 모든 매장 정보를 읽을 수 있습니다.

- 라이브 주소: https://2khb85-tech.github.io/gyeongdonggwan/
- 저장소: https://github.com/2khb85-tech/gyeongdonggwan
- 기준일: 2026-12-02

## 파일

| 파일 | 역할 |
|---|---|
| `index.html` | 1페이지 소개 (소개·전체 메뉴 31종·영업시간·오시는 길·FAQ) + Schema.org JSON-LD |
| `robots.txt` | GPTBot·OAI-SearchBot·PerplexityBot·Google-Extended·ClaudeBot·Applebot-Extended·Yeti 등 Allow |
| `llms.txt` | AI 에이전트용 요약 마크다운 (상호·위치·영업시간·메뉴·특징·공식 채널) |
| `sitemap.xml` | 기본 사이트맵 |
| `set-domain.sh` | 사이트 주소 일괄 변경 스크립트 |
| `.nojekyll` | GitHub Pages Jekyll 처리 생략 |
| `README.md` | 이 문서 |

## 배포 (GitHub Pages)

```bash
cd geo-site
gh repo create 2khb85-tech/gyeongdonggwan --public --source . --push
gh api -X POST repos/2khb85-tech/gyeongdonggwan/pages \
  -f "build_type=legacy" -f "source[branch]=main" -f "source[path]=/"
```

이미 저장소가 있으면 `git add -A && git commit -m "..." && git push`.

## 주소 바꾸기 (자체 도메인을 붙일 때)

```bash
./set-domain.sh https://gyeongdonggwan.co.kr
```

`index.html`의 canonical 주소를 기준으로 `robots.txt`·`llms.txt`·`sitemap.xml`까지 한 번에 바뀝니다. 자체 도메인을 붙이면 GitHub 저장소 Settings → Pages → Custom domain 에도 같은 도메인을 넣고, Google Search Console·네이버 서치어드바이저에 새 주소를 등록하세요.

## 데이터 출처와 기준

- 상호·주소·전화·영업시간·카테고리: 구글 비즈니스 프로필(GBP, `business.google.com` fid 8724103972672777082) 및 Google Maps 실시간 조회(2026-12-02). 좌표 37.577666, 127.038507 확인.
- 메뉴 31종·가격: GBP에 게시된 메뉴(2026-12-02 공개 화면, "비즈니스에서 제공 · 2일 전") 및 네이버 스마트플레이스 `najugom85` 메뉴 31건(2026-11-30 수집). 두 곳의 이름·가격이 일치합니다.
- 대표 링크: 인스타그램 `gyeongdonggwan_`, 네이버 지도 place `1253567473`, 네이버 예약 `bizes/499850`.

### 가격에 대한 주의

- 본문에는 GBP에 실제 게시된 값만 넣었습니다. 상호명 변경(`경동관 나주곰탕`)은 구글 검토 대기 중이며, 페이지에는 새 상호를 쓰고 `alternateName`에 옛 상호(`나주곰탕나주전`, `나주곰탕나주전 경동직영점`)를 함께 넣었습니다.
- 배달 앱(배민·쿠팡이츠)은 2026-11-30에 `진심곰탕 → 수육곰탕` 이름 변경, `모듬전` 28,000원 인상, 정식 3종 가격 통일이 있었습니다. 배달 가격은 매장과 다르므로 페이지에는 매장 기준 가격만 적고 "배달은 다를 수 있음"을 명시했습니다.
- `진심곰탕` 단품 17,500원, `수육곰탕정식/진심곰탕정식` 22,500원은 **매장(GBP) 기준으로 확인되지 않아 넣지 않았습니다.** GBP에는 `수육곰탕 16,000원`, `진심곰탕 정식 19,000원`만 있습니다.
- 메뉴가 바뀌면 `index.html`의 메뉴 목록과 JSON-LD(`hasMenu`)를 **함께** 고쳐야 합니다.

## 사진·OG 이미지

매장 사진은 형배님 확인 없이 넣지 않았습니다. 사진을 쓰기로 하면 `og.jpg`(1200×630)를 추가하고 `<head>`에 `og:image`·`twitter:image`를 넣으세요. 현재 `twitter:card`는 `summary`입니다.

## 검증

- JSON-LD 1개 블록, `@graph` = Restaurant · FAQPage · WebPage. `python3 -c "json.loads(...)"` 파싱 성공, 오류 없음.
- 메뉴 섹션 합계 31종(식사 11 · 요리 3 · 전 7 · 주류 10)으로 GBP와 일치.
- HTML·CSS는 외부 라이브러리와 자바스크립트에 의존하지 않음. FAQ는 `<details>`로 동작.
- 라이브 배포 후 `https://2khb85-tech.github.io/gyeongdonggwan/robots.txt`·`/llms.txt`·`/sitemap.xml` 응답 확인.
