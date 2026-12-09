FROM node:18-bookworm

# Install system dependencies for Discord voice, Vosk FFI, and native builds
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    make \
    g++ \
    libffi-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Allow older ffi-napi C++ bindings (used by vosk) to compile on Node 18
ENV CXXFLAGS="-fpermissive"

# Copy package files and install dependencies
COPY package.json ./
RUN npm install --legacy-peer-deps

# Copy the rest of the bot's source code and Vosk models
COPY . .

CMD ["node", "index.js"]
