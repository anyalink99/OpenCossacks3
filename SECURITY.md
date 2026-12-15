# Security Policy

The `cossacks-deep` project takes security seriously—especially across multiplayer networking, untrusted map/mod/script handling, and the native modding / `c3ai` IPC bridge.

---

## Supported Scope

| Area | Status | Notes |
| --- | :---: | --- |
| **`main` branch (`src/` — Act 2 Win32 & Win64 engine)** | Supported | Receives active security fixes across networking, parsers, scripting, and `src/engine_ext/`. |
| **Native mod bridge & `c3ai` tooling (`src/engine_ext/`, `native_mods/`, `c3ai/`)** | Supported | IPC, named-pipe, C-ABI, and MCP server security boundaries. |
| **Build & CI tooling (`tools/`, `.github/workflows/`)** | Supported | Supply-chain, script safety, and untrusted input handling. |
| **Act 1 historical archive (`decomp/`, `recovery/`)** | Archive only | Frozen byte-exact proof of the original retail DRM-free executable; not patched directly. |

---

## In-Scope Vulnerability Classes

Please report vulnerabilities in any of the following areas:

1. **Multiplayer & Network Layer** (`src/compat/ScktComp.pas`, `src/compat/IdUDP*.pas`, `src/game/XInternet.pas`, `src/game/XDScriptLan.pas`, lobby & peer-to-peer packet handlers)
   - Remote code execution (RCE), memory corruption, buffer overflows, integer overflows, or out-of-bounds reads/writes triggered by crafted packets or lobby messages.
   - Remote crash / denial-of-service (DoS) against hosts or connected players.
   - Session spoofing, desync-triggered memory errors, or unintended local memory/file disclosure over the network.

2. **Modding, Scripting & `c3ai` Bridge** (`src/engine_ext/`, `src/framework/OSWMod.pas`, `src/game/XDMScript*.pas`, `src/game/XDScript*.pas`, `native_mods/`, `c3ai/`)
   - Sandbox escapes, arbitrary file access, or unintended command execution from untrusted mods, maps, or DelphiScript (`.dws`) scripts.
   - Local privilege escalation, unauthorized remote access (e.g., IPC or MCP endpoints exposed beyond loopback), unsafe deserialization, or buffer/ABI corruption across the named-pipe or C-ABI mod bridge.
   - DLL search-order hijacking or unsafe loading of untrusted native libraries.

3. **Asset, Archive, Map, Savegame & Replay Parsers** (`src/framework/OSWPak.pas`, `src/framework/OSWZipFile.pas`, `src/framework/OSWFile*.pas`, `src/compat/JPEG.pas`)
   - Path traversal (e.g., Zip-Slip / escaping target directories when reading or unpacking `.pak`/`.zip` files).
   - Memory corruption or arbitrary code execution when loading malformed maps, textures, models, savegames, or replays.

### Out of Scope

- Vulnerabilities exclusively in the unmodified proprietary retail *Cossacks 3* binary, Steam client, or third-party launchers (please report those to the respective vendor).
- Purely local single-player cheats or deliberate memory modification by the local machine owner that do not cross a security boundary.
- Missing hardening in frozen Act 1 preservation artifacts under `decomp/`.

---

## How to Report a Vulnerability

**Please do not report security vulnerabilities via public GitHub issues, discussions, or pull requests.**

1. **Preferred channel — GitHub Private Vulnerability Reporting:**  
   Open the repository's **Security** tab on GitHub and click **Report a vulnerability** to submit a private security advisory directly to the maintainers.
2. **Fallback channel:**  
   If private reporting is disabled on a mirror or fork, contact the repository maintainers privately via GitHub before sharing any details publicly.

### What to Include

To help us reproduce and fix the issue quickly, please include:

- **Affected component(s)** (file paths, commit SHA, and whether Win32, Win64, or both are affected)
- **Vulnerability type & impact** (e.g., RCE, DoS/crash, sandbox escape, path traversal, IPC exposure)
- **Step-by-step reproduction** or a minimal proof-of-concept (packet capture, crafted script/archive, or IPC request)
- **Suggested fix or mitigation** (optional, always welcome)

---

## Response & Disclosure Timeline

We follow coordinated vulnerability disclosure:

- **Acknowledgment:** Within **72 hours** (3 business days) of receiving your report.
- **Triage & Severity Assessment:** Within **7 days**, including confirmation of reproducibility and scope.
- **Remediation & Disclosure:** We aim to ship a fix and publish a coordinated advisory within **30–90 days**, depending on complexity and severity.
- **Credit:** Reporters will be credited in the security advisory and release notes unless anonymity is requested.

---

## Security Guidance for Contributors & Users

- **Bind local IPC strictly to loopback / local machine:** Never expose `c3ai` MCP servers or native mod-bridge named pipes to external network interfaces (`0.0.0.0`) without explicit authentication and user opt-in.
- **Validate untrusted boundaries:** Always bounds-check packet lengths, array indices, string lengths, and normalized archive paths before allocating memory or writing files.
- **Use caution with third-party native mods:** Native DLL plugins execute with the full privileges of the game process. Only load native mods from trusted sources.
