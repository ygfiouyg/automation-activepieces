FROM node:18-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends \
    git python3 make g++ ca-certificates && rm -rf /var/lib/apt/lists/*
RUN npm install -g @activepieces/piece-engine @activepieces/server-common
ENV AP_PORT=7860
ENV AP_HOST=0.0.0.0
ENV AP_ENGINE_EXECUTOR_MODE=EMBEDDED
EXPOSE 7860
CMD ["npx", "@activepieces/server", "--port", "7860"]
