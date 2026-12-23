# FROM: Pull the base Nginx image
FROM nginx:alpine

# LABEL: Add image information (optional)
LABEL maintainer="devops@example.com"

# ENV: Set environment variables
ENV APP_HOME=/usr/share/nginx/html
ENV APP_PORT=80

# WORKDIR: Set the working directory
WORKDIR ${APP_HOME}

# RUN: Execute commands inside the image
RUN apk update && \
    apk upgrade && \
    rm -rf /var/cache/apk/*

# COPY: Copy application files from host to container
COPY index.html ${APP_HOME}/index.html

# ADD: Copy files/directories or extract local archives

# EXPOSE: Document the port used by Nginx
EXPOSE 80

# ENTRYPOINT: Specify the main executable
ENTRYPOINT ["nginx"]

# CMD: Specify default arguments for ENTRYPOINT
CMD ["-g", "daemon off;"]
