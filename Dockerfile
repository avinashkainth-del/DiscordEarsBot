FROM node:18-bullseye

# Install system dependencies required for Discord voice (ffmpeg) and native builds
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    make \
    g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of the bot's source code and Vosk models
COPY . .

CMD ["node", "index.js"]
