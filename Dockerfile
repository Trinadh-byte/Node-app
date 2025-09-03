FROM node:19-alpine as first-stage
WORKDIR /home/node/
COPY package.json ./
RUN npm install
COPY . .
EXPOSE 3000

FROM first-stage
RUN npm install --prod
COPY . .
CMD ["node", "server.js"]
