FROM golang:1.23-bullseye

# Install necessary tools
RUN apt-get update && apt-get install -y ca-certificates git && rm -rf /var/lib/apt/lists/*

# Create a non-root user
RUN useradd -r -u 1000 -m gitee

# Set the working directory
WORKDIR /app

# Copy the entire project into the container
COPY --chown=1000:1000 . .

# Use the non-root user
USER gitee

# Expose the port the app runs on (if needed for preview)
EXPOSE 8000

# Download dependencies
RUN go mod download

# Set the default command to bash for a dev environment
CMD ["/bin/bash"]
