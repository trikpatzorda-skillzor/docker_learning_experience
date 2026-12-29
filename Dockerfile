##Basic docker filer##
##Got this from google and build on top##
FROM node:22-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev 2>/dev/null || true
COPY . .
EXPOSE 3000
CMD ["node", "app.js"]
