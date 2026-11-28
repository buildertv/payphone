FROM node:22-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/* && corepack enable
WORKDIR /app
COPY . .
RUN pnpm install --frozen-lockfile && pnpm run build
ENV CI=1 WRANGLER_SEND_METRICS=false
EXPOSE 8787
CMD ["sh", "-c", "pnpm exec wrangler d1 migrations apply DB --local --persist-to /data && exec pnpm exec wrangler dev --ip 0.0.0.0 --port 8787 --persist-to /data --test-scheduled"]
