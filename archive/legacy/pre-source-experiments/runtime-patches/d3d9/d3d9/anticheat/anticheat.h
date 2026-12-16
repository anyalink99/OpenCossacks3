#pragma once

// Launches the x86 game hook installer outside the loader lock. The INI switch
// is read by the worker; installed hooks stay in place until process exit.
void StartAnticheatModule();
