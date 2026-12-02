FROM node:22

WORKDIR /opt/dynak.com
COPY package.json yarn.lock ./
RUN corepack enable && corepack prepare yarn@1.22.22 --activate \
  && yarn install --frozen-lockfile
COPY . .
RUN npm install -g serve@14
RUN yarn build
EXPOSE 5000

CMD serve -s build & node server.js
