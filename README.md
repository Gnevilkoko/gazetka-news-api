# Gazetka News API

Real-time news API with **story deduplication**, topics, regions and short AI summaries.
**783 sources · 34k articles/day · 6k stories/day · 15 countries · 61 topics** (RU, UA, BY, KZ, UZ, KG, TJ, AM, GE, AZ, MD, PL, DE, ES, US).

- REST: JSON, NDJSON, RSS
- **MCP server** (remote, streamable HTTP) for Claude, Cursor, any MCP client
- Webhooks, saved filters
- Stories: one event from 40 outlets = one card (e5 embeddings)
- Ready n8n workflows: Telegram autopost, morning digest, webhook → video

🌐 Site & free key: https://news.scan-dish.tech · 📖 Docs: https://news.scan-dish.tech/docs · OpenAPI: https://news.scan-dish.tech/api/v1/openapi.json

## Quick start

Get a key at https://news.scan-dish.tech (24h trial, 1000 req/day, no card).

```bash
curl -H "X-Api-Key: nk_YOUR_KEY" \
  "https://news.scan-dish.tech/api/v1/news?lang=ru&topic=tech&limit=10"
```

| Endpoint | What |
|---|---|
| `GET /news` | articles: `lang, topic, country, region, q, from, to, media, minImportance, dedup, fields, format=json\|ndjson\|rss` |
| `GET /news/{id}` | one article |
| `GET /stories?sort=hot` | deduplicated stories |
| `GET /topics`, `/regions`, `/sources` | dictionaries |
| `/filters`, `/webhooks` | saved filters & push delivery |
| `POST /mcp` | MCP server |

More: [examples/](examples/) (curl, Python, Node).

## MCP (Claude Desktop / Cursor / Claude Code)

```json
{
  "mcpServers": {
    "gazetka-news": {
      "url": "https://news.scan-dish.tech/api/v1/mcp",
      "headers": { "X-Api-Key": "nk_YOUR_KEY" }
    }
  }
}
```

Claude Code: `claude mcp add --transport http gazetka-news https://news.scan-dish.tech/api/v1/mcp --header "X-Api-Key: nk_YOUR_KEY"`

