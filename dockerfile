FROM nginx

WORKDIR /usr/share/nginx/html

ARG AUTOR

ENV ENV_AUTOR=$AUTOR

COPY Hello_docker.html .

RUN sed -e s/"HELLO DOCKER"/"$ENV_AUTOR"/ Hello_docker.html > index.html

RUN cp Hello_docker.html index.html

EXPOSE 80

CMD nginx -g 'daemon off;'
