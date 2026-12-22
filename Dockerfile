FROM azul-zulu:27.30-27.0.1.1-jre-headless-alpine3.23@sha256:1485ac6ea429e61fad25da368a91267095dcd96453e70b97ffa159408bf496d0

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
