FROM nginx:alpine

# Remove the default NGINX configuration
RUN rm /etc/nginx/conf.d/default.conf

# Copy your template file
COPY nginx.conf.template /etc/nginx/templates/nginx.conf.template

# Use the template to create the final config file when the container starts
CMD ["/bin/sh", "-c", "envsubst '${OPENAI_DOMAIN} ${GEMINI_DOMAIN}' < /etc/nginx/templates/nginx.conf.template > /etc/nginx/conf.d/default.conf && exec nginx -g 'daemon off;'"]