#!/bin/sh
set -e

echo "🚚 Starting Backend Entrypoint..."

# Check if DATABASE_URL is set
if [ -z "$DATABASE_URL" ]; then
  echo "⚠️ DATABASE_URL is not set. Skipping migrations."
else
  echo "🔄 Running database migrations..."
  npx prisma migrate deploy
fi

echo "🚀 Starting Express application..."
exec "$@"
