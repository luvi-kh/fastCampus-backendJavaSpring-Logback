#!/bin/bash

# 실행할 프로파일 설정 (인자가 없으면 기본값으로 local 사용)
PROFILE=${1:-local}

# 1. 기존에 실행 중인 애플리케이션 프로세스 종료
echo "Stopping existing application..."
pkill -f "logback" || true
sleep 1

# 2. Gradle 빌드 (테스트 제외)
echo "Building project..."
./gradlew clean bootJar -x test

# 3. 빌드된 JAR 파일 찾기 (-plain.jar 제외)
JAR_FILE=$(find build/libs -name "*.jar" ! -name "*-plain.jar" | head -n 1)

if [ -z "$JAR_FILE" ]; then
  echo "JAR file not found!"
  exit 1
fi

# 4. 프로파일을 지정하여 애플리케이션 실행
echo "Starting $JAR_FILE with profile: $PROFILE..."
java -jar -Dspring.profiles.active="$PROFILE" "$JAR_FILE"
