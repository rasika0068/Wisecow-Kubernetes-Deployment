
FROM ubuntu:24.04

# Install application dependencies
RUN apt-get update && apt-get install -y \
    fortune-mod \
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Add games utilities to PATH
ENV PATH="/usr/games:${PATH}"

# Set application directory
WORKDIR /app

# Copy Wisecow application
COPY wisecow.sh .

# Make script executable
RUN chmod +x wisecow.sh

# Application port
EXPOSE 4499

# Start application
CMD ["./wisecow.sh"]
