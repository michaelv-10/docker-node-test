# Step 1: Base Image
FROM node:20-alpine

# Step 2: Create App Directory
WORKDIR /App

# Step 3: Copy Package Files
COPY package*.json ./

# Step 4: Install Dependencies
RUN npm install

# Step 5: Copy Source Code
COPY . .

# Step 6: Expose Port
EXPOSE 3000

# Step 7: Start App
CMD ["node", "index.js"]