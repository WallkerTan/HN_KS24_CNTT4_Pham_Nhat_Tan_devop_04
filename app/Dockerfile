# ---- Giai đoạn 1: build jar ----
FROM gradle:8.10-jdk17 AS build
WORKDIR /src
COPY build.gradle settings.gradle ./
COPY src ./src
RUN gradle bootJar -x test --no-daemon

# ---- Giai đoạn 2: tạo runtime Java thu gọn ----
FROM eclipse-temurin:17-jdk-alpine AS jre
RUN jlink \
    --add-modules java.base,java.compiler,java.desktop,java.instrument,java.management,java.naming,java.net.http,java.prefs,java.rmi,java.scripting,java.security.jgss,java.security.sasl,java.sql,java.transaction.xa,java.xml,jdk.httpserver,jdk.unsupported,jdk.crypto.ec,jdk.management,jdk.zipfs \
    --strip-debug --no-man-pages --no-header-files --compress=2 \
    --output /javaruntime

# ---- Giai đoạn 3: image cuối ----
FROM alpine:3.20
ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}
ENV JAVA_HOME=/opt/java
ENV PATH="/opt/java/bin:${PATH}"
RUN apk add --no-cache libstdc++ \
    && addgroup -S app && adduser -S app -G app
COPY --from=jre /javaruntime /opt/java
WORKDIR /app
COPY --from=build /src/build/libs/shoplite.jar /app/shoplite.jar
USER app
EXPOSE 8080
HEALTHCHECK --interval=10s --timeout=3s --start-period=40s --retries=5 \
  CMD wget -qO- http://localhost:8080/actuator/health | grep -q '"status":"UP"' || exit 1
ENTRYPOINT ["java", "-jar", "/app/shoplite.jar"]