Kiro: [![Add to Kiro](https://kiro.dev/images/add-to-kiro.svg)](https://kiro.dev/launch/mcp/add?name=gazetka-news&config=%7B%22url%22%3A%22https%3A%2F%2Fnews.scan-dish.tech%2Fapi%2Fv1%2Fmcp%22%2C%22headers%22%3A%7B%22X-Api-Key%22%3A%22%24%7BGAZETKA_API_KEY%7D%22%7D%2C%22disabled%22%3Afalse%2C%22autoApprove%22%3A%5B%5D%7D) (set `GAZETKA_API_KEY` to your free key from [news.scan-dish.tech](https://news.scan-dish.tech/en/))

## AI agents (LangChain, CrewAI, OpenAI tools)

[gazetka-tools](https://github.com/Gnevilkoko/gazetka-tools) — `search_news` and `top_stories` as ready tools for LangChain/LangGraph, CrewAI and OpenAI function calling. Zero deps.

## GitHub Action

[news-digest-action](https://github.com/Gnevilkoko/news-digest-action) — daily news digest as an issue, README block or Telegram post, straight from your workflows.

## n8n

Import any JSON from [n8n/](n8n/): `tg-autopost.json` (news → Telegram channel), `daily-digest.json` (morning digest), `webhook-video.json` (webhook → video pipeline).

## Telegram bot without a server

[telegram-news-autopost-bot](https://github.com/Gnevilkoko/telegram-news-autopost-bot) — a template repo: fork it, add two secrets, and GitHub Actions posts fresh news to your channel every 30 minutes. Free.

Same for Discord and Slack: [discord-slack-news-bot](https://github.com/Gnevilkoko/discord-slack-news-bot).

No-code: [n8n workflow](https://github.com/Gnevilkoko/n8n-news-workflow), [Google Sheets monitoring](https://github.com/Gnevilkoko/news-monitoring-google-sheets). Snippets: [cis-news-api-examples](https://github.com/Gnevilkoko/cis-news-api-examples). Plugins: [Home Assistant](https://github.com/Gnevilkoko/home-assistant-local-news), [WordPress](https://github.com/Gnevilkoko/wordpress-cis-news-widget). Free [regional RSS](https://gnevilkoko.github.io/cis-news-today/regions.html).

## Free headlines site, RSS and widget

[CIS news today](https://gnevilkoko.github.io/cis-news-today/) — top 40 headlines per country, updated hourly. Free RSS (`/kz.xml`) and JSON (`/kz.json`) per country, plus a one-line [website widget](https://gnevilkoko.github.io/cis-news-today/widget.html).

## Sources

The full list of 880+ covered outlets with their RSS feeds and sitemaps is open: [awesome-cis-news-sources](https://github.com/Gnevilkoko/awesome-cis-news-sources).

Overview article: [A news API for Russia, Kazakhstan, Uzbekistan and the CIS](https://telegra.ph/A-news-API-for-Russia-Kazakhstan-Uzbekistan-and-the-CIS-783-sources-JSONRSSMCP-12-14) 

## Country guides

[Kazakhstan](https://telegra.ph/Kazakhstan-News-API-52-local-outlets-in-one-JSON-feed-12-14) · [Uzbekistan](https://telegra.ph/Uzbekistan-News-API-60-local-outlets-in-one-JSON-feed-12-14) · [Belarus](https://telegra.ph/Belarus-News-API-49-local-outlets-in-one-JSON-feed-12-14) · [Kyrgyzstan](https://telegra.ph/Kyrgyzstan-News-API-46-local-outlets-in-one-JSON-feed-12-14) · [Armenia](https://telegra.ph/Armenia-News-API-49-local-outlets-in-one-JSON-feed-12-14) · [Georgia](https://telegra.ph/Georgia-News-API-68-local-outlets-in-one-JSON-feed-12-14) · [Moldova](https://telegra.ph/Moldova-News-API-50-local-outlets-in-one-JSON-feed-12-14) · [Tajikistan](https://telegra.ph/Tajikistan-News-API-58-local-outlets-in-one-JSON-feed-12-14) · [Azerbaijan](https://telegra.ph/Azerbaijan-News-API-50-local-outlets-in-one-JSON-feed-12-14) · [Ukraine](https://telegra.ph/Ukraine-News-API-55-local-outlets-in-one-JSON-feed-12-14) · [Russia](https://telegra.ph/Russia-News-API-227-local-outlets-in-one-JSON-feed-12-14) · [Poland](https://telegra.ph/Poland-News-API-49-local-outlets-in-one-JSON-feed-12-14) · [Germany](https://telegra.ph/Germany-News-API-47-local-outlets-in-one-JSON-feed-12-14) · [Spain](https://telegra.ph/Spain-News-API-42-local-outlets-in-one-JSON-feed-12-14) · [Polska (PL)](https://telegra.ph/API-wiadomości-z-Polski-49-serwisów-w-jednym-JSON-12-14) · [Deutschland (DE)](https://telegra.ph/Nachrichten-API-für-Deutschland-47-Medien-in-einem-JSON-Feed-12-14) · [España (ES)](https://telegra.ph/API-de-noticias-de-España-42-medios-en-un-solo-JSON-12-14) · [United States](https://telegra.ph/United-States-News-API-45-local-outlets-in-one-JSON-feed-12-14)

## Pricing

Trial 24h free · Start $5/mo (5k req/day) · Pro $15/mo (30k/day, search, webhooks, MCP) · Max $19/mo (200k/day, 90-day history).

---

## 🇷🇺 По-русски

**Газетка** — API новостей СНГ и Европы: 783 источника (СМИ, RSS, публичные Telegram-каналы), склейка перепечаток в сюжеты, темы, регионы РФ, краткие пересказы ИИ. JSON / NDJSON / RSS, вебхуки, MCP для Claude и Cursor, готовые шаблоны n8n для автопостинга в Telegram.

Ключ на сутки бесплатно: https://news.scan-dish.tech

Руководства:
- [Новости Казахстана, Узбекистана и СНГ через API за 5 минут](https://telegra.ph/Novosti-Kazahstana-Uzbekistana-i-vsego-SNG-cherez-API-bez-parserov-za-5-minut-12-14)
- [Telegram-бот с новостями своего региона за 30 строк Python](https://telegra.ph/Telegram-bot-s-novostyami-svoego-regiona-za-30-strok-Python-12-14)
- [Ежедневный дайджест новостей в n8n без кода](https://telegra.ph/Ezhednevnyj-dajdzhest-novostej-v-n8n-pochta-ili-Telegram-bez-koda-12-14)
- [Свежие новости СНГ для Claude и Cursor через MCP](https://telegra.ph/Svezhie-novosti-SNG-dlya-Claude-Cursor-i-drugih-II-agentov-cherez-MCP-12-14)
- [Мониторинг упоминаний бренда в СМИ СНГ](https://telegra.ph/Monitoring-upominanij-brenda-v-SMI-SNG-besplatnyj-analog-Medialogii-za-vecher-12-14)
- [Виджет свежих новостей региона на сайт](https://telegra.ph/Vidzhet-svezhih-novostej-regiona-na-sajt-20-strok-JavaScript-12-14)
- [Датасет новостей СНГ для NLP и ML в NDJSON](https://telegra.ph/Dataset-novostej-SNG-dlya-NLP-i-ML-vygruzka-v-NDJSON-12-14)
- [Новости Казахстана через API: 52 СМИ](https://telegra.ph/Novosti-Kazahstana-cherez-API-52-SMI-v-odnom-JSON-12-14)
- [Новости Узбекистана через API: 60 СМИ](https://telegra.ph/Novosti-Uzbekistana-cherez-API-60-SMI-v-odnom-JSON-12-14)
- [Новости Беларуси через API: 49 СМИ](https://telegra.ph/Novosti-Belarusi-cherez-API-49-SMI-v-odnom-JSON-12-14)
- [Новости Кыргызстана через API: 46 СМИ](https://telegra.ph/Novosti-Kyrgyzstana-cherez-API-46-SMI-v-odnom-JSON-12-14)
- [Новости регионов России через API: 64 региона](https://telegra.ph/Novosti-regionov-Rossii-cherez-API-64-regiona-168-regionalnyh-SMI-12-14)
- [Новости Армении через API: 49 СМИ](https://telegra.ph/Novosti-Armenii-cherez-API-49-SMI-v-odnom-JSON-12-14)
- [Новости Грузии через API: 68 СМИ](https://telegra.ph/Novosti-Gruzii-cherez-API-68-SMI-v-odnom-JSON-12-14)
- [Новости Молдовы через API: 50 СМИ](https://telegra.ph/Novosti-Moldovy-cherez-API-50-SMI-v-odnom-JSON-12-14)
- [Новости Таджикистана через API: 58 СМИ](https://telegra.ph/Novosti-Tadzhikistana-cherez-API-58-SMI-v-odnom-JSON-12-14)
- [Новости Азербайджана через API: 50 СМИ](https://telegra.ph/Novosti-Azerbajdzhana-cherez-API-50-SMI-v-odnom-JSON-12-14)

## Privacy & support

- Privacy policy: https://news.scan-dish.tech/en/privacy
- Support: gazetka.support@gmail.com · [GitHub issues](https://github.com/Gnevilkoko/gazetka-news-api/issues)
