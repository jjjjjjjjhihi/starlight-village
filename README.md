# 🎄 별빛 크리스마스 마을

친구·연인과 함께 만나는 3D 크리스마스 마을이에요. 설치 없이 휴대폰·태블릿·PC 브라우저에서 바로 열려요.

트리 소원 카드, 소원 풍등, 불멍과 군고구마·마시멜로, 바비큐(쌈·김치볶음밥·된장찌개), 분식 포장마차, 관람차, 회전목마, 뱃놀이, 스케이트, 눈싸움, 미니게임, 강아지 10마리와 놀기 등을 할 수 있어요.

## 1. GitHub Pages로 무료 공개하기

1. 이 폴더의 파일을 모두 저장소에 올려요 (`index.html`, `supabase-setup.sql`, `README.md`, `.nojekyll`).
2. 저장소 **Settings → Pages**에서 Source를 **Deploy from a branch**, Branch를 **main / (root)**로 저장해요.
3. 1~2분 뒤 `https://<내아이디>.github.io/<저장소이름>/` 주소로 열려요.

여기까지만 해도 **혼자 노는 마을**로 바로 동작해요.

## 2. 친구와 같이 놀기 (로그인 없이)

같이 접속하려면 무료 [Supabase](https://supabase.com) 프로젝트가 필요해요.

1. Supabase에서 새 프로젝트를 만들어요.
2. **SQL Editor**에 `supabase-setup.sql` 내용을 붙여넣고 실행해요. (소원 카드·눈사람을 모두가 함께 보는 저장소)
3. **Project Settings → API**에서 `Project URL`과 `anon public` 키를 복사해요.
4. `index.html`에서 아래 두 줄을 찾아 바꿔요.

```js
SUPABASE_URL: 'YOUR_SUPABASE_URL',
SUPABASE_ANON_KEY: 'YOUR_SUPABASE_ANON_KEY'
```

5. 저장하면 같은 링크로 들어온 사람끼리 한 마을에서 만나요.

- 우리끼리만 놀고 싶으면 주소 끝에 `?room=우리방이름` (영어·숫자)을 붙여 공유해요.
- `anon` 키는 공개용 키라 저장소에 올려도 괜찮아요. 대신 링크를 아는 누구나 들어와 소원 카드와 눈사람을 남길 수 있어요 (다른 사람 것을 고치거나 지울 수는 없어요).
- **service_role 키는 절대 올리지 마세요.**

## 파일

| 파일 | 설명 |
|---|---|
| `index.html` | 마을 전체 (한 파일) |
| `supabase-setup.sql` | 소원 카드·눈사람 저장용 표 만들기 |
| `.nojekyll` | GitHub Pages가 파일을 그대로 보여 주게 하는 빈 파일 |

3D는 [three.js](https://threejs.org) r128을 CDN으로 불러와요.
