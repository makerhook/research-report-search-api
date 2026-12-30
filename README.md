<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=research-report-search-api"><img src="images/banner.png" alt="Research Report Search API by Makerhook" width="100%"></a>
</p>

# Research Report Search API

[![Get API key](https://img.shields.io/badge/Makerhook-Get%20an%20API%20key-111827)](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Makerhook Research Report Search API** finds passages, tables and charts in the reports you bought as “PDF + sources”, with the page and section of each, then reads a section or a range of pages within a token budget.

- **Search in My Reports** — Find passages, tables and charts in the reports bought, with the page and section of each.
- **Get a Report's Outline** — Table of contents of one report bought, with the pages and the estimated tokens of each section.
- **Read a Section** — Text of one section of a report bought, within a token budget.
- **Read a Range of Pages** — Text of a range of PDF pages of a report bought, within a token budget.

Use it to answer a precise question from your reports, with a citation, in an internal tool or an AI assistant.

| Endpoint | Request | Cost |
|---|---|---|
| [Search in My Reports](#search-in-my-reports) | `GET /v1/account/search` | Included with your reports |
| [Get a Report's Outline](#get-a-reports-outline) | `GET /v1/account/reports/{report}/outline` | Included with your reports |
| [Read a Section](#read-a-section) | `GET /v1/account/reports/{report}/sections/{section}` | Included with your reports |
| [Read a Range of Pages](#read-a-range-of-pages) | `GET /v1/account/reports/{report}/pages` | Included with your reports |

## Table of contents

- [How it works](#how-it-works)
- [Search in My Reports](#search-in-my-reports)
- [Get a Report's Outline](#get-a-reports-outline)
- [Read a Section](#read-a-section)
- [Read a Range of Pages](#read-a-range-of-pages)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why Makerhook?](#why-makerhook)
- [FAQ](#faq)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create a Makerhook account](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api)** and copy your API key from [your account](https://makerhook.com/en/account/mcp?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api).
2. **Call `https://api.makerhook.com`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or give the same data to your AI assistant with the [MCP server](https://makerhook.com/en/api-mcp?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api).

```bash
export MAKERHOOK_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Search in My Reports

Find passages, tables and charts in the reports bought, with the page and section of each. The cheapest way to answer a precise question: only the passages found are returned.

`GET https://api.makerhook.com/v1/account/search` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `query` | query | string | ✅ | Words to find in the reports, in English or French. |
| `sections` | query | array | — | Restrict the search to these sections. |
| `content_type` | query | string (`text`, `table`, `chart`) | — | Only prose blocks, only tables or only charts. |
| `year_from` | query | integer | — | Keep only content from this year on. |
| `year_to` | query | integer | — | Keep only content up to this year. |
| `limit` | query | integer | — | Maximum number of items returned. |
| `context` | query | integer | — | Neighbouring blocks of the same section added around each passage, from 0 to 3. |
| `max_tokens` | query | integer | — | Token budget of the returned text (ceil(characters / 3.5)). A single block larger than the budget is returned whole. |
| `cursor` | query | string | — | Cursor from the previous answer's next_cursor, to continue reading. |
| `reports` | query | array | — | Slugs of the reports to search; by default all readable reports, the 20 most recent at most. |
| `language` | query | string (`en`, `fr`) | — | Language of the report to read; by default the language bought, English first when both are. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/search",
    headers=HEADERS,
    params={
        "query": "online sales forecast",
        "limit": "5",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type SearchInMyReports = {
  data?: {
    report?: string;
    section?: string;
    section_title?: string;
    kind?: string;
    page?: number;
    text?: string;
    table?: string;
    score?: number;
    citation?: {
      report?: string;
      title?: string;
      language?: string;
      section?: string;
      section_title?: string;
      page?: number;
      table?: string;
      source?: string;
      url?: string;
    };
  }[];
  next_cursor?: string;
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "query": "online sales forecast",
  "limit": "5",
});

const response = await fetch(`https://api.makerhook.com/v1/account/search?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SearchInMyReports;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "data": [
    {
      "report": "example",
      "section": "example",
      "section_title": "example",
      "kind": "example",
      "page": 0,
      "text": "example",
      "table": "example",
      "score": 0,
      "citation": {}
    }
  ],
  "next_cursor": "example"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `data[]` | object[] |  |
| `data[].report` | string |  |
| `data[].section` | string |  |
| `data[].section_title` | string |  |
| `data[].kind` | string |  |
| `data[].page` | integer |  |
| `data[].text` | string |  |
| `data[].table` | string |  |
| `data[].score` | number |  |
| `data[].citation` | object |  |
| `next_cursor` | string |  |

## Get a Report's Outline

Table of contents of one report bought, with the pages and the estimated tokens of each section. Read it first, then only the sections that answer the question.

`GET https://api.makerhook.com/v1/account/reports/{report}/outline` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `report` | path | string | ✅ | Slug of a report from `GET /v1/account/reports`. |
| `language` | query | string (`en`, `fr`) | — | Language of the report to read; by default the language bought, English first when both are. |
| `depth` | query | integer | — | Deepest section level returned, from 1 to 3. |
| `include` | query | array | — | Also list the tables, charts or sources of each section. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/outline",
    headers=HEADERS,
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type GetAReportSOutline = {
  report?: string;
  title?: string;
  language?: string;
  pdf_pages?: number;
  estimated_tokens?: number;
  sections?: {
    id?: string;
    number?: string;
    title?: string;
    level?: number;
    parent?: string;
    page_start?: number;
    page_end?: number;
    estimated_tokens?: number;
    tables?: {
      id?: string;
      number?: number;
      title?: string;
      unit?: string;
      page?: number;
    }[];
    charts?: {
      id?: string;
      number?: number;
      title?: string;
      unit?: string;
      page?: number;
    }[];
    sources?: {
      id?: string;
      label?: string;
      publisher?: string;
    }[];
  }[];
  citation?: {
    report?: string;
    title?: string;
    language?: string;
    section?: string;
    section_title?: string;
    page?: number;
    table?: string;
    source?: string;
    url?: string;
  };
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/outline", { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GetAReportSOutline;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "report": "example",
  "title": "example",
  "language": "example",
  "pdf_pages": 0,
  "estimated_tokens": 0,
  "sections": [
    {
      "id": "example",
      "number": "example",
      "title": "example",
      "level": 0,
      "parent": "example",
      "page_start": 0,
      "page_end": 0,
      "estimated_tokens": 0,
      "tables": [],
      "charts": [],
      "sources": []
    }
  ],
  "citation": {
    "report": "example",
    "title": "example",
    "language": "example",
    "section": "example",
    "section_title": "example",
    "page": 0,
    "table": "example",
    "source": "example",
    "url": "example"
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `report` | string |  |
| `title` | string |  |
| `language` | string |  |
| `pdf_pages` | integer |  |
| `estimated_tokens` | integer |  |
| `sections[]` | object[] |  |
| `sections[].id` | string |  |
| `sections[].number` | string |  |
| `sections[].title` | string |  |
| `sections[].level` | integer |  |
| `sections[].parent` | string |  |
| `sections[].page_start` | integer |  |
| `sections[].page_end` | integer |  |
| `sections[].estimated_tokens` | integer |  |
| `sections[].tables[]` | object[] |  |
| `sections[].charts[]` | object[] |  |
| `sections[].sources[]` | object[] |  |
| `citation` | object |  |
| `citation.report` | string |  |
| `citation.title` | string |  |
| `citation.language` | string |  |
| `citation.section` | string |  |
| `citation.section_title` | string |  |
| `citation.page` | integer |  |
| `citation.table` | string |  |

## Read a Section

Text of one section of a report bought, within a token budget. Follow next_cursor to read the rest.

`GET https://api.makerhook.com/v1/account/reports/{report}/sections/{section}` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `report` | path | string | ✅ | Slug of a report from `GET /v1/account/reports`. |
| `language` | query | string (`en`, `fr`) | — | Language of the report to read; by default the language bought, English first when both are. |
| `section` | path | string | ✅ | Section id, number or exact title. |
| `paragraphs` | query | string | — | Paragraphs to read, counted from 1 over the text and list blocks, e.g. "2-5" or "3". |
| `include_tables` | query | boolean | — | Include table and chart blocks. |
| `include_sources` | query | boolean | — | List the sources of the tables read. |
| `include_subsections` | query | boolean | — | Include the blocks of the sub-sections. |
| `format` | query | string (`markdown`, `text`) | — | Format of the returned text. |
| `max_tokens` | query | integer | — | Token budget of the returned text (ceil(characters / 3.5)). A single block larger than the budget is returned whole. |
| `cursor` | query | string | — | Cursor from the previous answer's next_cursor, to continue reading. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/sections/3.6",
    headers=HEADERS,
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ReadASection = {
  report?: string;
  title?: string;
  language?: string;
  section?: string;
  text?: string;
  sources?: {
    id?: string;
    label?: string;
    publisher?: string;
  }[];
  estimated_tokens?: number;
  next_cursor?: string;
  remaining_tokens?: number;
  citation?: {
    report?: string;
    title?: string;
    language?: string;
    section?: string;
    section_title?: string;
    page?: number;
    table?: string;
    source?: string;
    url?: string;
  };
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/sections/3.6", { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ReadASection;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "report": "example",
  "title": "example",
  "language": "example",
  "section": "example",
  "text": "example",
  "sources": [
    {
      "id": "example",
      "label": "example",
      "publisher": "example"
    }
  ],
  "estimated_tokens": 0,
  "next_cursor": "example",
  "remaining_tokens": 0,
  "citation": {
    "report": "example",
    "title": "example",
    "language": "example",
    "section": "example",
    "section_title": "example",
    "page": 0,
    "table": "example",
    "source": "example",
    "url": "example"
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `report` | string |  |
| `title` | string |  |
| `language` | string |  |
| `section` | string |  |
| `text` | string |  |
| `sources[]` | object[] |  |
| `sources[].id` | string |  |
| `sources[].label` | string |  |
| `sources[].publisher` | string |  |
| `estimated_tokens` | integer |  |
| `next_cursor` | string |  |
| `remaining_tokens` | integer |  |
| `citation` | object |  |
| `citation.report` | string |  |
| `citation.title` | string |  |
| `citation.language` | string |  |
| `citation.section` | string |  |
| `citation.section_title` | string |  |
| `citation.page` | integer |  |
| `citation.table` | string |  |
| `citation.source` | string |  |
| `citation.url` | string |  |

## Read a Range of Pages

Text of a range of PDF pages of a report bought, within a token budget. Follow next_cursor to read the rest.

`GET https://api.makerhook.com/v1/account/reports/{report}/pages` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `report` | path | string | ✅ | Slug of a report from `GET /v1/account/reports`. |
| `language` | query | string (`en`, `fr`) | — | Language of the report to read; by default the language bought, English first when both are. |
| `from_page` | query | integer | ✅ | First PDF page to read, from 1. |
| `to_page` | query | integer | ✅ | Last PDF page to read, 50 pages at most per call. |
| `format` | query | string (`markdown`, `text`) | — | Format of the returned text. |
| `max_tokens` | query | integer | — | Token budget of the returned text (ceil(characters / 3.5)). A single block larger than the budget is returned whole. |
| `cursor` | query | string | — | Cursor from the previous answer's next_cursor, to continue reading. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/pages",
    headers=HEADERS,
    params={
        "from_page": "10",
        "to_page": "12",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ReadARangeOfPages = {
  report?: string;
  title?: string;
  language?: string;
  section?: string;
  text?: string;
  sources?: {
    id?: string;
    label?: string;
    publisher?: string;
  }[];
  estimated_tokens?: number;
  next_cursor?: string;
  remaining_tokens?: number;
  citation?: {
    report?: string;
    title?: string;
    language?: string;
    section?: string;
    section_title?: string;
    page?: number;
    table?: string;
    source?: string;
    url?: string;
  };
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "from_page": "10",
  "to_page": "12",
});

const response = await fetch(`https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/pages?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ReadARangeOfPages;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "report": "example",
  "title": "example",
  "language": "example",
  "section": "example",
  "text": "example",
  "sources": [
    {
      "id": "example",
      "label": "example",
      "publisher": "example"
    }
  ],
  "estimated_tokens": 0,
  "next_cursor": "example",
  "remaining_tokens": 0,
  "citation": {
    "report": "example",
    "title": "example",
    "language": "example",
    "section": "example",
    "section_title": "example",
    "page": 0,
    "table": "example",
    "source": "example",
    "url": "example"
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `report` | string |  |
| `title` | string |  |
| `language` | string |  |
| `section` | string |  |
| `text` | string |  |
| `sources[]` | object[] |  |
| `sources[].id` | string |  |
| `sources[].label` | string |  |
| `sources[].publisher` | string |  |
| `estimated_tokens` | integer |  |
| `next_cursor` | string |  |
| `remaining_tokens` | integer |  |
| `citation` | object |  |
| `citation.report` | string |  |
| `citation.title` | string |  |
| `citation.language` | string |  |
| `citation.section` | string |  |
| `citation.section_title` | string |  |
| `citation.page` | integer |  |
| `citation.table` | string |  |
| `citation.source` | string |  |
| `citation.url` | string |  |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `MAKERHOOK_API_KEY`.

| Language | `search-my-reports` | `get-outline` | `read-section` | `read-pages` |
|---|---|---|---|---|
| cURL (Bash) | [search_my_reports.sh](examples/curl/search_my_reports.sh) | [get_outline.sh](examples/curl/get_outline.sh) | [read_section.sh](examples/curl/read_section.sh) | [read_pages.sh](examples/curl/read_pages.sh) |
| PHP | [search_my_reports.php](examples/php/search_my_reports.php) | [get_outline.php](examples/php/get_outline.php) | [read_section.php](examples/php/read_section.php) | [read_pages.php](examples/php/read_pages.php) |
| C# | [SearchMyReports.cs](examples/csharp/SearchMyReports.cs) | [GetOutline.cs](examples/csharp/GetOutline.cs) | [ReadSection.cs](examples/csharp/ReadSection.cs) | [ReadPages.cs](examples/csharp/ReadPages.cs) |
| Go | [search_my_reports.go](examples/go/search_my_reports.go) | [get_outline.go](examples/go/get_outline.go) | [read_section.go](examples/go/read_section.go) | [read_pages.go](examples/go/read_pages.go) |
| Java | [SearchMyReportsExample.java](examples/java/SearchMyReportsExample.java) | [GetOutlineExample.java](examples/java/GetOutlineExample.java) | [ReadSectionExample.java](examples/java/ReadSectionExample.java) | [ReadPagesExample.java](examples/java/ReadPagesExample.java) |
| Ruby | [search_my_reports.rb](examples/ruby/search_my_reports.rb) | [get_outline.rb](examples/ruby/get_outline.rb) | [read_section.rb](examples/ruby/read_section.rb) | [read_pages.rb](examples/ruby/read_pages.rb) |
| Node.js | [search_my_reports.mjs](examples/nodejs/search_my_reports.mjs) | [get_outline.mjs](examples/nodejs/get_outline.mjs) | [read_section.mjs](examples/nodejs/read_section.mjs) | [read_pages.mjs](examples/nodejs/read_pages.mjs) |

## Use cases

- **Question answering** — Send only the matching passages to your model, with their page.
- **Internal search** — Search every report your team bought from a single box.
- **Cited notes** — Write a brief where each statement points to a section and a page.

## Why Makerhook?

- **Start without a key** — reports, sectors, report types and companies are public: copy an example and run it.
- **Sourced figures** — reports are based on public sources, cited under every table and chart; Makerhook's own calculations are marked.
- **English and French** — each report exists in both languages, with the same structure and the same figures.
- **Your reports, by API** — the text and tables of the reports bought as “PDF + sources” can be searched and read with your account's key.
- **Same data in your AI assistant** — the hosted MCP server gives Claude, ChatGPT, Cursor and others the same catalogue.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create a Makerhook account](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api), copy your API key from [your account](https://makerhook.com/en/account/mcp?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://api.makerhook.com`.

### How much does it cost?

Nothing on top of the reports you bought. The API doesn't use credits. Reports are bought on the site, at the price shown on each report page, excluding VAT. See [Makerhook pricing](https://makerhook.com/en/offers?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api).

### Which reports can be read?

Those bought as “PDF + sources”, or shared with you in that format. A report bought as PDF only is listed, but its text stays closed; you can switch format from your account by paying the difference.

### How do I keep responses short?

Search first, then read one section. `max_tokens` caps each response and `next_cursor` gives the rest.

### What may I do with the text and tables?

Use them inside your company, within the licence bought, and quote short excerpts citing Makerhook as the source. Resale, publication, redistribution and model training are not allowed.

### What are the limits?

Per account: 300 calls a minute, 3,000,000 tokens a day and 120 download links an hour.

### In which languages are the reports?

English and French. The `lang` or `language` parameter chooses the language of the response when the route has one.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.


## Related repositories

- [Market Research API](https://github.com/makerhook/market-research-api)
- [Company Profiles API](https://github.com/makerhook/company-profiles-api)
- [Industry Reports API](https://github.com/makerhook/industry-reports-api)
- [Market Report Data API](https://github.com/makerhook/market-report-data-api)
- [All Makerhook repositories](https://github.com/makerhook)

## Support

- 📚 Read the [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api).
- ✉️ Write to [contact@makerhook.com](mailto:contact@makerhook.com).
- 🔑 [Get your API key](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=research-report-search-api).

---

<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=research-report-search-api">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Makerhook" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=research-report-search-api">Makerhook</a>. Examples are released under the MIT license.</sub>
</p>
