# Start from the official Nginx image
FROM nginx:latest

# Remove default nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy your static website into nginx web root
COPY ricerestaurantwebtemplate/ /usr/share/nginx/html/

# Expose port 80 (internal container port)
EXPOSE 80
