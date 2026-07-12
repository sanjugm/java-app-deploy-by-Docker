FROM ubuntu:latest

RUN apt update && \
    apt install -y openjdk-11-jdk wget

RUN wget https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.107/bin/apache-tomcat-9.0.107.tar.gz

RUN tar -xzf apache-tomcat-9.0.107.tar.gz -C /opt

RUN mv /opt/apache-tomcat-9.0.107 /opt/tomcat

WORKDIR /opt/tomcat

COPY Amazon.war webapps/

EXPOSE 8080

ENTRYPOINT ["sh","bin/catalina.sh","run"]