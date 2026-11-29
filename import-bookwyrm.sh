#!/bin/bash

set -euo pipefail

bundle install

curl -sSfL -o bookwyrm.xml "https://bookwyrm.social/user/kndsn/books/read/rss"

bundle exec jekyll-import rss --source bookwyrm.xml --tag books
