# LAN public client lookups

Thirteen script callbacks look up a public LAN client index by ID or nickname,
and read client statistics through the matching by-index native callbacks. The
root, public server and client list are borrowed native-owned views. The
readiness check, client search and by-index statistics remain native methods;
they receive no new source credit.

The source proves baseline behavior for the installed callbacks only. Edit
`LanClient.pas`, rerun the experiment verifier under its claim, then build and
check the aggregate full EXE. Edited behavior, network sessions and runtime
lifetime have not yet been tested. The whole LAN subsystem remains incomplete.
Four by-index numeric statistics getters require a separate exception-handler
proof and remain native dependencies. The next step is to prove those full
handlers and connect the other public-client operations through the same API.
