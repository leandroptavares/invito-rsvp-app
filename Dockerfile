FROM ruby:3.2

# Install system packages
RUN apt-get update -qq && apt-get install -y \
  build-essential libpq-dev nodejs yarn

# Set working directory
WORKDIR /app

# Copy Gem and Yarn files before app source to cache dependencies
COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY package.json yarn.lock ./
RUN yarn install

# Copy rest of the app
COPY . .

# Precompile assets
RUN bundle exec rails assets:precompile

# Expose port Railway uses
ENV PORT=8080
EXPOSE 8080

# Start Puma/Rails
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "8080"]
