<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=uneed-scraper"><img src="images/banner.png" alt="Uneed Scraper API by Piloterr – scrape Uneed data as JSON" width="100%"></a>
</p>

# Uneed Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=uneed-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Uneed Scraper API** lets you extract public data from Uneed as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Uneed Alternatives API** — List the alternatives on an Uneed alternatives page, with summary, target user, free and paid plans and website.
- **Uneed Product API** — Read one Uneed product page: description, website, pricing label, votes, images, social links and similar tools.
- **Uneed Search API** — List the products launching today on Uneed or search them by keyword, with websites, summaries, tags and vote scores.

Use it for startup discovery, competitor watch, lead generation, investment sourcing or market research on new products and tools.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Uneed Alternatives API](#uneed-alternatives-api) | `/v2/uneed/alternatives` | 100 | List the alternatives on an Uneed alternatives page, with summary, target user, free and paid plans and website. |
| [Uneed Product API](#uneed-product-api) | `/v2/uneed/product` | 100 | Read one Uneed product page |
| [Uneed Search API](#uneed-search-api) | `/v2/uneed/search` | 100 | List the products launching today on Uneed or search them by keyword, with websites, summaries, tags and vote scores. |

## Table of contents

- [How it works](#how-it-works)
- [Uneed Alternatives API](#uneed-alternatives-api)
- [Uneed Product API](#uneed-product-api)
- [Uneed Search API](#uneed-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=uneed-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Uneed Alternatives API

List the alternatives on an Uneed alternatives page, with summary, target user, free and paid plans and website.

`GET | POST https://api.piloterr.com/v2/uneed/alternatives` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Alternatives page URL or slug. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/uneed/alternatives",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.uneed.best/alternatives/product-hunt",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type UneedAlternatives = {
  results?: {
    fit?: string;
    url?: string;
    logo?: string;
    name?: string;
    note?: string;
    slug?: string;
    summary?: string;
    position?: number;
    free_plan?: string;
    paid_plan?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.uneed.best/alternatives/product-hunt",
});

const response = await fetch(`https://api.piloterr.com/v2/uneed/alternatives?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as UneedAlternatives;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/uneed/alternatives
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.uneed.best/alternatives/product-hunt"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "fit": "Indie SaaS, apps and side projects",
      "url": "https://www.uneed.best/alternatives/product-hunt#alt-uneed",
      "logo": "https://www.uneed.best/logo.png",
      "name": "Uneed",
      "note": "Free launches are currently dated around November 25, 2027. Is Uneed worth it?",
      "slug": "uneed",
      "summary": "A daily launch platform for indie makers and small teams: every accepted product is shown on its launch day, with a leaderboard and a per…",
      "position": 1,
      "free_plan": "Yes, date assigned",
      "paid_plan": "$19.99"
    },
    {
      "fit": "A free weekly launch",
      "url": "https://www.uneed.best/alternatives/product-hunt#alt-peerlist-launchpad",
      "logo": "https://www.google.com/s2/favicons?domain=peerlist.io&sz=128",
      "name": "Peerlist Launchpad",
      "slug": "peerlist-launchpad",
      "summary": "The weekly launchpad of Peerlist, a professional network for developers, designers and founders. Free, with a whole week in the ranking, …",
      "website": "https://peerlist.io/launchpad",
      "position": 2,
      "free_plan": "Yes",
      "paid_plan": "No paid launch"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 14,
    "total_pages": 1,
    "total_results": 14
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Alternatives on the page: position, name, slug, url, summary, note, logo, website, fit, free_plan, paid_plan. |
| `results[].fit` | string |  |
| `results[].url` | string |  |
| `results[].logo` | string |  |
| `results[].name` | string |  |
| `results[].note` | string |  |
| `results[].slug` | string |  |
| `results[].summary` | string |  |
| `results[].position` | integer |  |
| `results[].free_plan` | string |  |
| `results[].paid_plan` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next. All results come in one page. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Uneed Product API

Read one Uneed product page: description, website, pricing label, votes, images, social links and similar tools.

`GET | POST https://api.piloterr.com/v2/uneed/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Uneed product URL or slug. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/uneed/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.uneed.best/tool/clipory",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type UneedProduct = {
  id?: number;
  url?: string;
  logo?: string;
  name?: string;
  slug?: string;
  sold?: boolean;
  tags?: {
    name?: string;
    slug?: string;
  }[];
  maker?: Record<string, unknown>;
  images?: string[];
  rating?: number;
  pricing?: string;
  summary?: string;
  website?: string;
  category?: string;
  featured?: boolean;
  for_sale?: boolean;
  video_url?: string;
  staff_pick?: boolean;
  vote_count?: number;
  vote_score?: number;
  description?: string;
  launch_date?: string;
  open_source?: boolean;
  rating_count?: number;
  review_count?: number;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.uneed.best/tool/clipory",
});

const response = await fetch(`https://api.piloterr.com/v2/uneed/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as UneedProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/uneed/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.uneed.best/tool/clipory"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": 25516,
  "url": "https://www.uneed.best/tool/clipory",
  "logo": "https://apcdouatoejrvwoqevfc.storage.supabase.co/storage/v1/object/public/logos/logos/1796656534325-cliporyicon512.webp",
  "name": "Clipory",
  "slug": "clipory",
  "sold": false,
  "tags": [
    {
      "name": "MacOS",
      "slug": "macos"
    },
    {
      "name": "Automation",
      "slug": "automation"
    }
  ],
  "maker": null,
  "images": [
    "https://backend.uneed.best/storage/v1/object/public/product_medias/clipory/87686/1796656576089-1.webp",
    "https://backend.uneed.best/storage/v1/object/public/product_medias/clipory/87686/1796656578536-2.webp"
  ],
  "rating": null,
  "pricing": "Freemium",
  "summary": "Clipboard, snippets and screenshots in one keyboard-first app – Clipory",
  "website": "https://clipory.app",
  "category": "Development",
  "featured": false,
  "for_sale": false,
  "video_url": "https://www.youtube.com/watch?v=kKZD6q64OJ0",
  "staff_pick": false,
  "vote_count": 36,
  "vote_score": 105,
  "description": "Clipory is a clipboard manager, text expander and screenshot tool in one native Mac app, built to run from the keyboard. Never lose a cop…",
  "launch_date": "2026-12-12",
  "open_source": false,
  "rating_count": 0,
  "review_count": 1
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | integer | Uneed product number. |
| `url` | string | Uneed product page. |
| `logo` | string | Logo URL. |
| `name` | string | Product name. |
| `slug` | string | Uneed slug. |
| `sold` | boolean | Whether the product is marked sold. |
| `tags[]` | object[] | Tags with name and slug. |
| `tags[].name` | string |  |
| `tags[].slug` | string |  |
| `maker` | object | Public maker profile (name, username, url, bio), or null. |
| `images` | string[] | Screenshot URLs. |
| `rating` | number | Average rating, or null when there is none. |
| `pricing` | string | Pricing label, such as Freemium or Paid. |
| `summary` | string | Short description. |
| `website` | string | Product website, without tracking parameters. |
| `category` | string | Category, when listed. |
| `featured` | boolean | Whether the listing is premium. |
| `for_sale` | boolean | Whether the product is offered for sale. |
| `video_url` | string | First video, or null. |
| `staff_pick` | boolean | Staff pick flag. |
| `vote_count` | integer | Number of votes. |
| `vote_score` | integer | Vote score. |
| `description` | string | Long description as plain text. |
| `launch_date` | string | Launch date. |
| `open_source` | boolean | Open source flag. |

## Uneed Search API

List the products launching today on Uneed or search them by keyword, with websites, summaries, tags and vote scores.

`GET | POST https://api.piloterr.com/v2/uneed/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | The Uneed homepage URL for the daily launch list, or a keyword of up to 160 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/uneed/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.uneed.best/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type UneedSearch = {
  results?: {
    id?: number;
    url?: string;
    logo?: string;
    name?: string;
    slug?: string;
    sold?: boolean;
    tags?: {
      name?: string;
      slug?: string;
    }[];
    summary?: string;
    website?: string;
    featured?: boolean;
    for_sale?: boolean;
    position?: number;
    offer_code?: string;
    vote_score?: number;
    launch_date?: string;
    offer_label?: string;
    review_count?: number;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.uneed.best/",
});

const response = await fetch(`https://api.piloterr.com/v2/uneed/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as UneedSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/uneed/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.uneed.best/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": 26540,
      "url": "https://www.uneed.best/tool/bold-pilot",
      "logo": "https://apcdouatoejrvwoqevfc.supabase.co/storage/v1/object/public/logos/logos/bold-pilot_20260722134011.png",
      "name": "Bold Pilot",
      "slug": "bold-pilot",
      "sold": false,
      "tags": [
        {},
        {}
      ],
      "summary": "Run all your sites SEO on autopilot",
      "website": "https://boldpilot.club",
      "featured": false,
      "for_sale": false,
      "position": 1,
      "offer_code": "UNEED30",
      "vote_score": 95,
      "launch_date": "2026-12-28",
      "offer_label": "7 days free trail",
      "review_count": 0
    },
    {
      "id": 26532,
      "url": "https://www.uneed.best/tool/autossl",
      "logo": "https://apcdouatoejrvwoqevfc.supabase.co/storage/v1/object/public/logos/logos/autossl_20260729145836.png",
      "name": "AutoSSL",
      "slug": "autossl",
      "sold": false,
      "tags": [
        {},
        {}
      ],
      "summary": "Automated SSL certificate management for secure applications",
      "website": "https://autossl.dev/",
      "featured": false,
      "for_sale": false,
      "position": 2,
      "vote_score": 73,
      "launch_date": "2026-12-28",
      "review_count": 0
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 73,
    "total_pages": 1,
    "total_results": 73
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products: id, name, slug, url, website, summary, logo, category, tags, position, vote_score, review_count, rating, launch_date, featured, for_sale, sold, offer_ |
| `results[].id` | integer |  |
| `results[].url` | string |  |
| `results[].logo` | string |  |
| `results[].name` | string |  |
| `results[].slug` | string |  |
| `results[].sold` | boolean |  |
| `results[].tags[]` | object[] |  |
| `results[].summary` | string |  |
| `results[].website` | string |  |
| `results[].featured` | boolean |  |
| `results[].for_sale` | boolean |  |
| `results[].position` | integer |  |
| `results[].offer_code` | string |  |
| `results[].vote_score` | integer |  |
| `results[].launch_date` | string |  |
| `results[].offer_label` | string |  |
| `results[].review_count` | integer |  |
| `pagination` | object | page, per_page, total_results, total_pages and next. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Alternatives | Product | Search |
|---|---|---|---|
| cURL (Bash) | [`alternatives`](examples/curl/alternatives.sh) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`alternatives`](examples/php/alternatives.php) | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`alternatives`](examples/csharp/Alternatives.cs) | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`alternatives`](examples/go/alternatives.go) | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`alternatives`](examples/java/AlternativesExample.java) | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`alternatives`](examples/ruby/alternatives.rb) | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`alternatives`](examples/nodejs/alternatives.mjs) | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Startup discovery** — Spot new products and tools as soon as they launch.
- **Competitor watch** — Get alerted when products in your space launch or get featured.
- **Lead generation** — Build lists of new products with their websites and links.
- **Investment sourcing** — Screen early-stage products for deal flow.
- **Market research** — Map categories, pricing and trends among new launches.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Uneed plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=uneed-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Uneed?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/uneed/alternatives` **100**, `/v2/uneed/product` **100**, `/v2/uneed/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=uneed-scraper) for plans.

### What data does the Uneed API return?

Each endpoint returns structured JSON: **Uneed Alternatives** — `results[]`, `results[].fit`, `results[].url`, `results[].logo`, `results[].name`, `results[].note`; **Uneed Product** — `id`, `url`, `logo`, `name`, `slug`, `sold`; **Uneed Search** — `results[]`, `results[].id`, `results[].url`, `results[].logo`, `results[].name`, `results[].slug`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [BetaList Scraper API](https://github.com/piloterr/betalist-scraper)
- [DevHunt Scraper API](https://github.com/piloterr/devhunt-scraper)
- [Fazier Scraper API](https://github.com/piloterr/fazier-scraper)
- [Indie Hackers Scraper API](https://github.com/piloterr/indiehackers-scraper)
- [Launching Next Scraper API](https://github.com/piloterr/launchingnext-scraper)
- [Microlaunch Scraper API](https://github.com/piloterr/microlaunch-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=uneed-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=uneed-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=uneed-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=uneed-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Uneed is a trademark of its respective owner. This repository is not affiliated with or endorsed by Uneed. Examples are released under the MIT license.</sub>
