#!/usr/bin/env bash
# 사이트 주소(도메인)를 한 번에 바꿉니다. (예: GitHub Pages → 자체 도메인)
# 사용법   : ./set-domain.sh https://gyeongdonggwan.co.kr
# 대상     : index.html, robots.txt, llms.txt, sitemap.xml
# 동작     : index.html 의 canonical 주소를 기준으로 현재 주소를 찾아 모두 치환합니다.

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "사용법: $0 https://example.com/  (끝 슬래시는 있어도 없어도 됩니다)" >&2
  exit 1
fi

NEW="${1%/}"
if ! printf '%s' "$NEW" | grep -Eq '^https?://[^[:space:]]+$'; then
  echo "오류: http:// 또는 https:// 로 시작하는 주소를 넣어 주세요." >&2
  exit 1
fi

DIR="$(cd "$(dirname "$0")" && pwd)"
FILES=(index.html robots.txt llms.txt sitemap.xml)

for f in "${FILES[@]}"; do
  if [ ! -f "$DIR/$f" ]; then
    echo "오류: $DIR/$f 파일이 없습니다." >&2
    exit 1
  fi
done

OLD="$(grep -o 'rel="canonical" href="[^"]*"' "$DIR/index.html" | head -1 | sed 's/.*href="//; s/"$//')"
OLD="${OLD%/}"
if ! printf '%s' "$OLD" | grep -Eq '^https?://[^[:space:]]+$'; then
  echo "오류: index.html 에서 현재 주소(canonical)를 찾지 못했습니다." >&2
  exit 1
fi

if [ "$OLD" = "$NEW" ]; then
  echo "이미 같은 주소입니다: $NEW/"
  exit 0
fi

for f in "${FILES[@]}"; do
  tmp="$(mktemp)"
  sed "s|${OLD}|${NEW}|g" "$DIR/$f" > "$tmp"
  mv "$tmp" "$DIR/$f"
  echo "치환 완료: $f"
done

echo
echo "변경: $OLD/  →  $NEW/"
