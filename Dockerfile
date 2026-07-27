# Use the official Bun image
FROM oven/bun:1-alpine
WORKDIR /usr/src/app

# Install dependencies (utilizes Docker cache)
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

# Copy the rest of the code
COPY . .

# Run the app directly from TypeScript
USER bun
EXPOSE 3000
ENTRYPOINT [ "bun", "run", "src/index.ts" ]
