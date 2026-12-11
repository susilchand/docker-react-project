# 1. Select the base image
FROM node:22-alpine

# 2. Set the working directory
WORKDIR /app

# 3. Copy package files
COPY package*.json ./

# 4. Install dependencies
RUN npm install

# 5. Copy the remaining project files
COPY . .

# 6. Expose application port
EXPOSE 5173

# 7. Start the application
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]