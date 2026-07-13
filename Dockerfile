# syntax=docker/dockerfile:1
# -----------------------------------------------------------------------------
# Dockerfile for the al-folio Jekyll site.
# Based on the official Ruby image pinned to the project's .ruby-version.
# -----------------------------------------------------------------------------
FROM ruby:3.3.5-slim

# System dependencies:
#   - build-essential / autoconf / g++ / make : compile native gem extensions
#   - libxml2-dev                             : nokogiri and friends
#   - imagemagick + libmagickwand-dev         : jekyll-imagemagick plugin
#   - nodejs                                  : JS runtime for mini_racer / asset pipeline
#   - git                                     : some plugins query git during build
RUN apt-get update -qq \
    && apt-get install -y --no-install-recommends \
        build-essential \
        autoconf \
        g++ \
        make \
        libxml2-dev \
        imagemagick \
        libmagickwand-dev \
        nodejs \
        git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /srv/jekyll

# Match the Bundler version recorded in Gemfile.lock (BUNDLED WITH 4.0.15).
RUN gem install bundler -v 4.0.15

# Install dependencies first so this layer is cached unless the gems change.
COPY Gemfile Gemfile.lock ./
RUN bundle install --jobs 4 --retry 3

# Copy the rest of the site. In development this is overridden by the
# bind-mount in docker-compose.yml so edits show up live.
COPY . .

EXPOSE 4000

# Serve on all interfaces so the port is reachable from the host.
CMD ["bundle", "exec", "jekyll", "serve", "--watch", "--force_polling", "--host", "0.0.0.0", "--port", "4000"]
