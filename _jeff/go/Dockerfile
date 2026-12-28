### See: devdocs/lib/docs/scrapers/go.rb
FROM golang:alpine AS builder

RUN go install golang.org/x/tools/cmd/godoc@latest

# Stage 2: Minimal runtime image
FROM alpine:latest

# Copy the compiled godoc binary and the Go standard library (needed by godoc to serve stdlib docs)
COPY --from=builder /go/bin/godoc /usr/local/bin/godoc
COPY --from=builder /usr/local/go /usr/local/go

ENV GOROOT=/usr/local/go
ENV PATH="/usr/local/go/bin:${PATH}"

EXPOSE 6060

CMD ["godoc", "-http=0.0.0.0:6060", "-v"]
