FROM alpine:3.22
USER root
RUN apk add --no-cache python3 py3-pip ffmpeg nodejs npm
RUN pip3 install yt-dlp --break-system-packages
RUN npm install -g n8n
EXPOSE 5678
ENTRYPOINT ["n8n"]

RUN adduser -D -h /home/node node
RUN mkdir -p /home/node/output && chown node:node /home/node/output
USER node