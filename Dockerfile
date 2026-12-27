FROM node:22-bookworm-slim
ENV DEBIAN_FRONTEND=noninteractive TZ=Etc/UTC PUPPETEER_SKIP_DOWNLOAD=true
RUN apt-get update && apt-get install -y chromium fonts-noto-cjk fonts-noto-color-emoji ca-certificates && apt-get clean && rm -rf /var/lib/apt/lists/*
WORKDIR /app
ADD https://codeload.github.com/balloob/home-assistant-addons/tar.gz/refs/heads/main /tmp/upstream.tar.gz
RUN tar -xzf /tmp/upstream.tar.gz --strip-components=3 -C /app home-assistant-addons-main/puppet/ha-puppet && rm /tmp/upstream.tar.gz && npm ci --omit=dev
CMD ["node", "http.js"]
