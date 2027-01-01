const http = require("node:http")
const os = require("node:os")

http.createServer((req, res) => {
  res.end(`Hello from Abdussomad! Served by ${os.hostname()}\n`)
}).listen(3000, () => console.log("Listening on port 3000"))
