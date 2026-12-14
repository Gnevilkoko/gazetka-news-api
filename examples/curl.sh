#!/bin/sh
K=${NEWS_API_KEY:?set NEWS_API_KEY}
B=https://news.scan-dish.tech/api/v1
curl -s -H "X-Api-Key: $K" "$B/news?lang=en&topic=tech&limit=5"
curl -s -H "X-Api-Key: $K" "$B/stories?sort=hot&limit=5"
curl -s -H "X-Api-Key: $K" "$B/news?country=PL&format=rss" > pl.rss
