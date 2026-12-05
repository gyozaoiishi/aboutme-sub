# 부계정용 aboutme

원래 흑백 SVG 디자인을 사용한 별도 사이트입니다. 프로필, INFO, ETC.만 표시합니다.

1. 기존 Supabase 프로젝트의 SQL Editor에서 setup.sql 전체를 실행하세요. 기존 profile 테이블은 변경하지 않습니다. 새 profile_alt 테이블이 생성됩니다.
2. GitHub에서 새 저장소(예: aboutme-sub)를 만들고 index.html을 최상위에 올리세요. SQL은 GitHub에 올릴 필요가 없습니다.
3. Settings → Pages → Deploy from a branch → main / (root) → Save.
4. EDIT에서 기존 사이트와 같은 관리자 이메일/비밀번호로 로그인하고 부계정 내용을 입력한 뒤 SAVE & PUBLISH를 누르세요.

부계정 콘텐츠는 빈 상태로 시작합니다. 기존 계정 콘텐츠는 복사하거나 덮어쓰지 않습니다. 공개 페이지의 내용은 누구나 읽을 수 있으며 수정은 RLS로 기존 관리자에게만 허용합니다. 실제 Supabase SQL 실행 및 로그인/게시 테스트는 배포 후 진행해야 합니다.


업데이트: INFO 섹션은 기존 aboutme처럼 별(★) 말머리 리스트로 표시되며, 편집 화면에서 항목을 무제한으로 추가/삭제/순서 변경할 수 있습니다.


Latest design update: INFO's existing SVG title is reduced and aligned to the left, leaving intentional whitespace on the right (similar to the large Xx / ETC. title blocks). The INFO star list remains unlimited and editable.


V4 layout correction: INFO and ETC use the same full-width SVG canvas and identical summary/card dimensions. Only the INFO lettering is scaled down within its existing SVG canvas and aligned left, leaving whitespace on the right. Unlimited star-bullet INFO editing remains unchanged.


V5 typography correction: INFO's vector glyph scale now matches ETC.'s exact glyph scale (0.0561523), while both headers keep the same 320×145 SVG canvas and the same card dimensions. The natural shorter word width leaves whitespace on the right; no separate font-size reduction is applied.
