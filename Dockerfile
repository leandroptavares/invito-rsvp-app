# Dockerfile

FROM ruby:3.3

# Install dependencies
RUN apt-get update -qq && apt-get install -y nodejs npm yarn build-essential libpq-dev

# Set working directory
WORKDIR /app

# Copy Gemfiles and install
COPY Gemfile* ./
RUN gem install bundler -v 2.5.21
RUN bundle install

# Copy rest of the app
COPY . .

# Precompile assets
RUN yarn install --frozen-lockfile
RUN RAILS_ENV=production bundle exec rails assets:precompile

# Expose port and run server
EXPOSE 3000
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
