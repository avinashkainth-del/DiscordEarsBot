FROM node:16-bookworm

# Install system dependencies for Discord voice, Vosk FFI, and native builds
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    make \
    g++ \
    libffi-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install --legacy-peer-deps

# Copy the rest of the bot's source code and Vosk models
COPY . .

CMD ["node", "index.js"]
