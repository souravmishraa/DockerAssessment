# Use Node.js 18 Alpine image
FROM node:18-alpine

# Create non-root user and group
# Alpine uses addgroup/adduser
RUN addgroup -S nodejs && adduser -S nodejs -G nodejs -u 1001

# Set working directory
WORKDIR /app

# Copy package files first for caching
COPY package*.json ./

# Install production dependencies only
RUN npm ci --only=production

# Copy application source code
COPY . .

# Change ownership of the application directory to the non-root user
RUN chown -R nodejs:nodejs /app

# Switch to non-root user
USER nodejs

# Expose port 3000
EXPOSE 3000

# Start the application
CMD ["node", "app.js"]
