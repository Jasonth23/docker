# Stage Build
FROM cachac/dockerlabs_base:node14 AS build
WORKDIR /usr/src/app
#simular la construccion  de la app 

#stage release
FROM nginx:stable-alpine AS release

COPY --from=build /usr/src/app/dist /usr/share/nginx/html

RUN rm /etc/nginx/conf.d/default.conf

COPY nginx/nginx.conf /etc/nginx/conf.d

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]