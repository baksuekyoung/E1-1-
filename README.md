# 개발자 작업실 구축 프로젝트 (My Developer Workstation)

박수경 | 입학 연수(Pre-course) 개발 환경 구축 미션

> 목표: 터미널, Docker, Git/GitHub를 직접 사용해 재현 가능한 개발 환경을 만들고, Docker 기반 웹 서버의 빌드·실행·포트 연결·파일 반영·데이터 영속성을 검증한다.

## 1. 프로젝트 개요

이 저장소는 개발 입문자를 위한 개발 워크스테이션 실습 결과물이다. NGINX 공식 이미지를 베이스로 간단한 웹 페이지를 제공하는 커스텀 이미지를 만들고, 포트 매핑과 바인드 마운트, Docker 볼륨을 각각 검증한다.

### 학습 목표

- 터미널에서 디렉터리와 파일을 생성·이동·복사·삭제한다.
- 절대 경로와 상대 경로, 파일 권한(r/w/x)을 이해한다.
- Docker 이미지와 컨테이너의 차이를 설명한다.
- Dockerfile로 커스텀 이미지를 빌드한다.
- 호스트 포트와 컨테이너 포트를 연결한다.
- 바인드 마운트와 Docker 볼륨의 차이를 검증한다.
- Git으로 변경 이력을 관리하고 GitHub 원격 저장소에 게시한다.

## 2. 실행 환경

아래 항목은 **실제 실행한 뒤 본인 환경에 맞게 수정**한다. 확인하지 않은 버전이나 결과를 성공으로 기재하지 않는다.

| 항목             | 기록                                              |
| ---------------- | ------------------------------------------------- |
| 사용자           | 박수경                                            |
| OS               | `[예: macOS / Ubuntu / Windows 11]`               |
| 터미널/쉘        | `[예: Terminal / zsh]`                            |
| Docker 실행 환경 | `[예: OrbStack / Docker Desktop / Docker Engine]` |
| Docker 버전      | `[docker --version 결과]`                         |
| Git 버전         | `[git --version 결과]`                            |
| 실행 날짜        | `[YYYY-MM-DD]`                                    |

### macOS 서울캠퍼스 안내 (OrbStack)

캠퍼스 보안 정책으로 `sudo` 권한이나 Docker 데몬 제어가 제한되는 경우 OrbStack을 사용할 수 있다. OrbStack 앱을 실행한 뒤 터미널에서 `docker` 명령이 동작하는지 확인한다. OrbStack이 설치되어 있지 않다면 교육기관의 설치 안내와 정책을 먼저 확인한다. 다른 운영체제에서는 Docker Desktop 또는 Docker Engine 등 해당 환경에서 승인된 실행 환경을 사용한다.

## 3. 저장소 구조

```text
my-developer-workstation/
├── README.md
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .gitignore
├── site/
│   ├── index.html
│   └── style.css
├── scripts/
│   ├── setup.sh
│   ├── docker-test.sh
│   └── volume-test.sh
├── docs/
│   ├── TEST-CASES.md
│   ├── TROUBLESHOOTING.md
│   └── EVIDENCE-CHECKLIST.md
└── evidence/
    ├── logs/
    │   └── README.md
    └── screenshots/
        └── README.md
```

## 4. 수행 체크리스트

체크 표시는 실제 수행 및 증거 확보 후 변경한다.

- [ ] 터미널 기본 조작: 위치·목록·이동·생성·복사·이름 변경·삭제
- [ ] 파일 내용 확인 및 빈 파일 생성
- [ ] 파일 1개와 디렉터리 1개의 권한 변경 전/후 확인
- [ ] Docker 버전 및 엔진 상태 확인
- [ ] `hello-world` 실행
- [ ] Ubuntu 컨테이너 내부에서 `ls`, `echo` 실행
- [ ] 이미지·컨테이너·로그·리소스 확인
- [ ] Dockerfile 기반 커스텀 이미지 빌드 및 실행
- [ ] 서로 다른 호스트 포트 2개로 접속 확인
- [ ] 바인드 마운트 파일 변경 반영 확인
- [ ] 컨테이너 삭제 후에도 Docker 볼륨 데이터가 유지되는지 확인
- [ ] Git 사용자 정보·기본 브랜치 설정
- [ ] GitHub 원격 저장소 연결 및 push
- [ ] README와 증거 파일을 저장소에서 확인

