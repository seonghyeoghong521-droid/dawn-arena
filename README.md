# 여명 · DAWN

나꿀꿀

Unity 웹 빌드로 실행하는 길드 전투 시뮬레이터.

## 처음 공개하기

1. GitHub에서 공개 저장소 `dawn-arena`를 만듭니다.
2. 이 폴더의 파일을 해당 저장소에 올립니다. `.github` 폴더도 포함합니다.
3. 저장소 Settings → Pages → Build and deployment → Source를 **GitHub Actions**로 선택합니다.
4. Actions → Publish Dawn Arena가 완료되면 Settings → Pages의 **Visit site**에서 접속합니다.

## 업데이트

Unity 최신 웹 빌드 후 프로젝트의 `Reference/PrepareGitHubPages.py`를 실행하고 이 저장소 변경을 올립니다. `main`에 올리면 같은 플레이 링크가 업데이트됩니다.

`site/`에는 실행에 필요한 웹 파일만 들어갑니다. Unity 프로젝트 원본은 별도로 보관합니다.
