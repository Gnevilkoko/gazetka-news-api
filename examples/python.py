import os, requests
r = requests.get("https://news.scan-dish.tech/api/v1/news",
                 headers={"X-Api-Key": os.environ["NEWS_API_KEY"]},
                 params={"lang": "en", "topic": "tech", "limit": 10, "dedup": "true"})
for a in r.json()["items"]:
    print(a["publishedAt"], a["title"], a["url"])
