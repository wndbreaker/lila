# Retain the all-in-one image's MongoDB, Redis, websocket and supervisor setup.
FROM ghcr.io/lichess-org/lila-docker:main

# Remove the previous server libraries to avoid mixing dependency versions.
RUN rm -rf /lila/target/universal/stage
COPY target/universal/stage/ /lila/target/universal/stage/
COPY public/ /lila/public/
COPY public/ /lila/target/universal/stage/public/
