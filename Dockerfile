FROM ubuntu:22.04@sha256:<pinned-digest>

RUN apt-get update && \
apt-get install -y --no-install-recommends default-jdk curl ca-certificates && \
rm -rf /var/lib/apt/lists/* && \
groupadd -r tomcat && useradd -r -g tomcat -d /opt/tomcat -s /sbin/nologin tomcat && \
mkdir -p /opt/tomcat

WORKDIR /opt/tomcat
ADD ./target/*.war /opt/tomcat/webapps/
RUN mv /opt/tomcat/webapps/*.war /opt/tomcat/webapps/myapp.war
EXPOSE 8080

CMD ["/opt/tomcat/bin/catalina.sh", "run"]
