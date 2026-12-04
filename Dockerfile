# Reference image for the database; the Java server runs separately on the host.
FROM postgres:18.1-bookworm

HEALTHCHECK --interval=2s --timeout=3s --start-period=10s --retries=20 \
    CMD pg_isready -U "$POSTGRES_USER" -d "$POSTGRES_DB" || exit 1
