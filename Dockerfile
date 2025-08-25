FROM node:20-alpine

WORKDIR /usr/src/app
COPY . .
RUN npm install

# install PostgreSQL client for new version
RUN apk add --no-cache postgresql-client

CMD ["node", "index.js"]
