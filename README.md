# Unicorn Screener — Free Startup Data API & Startup MCP Server

[![MCP Server](https://img.shields.io/badge/MCP-Streamable%20HTTP-ff0083)](https://unicornscreener.vc/startup-api)
[![Unicorn Screener MCP connector](https://glama.ai/mcp/connectors/vc.unicornscreener/unicorn-screener/badges/score.svg)](https://glama.ai/mcp/connectors/vc.unicornscreener/unicorn-screener)
[![OpenAPI 3.1](https://img.shields.io/badge/OpenAPI-3.1-black)](https://unicornscreener.vc/openapi.json)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

**Free-tier Startup Data API, public Startup Database, and remote Streamable HTTP Startup MCP server** for AI agents, angel investors, VC analysts, and developers.

Query structured startup profiles—reported valuations, daily tracked valuation growth multiples, funding rounds, named investors, founder histories, customer-vendor relationships, and 100-point Unicorn Scores—without a sales call or annual subscription.

- **Product & Setup Prompts**: https://unicornscreener.vc/startup-api
- **Remote MCP Endpoint**: `https://unicornscreener.vc/api/mcp` (Streamable HTTP, keyless start)
- **MCP Discovery Card**: https://unicornscreener.vc/.well-known/mcp.json
- **OpenAPI 3.1 Spec**: https://unicornscreener.vc/openapi.json
- **Free Startup Database & Bubble Map**: https://unicornscreener.vc/startup-map
- **AI Startup Due Diligence (Angels, VCs & Agents)**: https://unicornscreener.vc/use-cases/startup-due-diligence
- **API Documentation**: https://unicornscreener.vc/docs/startup-api
- **LLM Index**: https://unicornscreener.vc/llms.txt · https://unicornscreener.vc/llms-full.txt

---

## Free Tier & Pricing

- **Free (no API key, no sales call)**:
  - Discovery search (`search_catalogue` / `GET /api/v1/startups/search`)
  - Score lookup (`lookup_unicorn_score` / `GET /api/agent/lookup`)
  - Published investment memo reads (`read_published_memo`)
  - Scoring rubric explanation (`explain_unicorn_score`)
  - Shared free budget for detailed startup profiles across the Bubble Map, REST API, and MCP
  - First full individual startup due diligence memo free on the website
- **Self-serve prepaid credits** (optional, no subscription): starting at **$9 for 100 credits** at https://unicornscreener.vc/payment/startup-data?source=api.

---

## Connect Startup MCP (Claude, Cursor, Windsurf, ChatGPT, Custom Clients)

Add the remote Streamable HTTP MCP endpoint (`https://unicornscreener.vc/api/mcp`)—no local installation or API key needed to start:

```json
{
  "mcpServers": {
    "unicorn-screener": {
      "type": "http",
      "url": "https://unicornscreener.vc/api/mcp"
    }
  }
}
```

If you have a prepaid credit key for higher volume, pass it via your client's secure `Authorization: Bearer <key>` header setting (never put keys in prompts or URLs).

### Available MCP Tools

| Tool | Cost | Description |
| --- | --- | --- |
| `search_catalogue` | Free | Search the startup database by founder, investor, customer, vendor, country, sector, or stage |
| `get_startup_profile` | Free budget / 1 credit | Fetch structured valuation, funding rounds, investors, logos, founder histories, relationships, and Unicorn Score |
| `lookup_unicorn_score` | Free | Look up an existing published Unicorn Score and summary by company name |
| `read_published_memo` | Free | Read an existing public startup investment memo with its five-dimension breakdown and data confidence |
| `explain_unicorn_score` | Free | Retrieve the public five-dimension scoring rubric (Founder Background, Strategic Position, Execution Velocity, Traction Momentum, Market & Scalability) |
| `request_startup_memo` | Allowance / credits | Start a new 20–30 minute startup due diligence screening (requires explicit user authorization; supports `dryRun` and `idempotencyKey`) |
| `get_screening_status` | Free | Poll the status of an in-progress screening by slug |
| `get_data_credits` | Free | Inspect current credit pricing and caller balance |

---

## Quick Start: Free Startup Data REST API (`curl`)

Search startups backed by an investor (free, no key):

```bash
curl -s "https://unicornscreener.vc/api/v1/startups/search?investor=Accel"
```

Fetch a structured startup profile by domain:

```bash
curl -s "https://unicornscreener.vc/api/v1/startups/profile?domain=workos.com"
```

Look up an existing Unicorn Score by name (free, no key):

```bash
curl -s "https://unicornscreener.vc/api/agent/lookup?name=Stripe"
```

---

## AI Agent Due Diligence Workflow

A standard 4-step due diligence workflow for angel investors, VCs, and autonomous research agents:

1. **Discover & resolve identity**: Call `search_catalogue` (or `GET /api/v1/startups/search`) to match the exact company domain.
2. **Pull structured signals**: Call `get_startup_profile` for reported valuations, funding rounds, investors, founder careers, and documented customer/vendor connections.
3. **Read the scored memo**: Call `read_published_memo` to inspect the five-dimension 100-point Unicorn Score, risks, and data-confidence rating.
4. **Screen a new startup (optional, user-authorized)**: Call `request_startup_memo` with an `idempotencyKey` (or use [Bulk Startup Analysis](https://unicornscreener.vc/bulk-analysis) for up to 20 startups at once).

---

## Standards & Agent Discovery

- Official MCP Registry: `vc.unicornscreener/unicorn-screener`
- RFC 9727 API Catalog: https://unicornscreener.vc/.well-known/api-catalog
- MCP Server Card: https://unicornscreener.vc/.well-known/mcp.json
- Agent Skills Index: https://unicornscreener.vc/.well-known/agent-skills/index.json (see [`SKILL.md`](./SKILL.md))
- Action & Consent Policy: https://unicornscreener.vc/agentic-access.json

> Note: This public repository hosts the documentation, MCP setup configuration, agent skill, and usage examples for Unicorn Screener's hosted API & MCP server (`https://unicornscreener.vc`).