## 5. 개발 환경 및 터미널 기본 실습

저장소를 내려받거나 프로젝트 폴더로 이동한 뒤 실행한다.

```bash
pwd
ls -la
mkdir -p practice/subfolder
cd practice
touch empty.txt
echo "터미널 실습" > note.txt
cat note.txt
cp note.txt note-copy.txt
mv note-copy.txt renamed-note.txt
ls -la
cd ..
```

삭제 명령은 대상 경로를 반드시 확인한 뒤 실행한다.

```bash
rm practice/renamed-note.txt
rmdir practice/subfolder
```

`rmdir`은 비어 있는 디렉터리만 삭제한다. `rm -r`은 하위 파일까지 삭제하므로 실습 대상 경로를 확인하지 않고 사용하지 않는다.

### 절대 경로와 상대 경로

- 절대 경로: 루트(`/`)부터 시작하는 전체 위치. 예: `/Users/username/project/site/index.html`
- 상대 경로: 현재 작업 위치를 기준으로 한 위치. 예: `site/index.html`
- 확인 명령: `pwd`, `ls`, `cd`

### 파일 권한 실습

프로젝트 루트에서 실행한다.

```bash
touch permission-demo.txt
mkdir permission-demo
ls -l permission-demo.txt
ls -ld permission-demo
chmod 644 permission-demo.txt
chmod 755 permission-demo
ls -l permission-demo.txt
ls -ld permission-demo
```

권한 숫자는 소유자·그룹·기타 사용자 순서이며 읽기(r)=4, 쓰기(w)=2, 실행(x)=1의 합이다.

- `644`: 소유자 읽기/쓰기, 그룹 읽기, 기타 사용자 읽기
- `755`: 소유자 읽기/쓰기/실행, 그룹 및 기타 사용자 읽기/실행

실습 후 임시 파일은 필요에 따라 정리한다.

## 6. Docker 설치 및 기본 점검

Docker 또는 OrbStack 실행 환경을 먼저 실행한다.

```bash
docker --version
docker info
git --version
```

`docker info`에서 서버 정보가 표시되어야 Docker 엔진에 연결된 것이다. `Cannot connect to the Docker daemon` 오류가 나오면 Docker/OrbStack 앱 실행 상태와 터미널 연결을 확인한다.

### hello-world

```bash
docker run --rm hello-world
```

성공 시 Docker가 테스트 이미지를 내려받아 안내 메시지를 출력한다. 실제 출력 일부를 `evidence/logs/`에 저장한다.

### Ubuntu 컨테이너

```bash
docker run -it --name ubuntu-practice ubuntu:22.04 bash
```

컨테이너 안에서:

```bash
ls
echo "Hello from Ubuntu container"
exit
```

종료 후 상태 확인:

```bash
docker ps -a
```

- `exit`: 현재 셸을 종료한다. 실행 방식에 따라 컨테이너가 종료될 수 있다.
- `docker exec -it 컨테이너명 bash`: 실행 중인 컨테이너에 새 셸을 연다.
- `docker attach 컨테이너명`: 컨테이너의 주 프로세스 입출력에 연결한다. 빠져나올 때 프로세스 종료에 유의한다.

### 이미지·컨테이너·로그·리소스 확인

```bash
docker images
docker ps
docker ps -a
docker logs <컨테이너명>
docker stats --no-stream
```

`<컨테이너명>`은 실제 컨테이너 이름으로 바꾼다. `docker stats`는 실행 중인 컨테이너가 없으면 표시할 항목이 없을 수 있다.

