
FROM ubuntu:24.04 AS builder
WORKDIR /app

RUN echo "Hello from Stage 1!" > message.txt

FROM ubuntu:24.04

WORKDIR /app

# Copy file from Stage 1
COPY --from=builder /app/message.txt .

# Display the file
CMD ["cat", "message.txt"]

