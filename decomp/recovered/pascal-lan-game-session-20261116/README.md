# LAN game session callbacks

Edit `LanGameSession.pas` to change game setup or join requests. The root,
session manager, and game info are borrowed native-owned objects; do not
allocate, copy, or free these views as owning objects. `CreateGame` and
`JoinGame` remain native boundaries. This source sets maximum players, map,
name, and session ID before calling the native manager.

Run the guarded stage verifier, then build and compare the full mixed EXE.
The current proof establishes the original byte behavior. Source editing and
live LAN behavior remain untested.
