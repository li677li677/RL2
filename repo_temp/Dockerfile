FROM golang:1.23-bullseye

RUN apt-get update && apt-get install -y ca-certificates git && rm -rf /var/lib/apt/lists/*

RUN useradd -r -u 1000 -m gitee

WORKDIR /app

COPY --chown=1000:1000 . .

USER gitee

RUN git init && git config user.name "gitee" && git config user.email "gitee@example.com"

RUN go mod download

CMD ["/bin/bash"]
