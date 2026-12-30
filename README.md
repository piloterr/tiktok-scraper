<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=tiktok-scraper"><img src="images/banner.png" alt="TikTok Scraper API by Piloterr – scrape TikTok data as JSON" width="100%"></a>
</p>

# TikTok Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=tiktok-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr TikTok Scraper API** lets you extract public data from TikTok as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **TikTok Post API** — TikTok video API: get one TikTok video from its full URL, with description, author, cover image, duration, music and the counts shown on the page.
- **TikTok User Info API** — TikTok profile API: get one TikTok profile by handle, @handle or profile URL, with name, bio, website, followers, following, likes and video count.

Use it for brand monitoring, social listening, influencer research, ad intelligence or content analytics on public data.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [TikTok Post API](#tiktok-post-api) | `/v2/tiktok/post/info` | 100 | TikTok video API |
| [TikTok User Info API](#tiktok-user-info-api) | `/v2/tiktok/user/info` | 100 | TikTok profile API |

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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=tiktok-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## TikTok Post API

TikTok video API: get one TikTok video from its full URL, with description, author, cover image, duration, music and the counts shown on the page.

`GET | POST https://api.piloterr.com/v2/tiktok/post/info` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full video URL on tiktok.com, in the form /@handle/video/{id}. A profile URL belongs on /v2/tiktok/user/info. |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed video. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/tiktok/post/info",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.tiktok.com/@nasa/video/7679483952507276558",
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
  cover?: string;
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
  "query": "https://www.tiktok.com/@nasa/video/7679483952507276558",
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

{"query": "https://www.tiktok.com/@nasa/video/7679483952507276558"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "7679483952507276558",
  "url": "https://www.tiktok.com/@nasa/video/7679483952507276558",
  "cover": "https://p16-common-sign.tiktokcdn-eu.com/tos-useast5-p-0068-tx/ocDwThfIAHQwqFAEIZ4CAQSeEkIDAE9gRMCABm~tplv-tiktokx-origin.image",
  "music": "original sound - NASA",
  "author": "example",
  "duration": 25,
  "author_url": "https://www.tiktok.com/@nasa",
  "like_count": 194100,
  "save_count": 16901,
  "view_count": 1100000,
  "description": "A pretty historic day here at NASA 🏅💫",
  "share_count": 6579,
  "music_author": "NASA",
  "published_at": "2026-08-29T16:00:17Z",
  "comment_count": 2633
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Video identifier. |
| `url` | string | URL of the video. |
| `cover` | string | Temporary URL of the cover image. |
| `music` | string | Title of the sound used in the video. |
| `author` | string | Display name of the author. |
| `duration` | integer | Length of the video, in seconds. |
| `author_url` | string | Profile URL of the author. |
| `like_count` | integer | Number of likes. |
| `save_count` | integer | Number of times the video was saved. |
| `view_count` | integer | Number of views. |
| `description` | string | Caption of the video. |
| `share_count` | integer | Number of shares. |
| `music_author` | string | Author of the sound. |
| `published_at` | string | Publication date and time, UTC. |
| `comment_count` | integer | Number of comments. |

## TikTok User Info API

TikTok profile API: get one TikTok profile by handle, @handle or profile URL, with name, bio, website, followers, following, likes and video count.

`GET | POST https://api.piloterr.com/v2/tiktok/user/info` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | TikTok handle, @handle or profile URL. A video URL belongs on /v2/tiktok/post/info. A hyphen is rejected. |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed profile. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/tiktok/user/info",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "nasa",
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
  avatar?: string;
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
  "query": "nasa",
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

{"query": "nasa"}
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
  "avatar": "example",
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
| `id` | string | Account identifier. |
| `url` | string | Profile URL. |
| `name` | string | Display name. |
| `likes` | integer | Total number of likes received. |
| `avatar` | string | Temporary URL of the profile picture. |
| `private` | boolean | True for a private account. |
| `website` | string | Link shown in the bio. |
| `username` | string | Handle of the account. |
| `verified` | boolean | True for a verified account. |
| `followers` | integer | Number of followers. |
| `following` | integer | Number of accounts followed. |
| `description` | string | Profile bio. |
| `video_count` | integer | Number of videos on the profile. |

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

- **Brand monitoring** — Follow public mentions and engagement around your brand.
- **Social listening** — Analyse public conversations and trends.
- **Influencer research** — Qualify public creator profiles and audience metrics.
- **Ad intelligence** — Study competitors' public ads and creatives.
- **Content analytics** — Benchmark formats and engagement over time.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — TikTok plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=tiktok-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape TikTok?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/tiktok/post/info` **100**, `/v2/tiktok/user/info` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=tiktok-scraper) for plans.

### What data does the TikTok API return?

Each endpoint returns structured JSON: **TikTok Post** — `id`, `url`, `cover`, `music`, `author`, `duration`; **TikTok User Info** — `id`, `url`, `name`, `likes`, `avatar`, `private`.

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

- [Goodreads Scraper API](https://github.com/piloterr/goodreads-scraper)
- [Instagram Scraper API](https://github.com/piloterr/instagram-scraper)
- [Kick Scraper API](https://github.com/piloterr/kick-scraper)
- [Patreon Scraper API](https://github.com/piloterr/patreon-scraper)
- [Pinterest Scraper API](https://github.com/piloterr/pinterest-scraper)
- [Rate My Professors Scraper API](https://github.com/piloterr/ratemyprofessors-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=tiktok-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=tiktok-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=tiktok-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=tiktok-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>TikTok is a trademark of its respective owner. This repository is not affiliated with or endorsed by TikTok. Examples are released under the MIT license.</sub>
