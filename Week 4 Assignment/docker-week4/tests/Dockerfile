FROM mcr.microsoft.com/playwright:v1.58.2-jammy

WORKDIR /usr/src/app

COPY package*.json ./
RUN npm install

COPY . .

CMD ["npx", "playwright", "test"]
