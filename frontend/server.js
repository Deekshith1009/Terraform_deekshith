const express = require("express");
const path = require("path");

const app = express();
const PORT = process.env.PORT || 3000;
const BACKEND = process.env.BACKEND_URL || "http://backend:5000";

app.use(express.json());
app.use(express.static(path.join(__dirname, "public")));

// Proxy /api/* to Flask so the browser only talks to Express
// (Flask stays private on localhost; no CORS or extra open port needed)
app.use("/api", async (req, res) => {
  try {
    const opts = { method: req.method, headers: { "Content-Type": "application/json" } };
    if (!["GET", "HEAD"].includes(req.method)) opts.body = JSON.stringify(req.body);
    const r = await fetch(BACKEND + "/api" + req.url, opts);
    res.status(r.status).json(await r.json());
  } catch (err) {
    res.status(502).json({ error: "Backend unreachable" });
  }
});

app.listen(PORT, "0.0.0.0", () => console.log(`Frontend running on port ${PORT}`));
