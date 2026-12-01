<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="TikTok Scraper API by Piloterr – scrape TikTok data as JSON" width="100%"></a>
</p>

# TikTok Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr TikTok Scraper API** lets you extract public data from TikTok as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **TikTok Post API** — One TikTok video.
- **TikTok User Info API** — One TikTok profile.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [TikTok Post API](#tiktok-post-api) | `/v2/tiktok/post/info` | 1 | One TikTok video. query is the full video URL, /@handle/video/{id}. A profile URL belongs on /v2/tiktok/user/info. The response includes the description, author, cover, duration, music, and the counts the page publishes. |
| [TikTok User Info API](#tiktok-user-info-api) | `/v2/tiktok/user/info` | 1 | One TikTok profile. query is a handle, @handle, or the profile URL. A video URL belongs on /v2/tiktok/post/info. A hyphen is not a handle. The response includes the name, bio, website, followers, following, likes, and video count. |

## Table of contents

- [How it works](#how-it-works)
- [TikTok Post API](#tiktok-post-api)
- [TikTok User Info API](#tiktok-user-info-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## TikTok Post API

One TikTok video. query is the full video URL, /@handle/video/{id}. A profile URL belongs on /v2/tiktok/user/info. The response includes the description, author, cover, duration, music, and the counts the page publishes.

`GET | POST https://api.piloterr.com/v2/tiktok/post/info` · **1 credit per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full video URL on tiktok.com, /@handle/video/{id}. A profile URL belongs on /v2/tiktok/user/info. Default is empty, which is rejected. Example: https://www.tiktok.com/@oddanimalspecimens/video/7198206283571285294 |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed video. Default false. Example: false |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/tiktok/post/info",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.tiktok.com/@oddanimalspecimens/video/7198206283571285294",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TiktokPost = {
  id?: string;
  url?: string;
  music?: string;
  author?: string;
  duration?: number;
  author_url?: string;
  like_count?: number;
  save_count?: number;
  view_count?: number;
  description?: string;
  share_count?: number;
  music_author?: string;
  published_at?: string;
  comment_count?: number;
};

const params = new URLSearchParams({
  "query": "https://www.tiktok.com/@oddanimalspecimens/video/7198206283571285294",
});

const response = await fetch(`https://api.piloterr.com/v2/tiktok/post/info?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TiktokPost;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/tiktok/post/info
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.tiktok.com/@oddanimalspecimens/video/7198206283571285294"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "7198206283571285294",
  "url": "https://www.tiktok.com/@oddanimalspecimens/video/7198206283571285294",
  "music": "original sound",
  "author": "example",
  "duration": 16,
  "author_url": "https://www.tiktok.com/@oddanimalspecimens",
  "like_count": 1500000,
  "save_count": 98003,
  "view_count": 15100000,
  "description": "Mouse to Whale Vertebrae - What bone should I do next? How big is a mouse vertebra? How big is a whale vertebrae? A lot bigger, but all v…",
  "share_count": 13000,
  "music_author": "Odd Animal Specimens",
  "published_at": "2023-02-09T17:17:08Z",
  "comment_count": 4279
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `music` | string |  |
| `author` | string |  |
| `duration` | integer |  |
| `author_url` | string |  |
| `like_count` | integer |  |
| `save_count` | integer |  |
| `view_count` | integer |  |
| `description` | string |  |
| `share_count` | integer |  |
| `music_author` | string |  |
| `published_at` | string |  |
| `comment_count` | integer |  |

## TikTok User Info API

One TikTok profile. query is a handle, @handle, or the profile URL. A video URL belongs on /v2/tiktok/post/info. A hyphen is not a handle. The response includes the name, bio, website, followers, following, likes, and video count.

`GET | POST https://api.piloterr.com/v2/tiktok/user/info` · **1 credit per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | TikTok handle, @handle, or profile URL. A video URL belongs on /v2/tiktok/post/info. A hyphen is rejected. |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed profile. Default false. Example: false |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/tiktok/user/info",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "oddanimalspecimens",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TiktokUserInfo = {
  id?: string;
  url?: string;
  name?: string;
  likes?: number;
  private?: boolean;
  website?: string;
  username?: string;
  verified?: boolean;
  followers?: number;
  following?: number;
  description?: string;
  video_count?: number;
};

const params = new URLSearchParams({
  "query": "oddanimalspecimens",
});

const response = await fetch(`https://api.piloterr.com/v2/tiktok/user/info?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TiktokUserInfo;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/tiktok/user/info
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "oddanimalspecimens"}
```
</details>

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "id": "example",
  "url": "example",
  "name": "example",
  "likes": 0,
  "private": false,
  "website": "example",
  "username": "example",
  "verified": false,
  "followers": 0,
  "following": 0,
  "description": "example",
  "video_count": 0
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `likes` | integer |  |
| `private` | boolean |  |
| `website` | string |  |
| `username` | string |  |
| `verified` | boolean |  |
| `followers` | integer |  |
| `following` | integer |  |
| `description` | string |  |
| `video_count` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Post | User Info |
|---|---|---|
| cURL (Bash) | [`post-info`](examples/curl/post_info.sh) | [`user-info`](examples/curl/user_info.sh) |
| PHP | [`post-info`](examples/php/post_info.php) | [`user-info`](examples/php/user_info.php) |
| C# | [`post-info`](examples/csharp/PostInfo.cs) | [`user-info`](examples/csharp/UserInfo.cs) |
| Go | [`post-info`](examples/go/post_info.go) | [`user-info`](examples/go/user_info.go) |
| Java | [`post-info`](examples/java/PostInfoExample.java) | [`user-info`](examples/java/UserInfoExample.java) |
| Ruby | [`post-info`](examples/ruby/post_info.rb) | [`user-info`](examples/ruby/user_info.rb) |
| Node.js | [`post-info`](examples/nodejs/post_info.mjs) | [`user-info`](examples/nodejs/user_info.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — TikTok plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.

## FAQ

### Is it legal to scrape TikTok?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/tiktok/post/info` **1**, `/v2/tiktok/user/info` **1**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the TikTok API return?

Each endpoint returns structured JSON: **TikTok Post** — `id`, `url`, `music`, `author`, `duration`, `author_url`; **TikTok User Info** — `id`, `url`, `name`, `likes`, `private`, `website`.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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

- [Jobs Scraper API](https://github.com/piloterr/jobs-scraper)
- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>TikTok is a trademark of its respective owner. This repository is not affiliated with or endorsed by TikTok. Examples are released under the MIT license.</sub>
