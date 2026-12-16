#pragma once

// Starts a worker that reads [Profiler] after DLL_PROCESS_ATTACH.
// The worker exits immediately when sampling is disabled.
void StartSamplingProfiler();