## 7. 커스텀 웹 서버 이미지 제작

### 선택한 베이스 이미지

- 베이스: `nginx:alpine` (공식 NGINX 이미지)
- 커스텀: 직접 작성한 `site/index.html`, `site/style.css`를 NGINX 기본 웹 루트에 복사한다.
- 목적: 별도의 웹 서버 코드를 처음부터 구현하지 않고, 기존 웹 서버 이미지를 활용해 정적 콘텐츠를 제공한다.

### 빌드

프로젝트 루트에서:

```bash
docker build -t sukyung-workstation-web:1.0 .
docker images
```

### 실행 및 포트 매핑

```bash
docker run -d --name workstation-web-8080 -p 8080:80 sukyung-workstation-web:1.0
docker ps
curl http://localhost:8080
```

브라우저에서 `http://localhost:8080`을 열고 주소창과 웹 페이지가 함께 보이도록 캡처한다.

두 번째 호스트 포트에서도 확인한다.

```bash
docker run -d --name workstation-web-8081 -p 8081:80 sukyung-workstation-web:1.0
curl http://localhost:8081
```

`-p 8080:80`은 내 컴퓨터(호스트)의 8080 포트를 컨테이너 내부 NGINX의 80 포트에 연결한다. 사용 중인 포트라면 호스트 포트를 다른 번호로 변경한다.

### 컨테이너 로그 및 정리

```bash
docker logs workstation-web-8080
docker stop workstation-web-8080 workstation-web-8081
docker rm workstation-web-8080 workstation-web-8081
```

## 8. 바인드 마운트: 호스트 변경 내용 반영

바인드 마운트는 내 컴퓨터의 특정 폴더를 컨테이너 내부 경로와 연결한다.

```bash
docker run -d --name workstation-bind -p 8082:80 \
  --mount type=bind,source="$(pwd)/site",target=/usr/share/nginx/html \
  nginx:alpine
```

호스트의 `site/index.html`을 편집하고 저장한 뒤:

```bash
curl http://localhost:8082
```

변경된 문구가 응답에 나타나는지 확인한다. 브라우저에서도 `http://localhost:8082`를 새로고침한다.

검증 후:

```bash
docker stop workstation-bind
docker rm workstation-bind
```

바인드 마운트는 호스트 폴더의 변경이 컨테이너에 즉시 반영되는지 확인하는 용도다. 운영체제별 경로 및 파일 공유 권한에 차이가 있을 수 있다.

## 9. Docker 볼륨: 컨테이너 삭제 후 데이터 유지

Docker 볼륨은 컨테이너 생명주기와 분리해 데이터를 보관한다.

```bash
docker volume create workstation-data
docker run -d --name volume-test -v workstation-data:/data ubuntu:22.04 sleep infinity
docker exec volume-test bash -lc "echo 'persistent data by 박수경' > /data/message.txt && cat /data/message.txt"
docker rm -f volume-test
```

새 컨테이너에 같은 볼륨을 연결한다.

```bash
docker run -d --name volume-test-2 -v workstation-data:/data ubuntu:22.04 sleep infinity
docker exec volume-test-2 cat /data/message.txt
docker volume inspect workstation-data
```

첫 번째 컨테이너를 삭제한 뒤에도 `persistent data by 박수경` 문구가 출력되면 영속성 검증 성공이다.

정리할 때는 데이터가 더 이상 필요하지 않은지 확인한다.

```bash
docker rm -f volume-test-2
# 데이터까지 삭제해도 되는 경우에만 실행
docker volume rm workstation-data
```

## 10. Git 설정 및 GitHub 연동

개인 이메일 주소를 공개하고 싶지 않다면 GitHub에서 제공하는 noreply 주소를 사용할 수 있다.

```bash
git config --global user.name "박수경"
git config --global user.email "본인의 GitHub 이메일 또는 noreply 이메일"
git config --global init.defaultBranch main
git config --list
```

