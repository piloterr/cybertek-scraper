<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cybertek-scraper"><img src="images/banner.png" alt="Cybertek Scraper API by Piloterr – scrape Cybertek data as JSON" width="100%"></a>
</p>

# Cybertek Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cybertek-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Cybertek Scraper API** lets you extract public data from Cybertek as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Cybertek Product API** — Read one Cybertek product page: name, price in euros, stock status, brand, category, picture and the shop description.
- **Cybertek Search API** — Returns Cybertek products for a keyword with price in euros, stock status, image and link, to track computer hardware offers.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Cybertek Product API](#cybertek-product-api) | `/v2/cybertek/product` | 200 | Read one Cybertek product page |
| [Cybertek Search API](#cybertek-search-api) | `/v2/cybertek/search` | 200 | Returns Cybertek products for a keyword with price in euros, stock status, image and link, to track computer hardware offers. |

## Table of contents

- [How it works](#how-it-works)
- [Cybertek Product API](#cybertek-product-api)
- [Cybertek Search API](#cybertek-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cybertek-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Cybertek Product API

Read one Cybertek product page: name, price in euros, stock status, brand, category, picture and the shop description.

`GET | POST https://api.piloterr.com/v2/cybertek/product` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one product page on cybertek.fr, ending in the product number. A keyword or a search URL is rejected. |
| `return_page_source` | boolean | — | Set to true to get the page HTML in a result field instead of the product fields. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/cybertek/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.cybertek.fr/pny-rtx-5080-16gb-argb-overclocked-triple-fan-150243",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CybertekProduct = {
  id?: string;
  url?: string;
  brand?: string;
  image?: string;
  price?: number;
  title?: string;
  category?: string;
  currency?: string;
  in_stock?: boolean;
  description?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.cybertek.fr/pny-rtx-5080-16gb-argb-overclocked-triple-fan-150243",
});

const response = await fetch(`https://api.piloterr.com/v2/cybertek/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CybertekProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/cybertek/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.cybertek.fr/pny-rtx-5080-16gb-argb-overclocked-triple-fan-150243"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "150243",
  "url": "https://www.cybertek.fr/pny-rtx-5080-16gb-argb-overclocked-triple-fan-150243",
  "brand": "PNY",
  "image": "https://www.cybertek.fr/media/produits/m/eeee7c3b-7b94-4080-ab14-ac1c00c55eac.webp?v=1785436310",
  "price": 2499.99,
  "title": "PNY RTX 5080 16GB ARGB Overclocked Triple Fan",
  "category": "Carte graphique",
  "currency": "EUR",
  "in_stock": false,
  "description": "Découvrez la puissance et la qualité de la PNY RTX 5080 16GB ARGB Overclocked Triple Fan, une carte graphique haut de gamme conçue spécia…",
  "price_display": "2.499,99 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Product number at the end of the product URL. |
| `url` | string | Product page URL without its query string. |
| `brand` | string | Brand named on the page, or null. |
| `image` | string | Main product picture URL, or null. |
| `price` | number | Listed price, rounded to two decimals. |
| `title` | string | Product name. |
| `category` | string | Category taken from the page breadcrumb, or null. |
| `currency` | string | Currency code of the price. |
| `in_stock` | boolean | true when the page reports the product in stock, false when out of stock, null when it says neither. |
| `description` | string | Product text published by the shop, which can stop in the middle of a sentence. |
| `price_display` | string | Price written the French way, with the euro sign. |

## Cybertek Search API

Returns Cybertek products for a keyword with price in euros, stock status, image and link, to track computer hardware offers.

`GET | POST https://api.piloterr.com/v2/cybertek/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Search keyword, or a Cybertek search page URL with a q parameter. |
| `page` | number | — | Results page, a whole number starting at 1. |
| `return_page_source` | boolean | — | When true, returns the HTML of the search page in a result field instead of the parsed products. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/cybertek/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "rtx 5070",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CybertekSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    currency?: string;
    in_stock?: boolean;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "rtx 5070",
});

const response = await fetch(`https://api.piloterr.com/v2/cybertek/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CybertekSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/cybertek/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "rtx 5070"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "150243",
      "url": "https://www.cybertek.fr/pny-rtx-5080-16gb-argb-overclocked-triple-fan-150243",
      "image": "https://www.cybertek.fr/media/produits/m/eeee7c3b-7b94-4080-ab14-ac1c00c55eac.webp?v=1785436310",
      "price": 2499.99,
      "title": "PNY RTX 5080 16GB ARGB Overclocked Triple Fan",
      "currency": "EUR",
      "in_stock": false,
      "price_display": "2.499,99 €"
    },
    {
      "id": "150251",
      "url": "https://www.cybertek.fr/pny-rtx-5070-12gb-overclocked-triple-fan-150251",
      "image": "https://www.cybertek.fr/media/produits/m/39427029-69e5-4356-bedd-8aa7c319721c.webp?v=1791191294",
      "price": 1299.99,
      "title": "PNY RTX 5070 12GB Overclocked Triple Fan",
      "currency": "EUR",
      "in_stock": true,
      "price_display": "1.299,99 €"
    }
  ],
  "pagination": {
    "next": "https://www.cybertek.fr/recherche?q=rtx&page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 13,
    "total_results": 260
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products of the page: id, title, url, price, price_display, currency, image and in_stock (true, false or null when unknown). |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].currency` | string |  |
| `results[].in_stock` | boolean |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (products in this response), total_results, total_pages and next, the search address of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Cybertek plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=cybertek-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Cybertek?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/cybertek/product` **200**, `/v2/cybertek/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=cybertek-scraper) for plans.

### What data does the Cybertek API return?

Each endpoint returns structured JSON: **Cybertek Product** — `id`, `url`, `brand`, `image`, `price`, `title`; **Cybertek Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### How do I paginate Cybertek results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=cybertek-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cybertek-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cybertek-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cybertek-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Cybertek is a trademark of its respective owner. This repository is not affiliated with or endorsed by Cybertek. Examples are released under the MIT license.</sub>
