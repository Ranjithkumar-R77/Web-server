# Use the official lightweight Nginx image
FROM nginx:1.27-alpine

# Copy the website into Nginx's default public directory
COPY index.html /usr/share/nginx/html/index.html

# Nginx listens on port 80 inside the container
EXPOSE 80

# Check that Nginx can serve HTTP requests
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1

# Run Nginx in the foreground so Docker can manage the process
CMD ["nginx", "-g", "daemon off;"]
