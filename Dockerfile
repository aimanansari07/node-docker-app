# 1. Start with an official Node.js runtime as a parent image
FROM node:18-alpine

# 2. Set the working directory in the container
WORKDIR /app

# 3. Copy package.json and package-lock.json to the working directory
COPY package*.json ./

# 4. Install application dependencies inside the container
RUN npm install

# 5. Copy the rest of your app's source code
COPY . .

# 6. Expose port 3000 to the outside world
EXPOSE 3000

# 7. Define the command to run your app
CMD [ "node", "server.js" ]