# 1. Use an official Node.js runtime as the base image
FROM node:18-alpine

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy package.json and package-lock.json first (optimizes build speed)
COPY package*.json ./

# 4. Install dependencies
RUN npm install

# 5. Copy the rest of your application code
COPY . .

# 6. Your app runs on port 3000, so expose it
EXPOSE 3000

# 7. Define the command to run your app
CMD ["node", "index.js"]