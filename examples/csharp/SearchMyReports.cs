// Search in My Reports – C# example (.NET 6+, top-level statements)
// Usage: dotnet new console -n Example && copy this file to Program.cs, then MAKERHOOK_API_KEY=your-key dotnet run
using System.Text;
using System.Text.Json;

var apiKey = Environment.GetEnvironmentVariable("MAKERHOOK_API_KEY") ?? throw new InvalidOperationException("Set MAKERHOOK_API_KEY");
using var http = new HttpClient { Timeout = TimeSpan.FromSeconds(120) };
http.DefaultRequestHeaders.Add("Authorization", "Bearer " + apiKey);

var query = "query=" + Uri.EscapeDataString("online sales forecast") + "&" +
    "limit=" + Uri.EscapeDataString("5");
var response = await http.SendAsync(new HttpRequestMessage(new HttpMethod("GET"), "https://api.makerhook.com/v1/account/search" + (query.Length > 0 ? "?" + query : "")));
if (!response.IsSuccessStatusCode)
{
    Console.Error.WriteLine($"HTTP {(int)response.StatusCode}: {await response.Content.ReadAsStringAsync()}");
    return;
}

using var doc = JsonDocument.Parse(await response.Content.ReadAsStringAsync());
Console.WriteLine(JsonSerializer.Serialize(doc, new JsonSerializerOptions { WriteIndented = true }));
