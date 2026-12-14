const r = await fetch("https://news.scan-dish.tech/api/v1/stories?sort=hot&limit=10",
  { headers: { "X-Api-Key": process.env.NEWS_API_KEY } });
const d = await r.json();
for (const s of d.items) console.log(s.title);
