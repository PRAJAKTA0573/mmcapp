
FROM tomcat:10.1-jdk17-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

COPY index.jsp /usr/local/tomcat/webapps/ROOT/index.jsp

COPY WEB-INF /usr/local/tomcat/webapps/ROOT/WEB-INF

RUN sed -i 's/port="8080"/port="10000"/' /usr/local/tomcat/conf/server.xml

EXPOSE 10000

CMD ["catalina.sh", "run"]
