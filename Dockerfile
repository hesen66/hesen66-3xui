FROM alpine:3.19

# Install dependencies
RUN apk add --no-cache \
    bash \
    curl \
    wget \
    unzip \
    sqlite \
    python3 \
    py3-pip \
    socat \
    tar \
    gzip

# Install x-ui
RUN bash -c "$(curl -L https://github.com/mhsanaei/3x-ui/raw/master/install.sh)" @

# Create data directory
RUN mkdir -p /etc/x-ui

# Copy entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Expose ports
EXPOSE 54321

# Start
ENTRYPOINT ["/entrypoint.sh"]
