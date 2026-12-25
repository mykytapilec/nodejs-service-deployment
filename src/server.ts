
import { createApp } from "./app.js";

const port = Number(process.env.PORT ?? 3000);

if (!Number.isInteger(port) || port < 1 || port > 65535) {
  throw new Error("PORT must be an integer between 1 and 65535");
}

const server = createApp();

server.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});

function shutdown(): void {
  server.close((error) => {
    if (error) {
      console.error("Error while shutting down server:", error);
      process.exitCode = 1;
    }
  });
}

process.on("SIGINT", shutdown);
process.on("SIGTERM", shutdown);
