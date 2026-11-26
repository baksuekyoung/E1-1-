#!/usr/bin/env bash
set -euo pipefail

IMAGE="sukyung-workstation-web:1.0"
NAME="workstation-web-test"

echo "== hello-world 테스트 =="
docker run --rm hello-world

echo "== 커스텀 이미지 빌드 =="
docker build -t "$IMAGE" .

echo "== 기존 테스트 컨테이너 정리 =="
docker rm -f "$NAME" >/dev/null 2>&1 || true

echo "== 웹 컨테이너 실행 =="
docker run -d --name "$NAME" -p 8080:80 "$IMAGE"

echo "== 컨테이너 상태 =="
docker ps --filter "name=$NAME"

echo "== HTTP 응답 확인 =="
curl --fail --show-error http://localhost:8080

echo
echo "브라우저에서 http://localhost:8080 을 열어 주소창과 화면을 캡처하세요."
echo "로그 확인: docker logs $NAME"
