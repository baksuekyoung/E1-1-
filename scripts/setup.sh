#!/usr/bin/env bash
set -euo pipefail

echo "== 개발 환경 기본 정보 =="
printf '\\n[현재 위치]\\n'
pwd
printf '\\n[파일 목록]\\n'
ls -la
printf '\\n[Docker 버전]\\n'
docker --version
printf '\\n[Git 버전]\\n'
git --version

echo
echo "Docker 엔진 연결 상태를 확인합니다."
docker info
