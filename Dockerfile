# syntax=docker/dockerfile:1

ARG NODE_VERSION=22.12.0
ARG NPM_TOKEN

FROM node:${NODE_VERSION}-alpine

# Use production node environment by default.
# ENV NODE_ENV=production
ENV NODE_AUTH_TOKEN=NPM_TOKEN

WORKDIR /usr/src/app

COPY . /usr/src/app

RUN echo "//npm.pkg.github.com/:_authToken"'"'${NODE_AUTH_TOKEN}'"' > /usr/src/app/.npmrc

RUN npm i --yes

RUN rm -f /usr/src/app/.npmrc

EXPOSE 3000

CMD [ "npm", "start" ]