# ---- Hardhat Contracts Stage ----
FROM node:18 AS contracts

WORKDIR /app
COPY package*.json ./
RUN npm install

COPY . .
RUN npx hardhat compile

CMD ["npx", "hardhat", "node"]


# ---- Frontend Stage ----
FROM node:18 AS frontend

WORKDIR /app

COPY frontend/package*.json ./frontend/

RUN cd frontend && npm install --legacy-peer-deps

COPY frontend ./frontend

WORKDIR /app/frontend

CMD ["npm","run","dev"]