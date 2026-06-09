FROM ubuntu:22.04
ENV MIDDLE_WARE=/u01/middleware

RUN apt update -y
RUN apt install -y openjdk-17-jdk

RUN mkdir -p /u01/middleware
WORKDIR /u01/middleware
COPY target/corona-1.0.jar .
COPY run.sh .
RUN chmod u+x run.sh

ENTRYPOINT [ "/u01/middleware/run.sh" ]
