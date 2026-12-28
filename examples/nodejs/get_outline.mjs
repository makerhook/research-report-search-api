// Get a Report's Outline – Node.js example (Node 18+, ES module)
// Usage: MAKERHOOK_API_KEY=your-key node get_outline.mjs

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY}`, "Content-Type": "application/json" };

const response = await fetch("https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/outline", { headers });
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
