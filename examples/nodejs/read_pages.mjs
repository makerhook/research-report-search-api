// Read a Range of Pages – Node.js example (Node 18+, ES module)
// Usage: MAKERHOOK_API_KEY=your-key node read_pages.mjs

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "from_page": "10",
  "to_page": "12",
});
const response = await fetch(`https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/pages?${params}`, { headers });
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
