FROM azul-zulu:25.38-25.0.5.1-jre-headless-alpine3.23@sha256:668eb9149588e2b0321fac071c254626087c7d373f574d395954cfa6d4aa50db

RUN apk upgrade --no-cache && apk add --no-cache bind-tools
RUN set -eux; \
    adduser -S app

RUN mkdir -p -m 777 /tmp/heapdump
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=80.0 -XX:InitialRAMPercentage=25.0 -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=/tmp/heapdump"

EXPOSE 8080

WORKDIR /

COPY ./target/app.jar /app.jar

USER app

CMD ["java", "-Dlogback.configurationFile=logback-container.xml", "-jar", "/app.jar"]