GitHub에서 새 저장소를 만든 뒤, 프로젝트 루트에서:

```bash
git init
git branch -M main
git add .
git status
git commit -m "Initial developer workstation project"
git remote add origin https://github.com/본인아이디/my-developer-workstation.git
git remote -v
git push -u origin main
```

이미 `origin`이 등록되어 있다는 오류가 나오면 `git remote -v`로 확인하고, 필요할 때만 `git remote set-url origin 저장소주소`를 사용한다.

VS Code에서 폴더를 열고 GitHub 계정으로 로그인한 뒤 Source Control에서 저장소와 변경 사항이 보이는지 확인한다.

**보안 주의:** 비밀번호, Personal Access Token(PAT), SSH 개인키, 인증 코드를 README나 스크린샷에 넣지 않는다. 토큰을 명령행에 직접 입력하거나 파일에 저장하지 않는다.

## 11. Docker Compose (보너스)

`docker-compose.yml`을 사용하면 실행 설정을 파일로 관리할 수 있다.

```bash
docker compose up -d --build
docker compose ps
docker compose logs
```

브라우저에서 `http://localhost:8083`을 확인한다.

```bash
docker compose down
```

Compose는 컨테이너 실행 옵션과 서비스를 YAML 파일로 문서화해 반복 실행을 쉽게 한다.

## 12. 검증 결과 요약

아래 표는 실습을 마친 후 실제 결과로 채운다.

| 검증 항목     | 실행 명령/방법                | 실제 결과            | 증거                    |
| ------------- | ----------------------------- | -------------------- | ----------------------- |
| Docker 버전   | `docker --version`            | `[기록]`             | `evidence/logs/`        |
| Docker 엔진   | `docker info`                 | `[기록]`             | `evidence/logs/`        |
| hello-world   | `docker run --rm hello-world` | `[성공/실패]`        | `evidence/logs/`        |
| 커스텀 이미지 | `docker build ...`            | `[성공/실패]`        | `evidence/logs/`        |
| 포트 8080     | 브라우저/curl                 | `[응답 내용]`        | `evidence/screenshots/` |
| 포트 8081     | 브라우저/curl                 | `[응답 내용]`        | `evidence/screenshots/` |
| 바인드 마운트 | 호스트 파일 수정 후 curl      | `[변경 반영 여부]`   | `evidence/screenshots/` |
| 볼륨 영속성   | 컨테이너 삭제 후 재연결       | `[데이터 유지 여부]` | `evidence/logs/`        |
| GitHub push   | `git push -u origin main`     | `[성공/실패]`        | 저장소 URL              |

## 13. 트러블슈팅

문제와 해결 사례는 실제로 겪은 내용으로 보완한다. 예시는 `docs/TROUBLESHOOTING.md`에 정리했다.

## 14. 제출 전 최종 확인

- [ ] README의 OS·쉘·Docker·Git 버전을 실제 값으로 수정했다.
- [ ] 예시/대괄호 형태의 미작성 결과를 실제 결과로 바꿨다.
- [ ] 명령어와 출력 결과가 함께 보이는 로그를 첨부했다.
- [ ] 브라우저 캡처에 주소창과 포트 번호가 보인다.
- [ ] 바인드 마운트 변경 전/후를 비교했다.
- [ ] 컨테이너 삭제 전/후 볼륨 데이터가 유지되는 증거가 있다.
- [ ] 트러블슈팅 2건 이상을 실제 경험으로 작성했다.
- [ ] 토큰·비밀번호·개인키 등 민감정보가 없다.
- [ ] GitHub 저장소 링크로 모든 산출물에 접근할 수 있다.

---

**작성 원칙:** 이 저장소의 명령과 문서는 재현을 위한 실습 안내다. 실제 실행하지 않은 작업은 완료로 표시하지 않으며, 최종 제출 전 본인의 환경에서 모든 검증을 수행한다.
