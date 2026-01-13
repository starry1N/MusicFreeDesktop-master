FROM node:20-bullseye

RUN apt-get update && \
    apt-get install -y python3 build-essential git

WORKDIR /app

COPY . .

RUN npm install
RUN npx electron-rebuild -f -w better-sqlite3

CMD ["bash"]
