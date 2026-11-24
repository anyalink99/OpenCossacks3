# Steam application script callbacks

These DWS-callable functions and procedures pass one scalar to a dynamically resolved cdecl export, when present. Integer and Boolean results default to zero or False when absent. The exported DWS signatures are recorded in derived/functions.md. Each borrowed callback slot is independently identified by its loader store and adjacent native export name. The loader retains responsibility for lifetime and initialization. The native Steam library is still required for actual Steam operations.

The verifier compiles the Pascal and validates each method, relocation, imported-data cell and replay. Edit SteamAppScalars.pas to change a fallback and use the source-edit workflow in CONTRIBUTING.md to build the full EXE. Source-edit and runtime checks are pending.
