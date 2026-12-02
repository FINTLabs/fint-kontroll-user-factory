FROM gradle:8.7-jdk21 as builder
USER root
COPY . .
RUN gradle --no-daemon build

FROM eclipse-temurin:21-jre:nonroot@sha256:6685f53f44eb3e4878625c6995e05384066e9d400df2eb18fcc7888740492ec7
ENV JAVA_TOOL_OPTIONS -XX:+ExitOnOutOfMemoryError
COPY --from=builder /home/gradle/build/libs/fint-kontroll-user-factory-*.jar /data/app.jar
CMD ["/data/app.jar"]

