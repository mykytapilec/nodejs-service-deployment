
import { createServer } from "node:http";
import { handleRequest } from "./routes/index.js";

export function createApp() {
  return createServer(handleRequest);
}
