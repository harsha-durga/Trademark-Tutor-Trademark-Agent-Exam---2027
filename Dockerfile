# Use official lightweight Nginx Alpine image
FROM nginx:1.27-alpine

# Remove default Nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy custom Nginx configuration for security headers & caching
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy the Trade Mark Tutor static application
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Healthcheck to ensure Nginx is serving the page
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://localhost/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
