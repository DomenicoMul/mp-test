FROM ruby:3.3-alpine

RUN apk update && apk add --no-cache build-base git

WORKDIR /site