WORKDIR /app
COPY package*.json ./

RUN apt-get update -qq && apt-get install -y build-essential libpq-dev curl
# Install Node.js and npm
RUN curl -sL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get install -y nodejs


RUN npm install
# If using Yarn:
# COPY package.json yarn.lock ./
RUN npm install -g yarn && yarn install --check-files

# Rails app lives here
WORKDIR /rails
