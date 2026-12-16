# story-deck

**이야기를 먼저 쓰고, 슬라이드는 그다음에 만드는** Claude Code 스킬입니다.

주제나 프로젝트 자료를 주면 이야기 흐름을 잡고, 웹 슬라이드와 PDF로 만드는 것을 목표로 합니다.

> 🚧 초안입니다. 지금은 **구성안과 스토리보드**까지 쓸 수 있고, 슬라이드와 PDF 생성은 준비 중입니다.

## 설치

```bash
git clone https://github.com/rud1676/story-deck.git ~/.claude/skills/story-deck
```

## 사용

Claude Code에서 이렇게 요청합니다.

```text
/story-deck SWR이 데이터를 공유하는 방법을 초보자에게 설명하는 발표자료
```

1. 누구에게 무엇을 전할지 정리합니다.
2. 제목만으로 이야기가 이어지는 구성안을 보여 줍니다. 여기서 확인해 주세요.
3. 장마다 화면과 말할 내용을 적은 스토리보드를 씁니다.

결과 예시: [초보자도 읽기 쉬운 SWR](examples/swr/storyboard.md)

## 두 가지 타입

- `talk`: 무언가를 설명하는 발표자료
- `portfolio`: 내가 한 프로젝트를 소개하는 포트폴리오

## 앞으로

- [ ] 웹 슬라이드 만들기
- [ ] 슬라이드와 같은 모양의 PDF 다운로드
- [ ] 포트폴리오를 목차와 함께 PDF 하나로 묶기

## 참고

[revfactory/harness-deck](https://github.com/revfactory/harness-deck)을 보고 시작했습니다. 코드와 그림은 가져오지 않고 구성 원칙을 참고했습니다. 분석과 설계 배경은 [설계 노트](docs/design-notes.md)에 있습니다.
