# CV와 개인 출판 목록

- `cv_djeong.tex`: CV 원본. 2026년 10월판에서 출판 목록만 갱신했다.
- `djeong_publist.bib`: CV의 논문 123편을 추출한 BibTeX. 강연·교육·경력은 포함하지 않는다.
- `../content/publications.json`: 홈페이지 출판 목록. CV와 같은 분류·순서·번호를 사용한다.
- `res.cls`: CV의 LaTeX 클래스. `CVbib/`에서 컴파일한다.
- `cv_djeong.pdf`: 컴파일한 CV PDF.

기존처럼 Preprint, In Press, Published 순서를 사용하며, 비어 있는 구분은 표시하지 않는다.
각 구분 안에서는 최신 날짜가 먼저 나오고, 전체 번호는 123부터 1까지 내려간다.
출판된 논문은 출판일, 미출판 논문은 최초 arXiv 등록일을 기준으로 한다.
기존 논문의 날짜와 온라인 출판연도 관례는 유지했다.

CV와 JSON을 함께 수정한 뒤 저장소 루트에서 실행한다.

```bash
python3 scripts/export-publist.py
node scripts/build.mjs --publication-pages
```

BibTeX 키는 `JeongPub_260724951`처럼 arXiv ID에서 만든다. 표시 번호가 바뀌어도 키는 유지된다.
저자명과 TeX 제목은 CV에서, DOI와 출판 정보는 JSON에서 가져온다.
기존 10월 CV의 서지정보를 모두 새로 검증한 것은 아니다.

## 2026-12-07 확인 기록

| 논문 | 반영 내용 | 확인 근거 |
|---|---|---|
| Weaver 외, 백색왜성 중력파 | PRD 114, 123023; 12월 7일 출판 | [arXiv](https://arxiv.org/abs/2607.24951), [출판사 Crossref 등록](https://api.crossref.org/works/10.1103/djrj-n25x) |
| Kim 외, Gaia 암흑물질 지도 | 신규; MNRAS stag2283; 11월 27일 온라인 출판 | [arXiv](https://arxiv.org/abs/2611.33660), [Crossref](https://api.crossref.org/works/10.1093/mnras/stag2283) |
| Schon 외, SIDM-hydro hybrid method | MNRAS 553(4), stag2149; 11월 10일 출판; 출판본 제목 반영 | [arXiv](https://arxiv.org/abs/2508.10278), [Crossref](https://api.crossref.org/works/10.1093/mnras/stag2149) |
| Lukens·Jeong, PowerFull | JCAP 11 (2026) 051; 11월 17일 온라인 출판 | [arXiv](https://arxiv.org/abs/2608.18334), [Crossref](https://api.crossref.org/works/10.1088/1475-7516/2026/11/051) |
| Moon 외, HETDEX 성장률 | 신규 preprint; 10월 21일 등록. 투고지는 미확인 | [arXiv](https://arxiv.org/abs/2610.29591) |

arXiv의 Donghui Jeong 저자 검색 최신 50개 결과를 기존 CV와 대조해 새 논문 두 편을 확인했다.
ADS 저자 검색과 Weaver 논문 페이지도 요청했으나 HTTP 202, 빈 응답을 받았다.
ADS 대조는 완료하지 못했으며, arXiv와 Crossref에서 확인된 정보만 갱신했다.
SHH, Gaia의 arXiv 기록에는 최신 출판정보가 아직 없었다.
PowerFull은 인쇄본 날짜(11월 1일)가 아닌 온라인 출판일(11월 17일)로 정렬했다.

원본 CV·JSON 사본, Crossref 응답, arXiv 검색 결과, 컴파일 검증 자료는
`../.ras/publist-2026-12-07/`에 보존했다. 이 폴더는 Git에서 제외한다.
