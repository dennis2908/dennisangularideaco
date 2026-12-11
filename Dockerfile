FROM node:16

WORKDIR /usr/src/app
COPY ./package*.json .
RUN npm i --legacy-peer-deps
RUN npm i -g @angular/cli@16.2.0-next.1
COPY ./ .
ENV NODE_OPTIONS="--max-old-space-size=4096"
RUN npm run build
EXPOSE 4200
CMD ["npx", "ng", "serve", "--host", "0.0.0.0"]