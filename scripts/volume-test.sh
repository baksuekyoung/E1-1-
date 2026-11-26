#!/usr/bin/env bash
set -euo pipefail

VOLUME="workstation-data"
FIRST="volume-test"
SECOND="volume-test-2"

docker rm -f "$FIRST" "$SECOND" >/dev/null 2>&1 || true
docker volume create "$VOLUME"

echo "== 첫 번째 컨테이너에 데이터 작성 =="
docker run -d --name "$FIRST" -v "$VOLUME:/data" ubuntu:22.04 sleep infinity
docker exec "$FIRST" bash -lc "echo 'persistent data by 박수경' > /data/message.txt && cat /data/message.txt"

echo "== 첫 번째 컨테이너 삭제 =="
docker rm -f "$FIRST"

echo "== 새 컨테이너에서 데이터 확인 =="
docker run -d --name "$SECOND" -v "$VOLUME:/data" ubuntu:22.04 sleep infinity
docker exec "$SECOND" cat /data/message.txt
docker volume inspect "$VOLUME"

echo "위에서 동일한 문구가 다시 출력되면 볼륨 영속성 검증 성공입니다."
echo "검증 후 정리: docker rm -f $SECOND"
echo "볼륨까지 삭제하려면 데이터가 더 이상 필요 없는지 확인 후 docker volume rm $VOLUME"
