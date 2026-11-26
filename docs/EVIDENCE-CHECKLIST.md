# 제출 증거 체크리스트

캡처와 로그에는 명령어 입력 및 출력 결과가 함께 보여야 한다. 스크린샷에 토큰·비밀번호·개인키·인증 코드가 보이지 않도록 확인한다.

## 로그
- [ ] `docker --version`, `docker info`
- [ ] `git --version`, `git config --list` (이메일 공개 여부 확인)
- [ ] `docker run --rm hello-world`
- [ ] Ubuntu 컨테이너 내부 `ls`, `echo`
- [ ] `docker images`, `docker ps -a`, `docker logs`, `docker stats`
- [ ] 커스텀 이미지 `docker build` 성공 출력
- [ ] 볼륨 생성·데이터 작성·컨테이너 삭제·재연결 후 데이터 출력
- [ ] 바인드 마운트 변경 전/후 `curl` 출력

## 스크린샷
- [ ] 브라우저 `http://localhost:8080` 주소창과 웹 화면
- [ ] 브라우저 `http://localhost:8081` 주소창과 웹 화면
- [ ] 바인드 마운트 수정 후 브라우저 화면
- [ ] VS Code에서 GitHub 로그인 및 저장소 연동 화면
- [ ] GitHub 저장소의 README와 파일 목록

## 증거 파일명 권장
- `01-docker-version.png`
- `02-docker-info.png`
- `03-hello-world.png`
- `04-ubuntu-container.png`
- `05-custom-image-build.png`
- `06-web-8080.png`
- `07-web-8081.png`
- `08-bind-mount-before-after.png`
- `09-volume-persistence.png`
- `10-vscode-github.png`

캡처 파일은 `evidence/screenshots/`에 저장하고, 로그 텍스트는 `evidence/logs/`에 저장한다.
