FROM ruby:2.2.0

RUN apt-get update -qq && apt-get install -y build-essential libpq-dev

RUN mkdir -p /spijs-rails/src/
WORKDIR /spijs-rails/src/

ADD Gemfile /spijs-rails/src/Gemfile
ADD Gemfile.lock /spijs-rails/src/Gemfile.lock

RUN bundle install

ADD . /spijs-rails/src/
