# hermes-tools

Hermes Agent tools workspace: MCP servers, jobs and ops scripts for a lightweight container deployment.

## Layout
- `scripts/` — ops scripts (disk guard, daily health check)
- `mcp-servers/` — custom FastMCP servers (planned)
- `jobs/` — scheduled job definitions (planned)

## Runtime
Hermes Agent in a 1.25 vCPU / 4 GiB RAM / 15 GiB disk container.
Primary model: GLM-4-Flash (free). MoA aggregator + fallback: DeepSeek Flash.
MCP: time + fetch via uvx. WebUI on 127.0.0.1:8787 (password auth, SSH tunnel access).
