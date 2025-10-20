# Use official Node.js LTS image
FROM node:24

# Set working directory in container
WORKDIR /usr/src/app 

COPY package*.json ./
# Install app dependencies
RUN npm install
# Copy app source code to container
COPY . .
# Expose the port the app runs on
EXPOSE 3000
# Start the application
CMD ["node", "src/app.js"] 
