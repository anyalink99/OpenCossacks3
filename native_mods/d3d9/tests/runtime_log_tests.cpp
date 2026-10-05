#define WIN32_LEAN_AND_MEAN
#include <Windows.h>

#include <fstream>
#include <regex>
#include <string>
#include <vector>

#include "../d3d9/core/runtime_log.h"

int main(int argc, char* argv[])
{
    const bool coreOff = argc == 2 && std::string(argv[1]) == "--core-off";
    const bool coreError = argc == 2 && std::string(argv[1]) == "--core-error";
    const bool defaults = argc == 2 && std::string(argv[1]) == "--defaults";
    const bool none = argc == 2 && std::string(argv[1]) == "--none";
    const bool scriptOff = argc == 2 && std::string(argv[1]) == "--script-off";
    if (argc > 2 || (argc == 2 && !coreOff && !coreError &&
                     !defaults && !none && !scriptOff))
        return 7;
    const bool startupExpected = !coreOff && !coreError;
    char executable[MAX_PATH]{};
    const DWORD length = GetModuleFileNameA(nullptr, executable, MAX_PATH);
    if (!length || length >= MAX_PATH)
        return 1;
    std::string path(executable);
    const size_t separator = path.find_last_of("\\/");
    if (separator == std::string::npos)
        return 2;
    path.resize(separator + 1);
    const std::string directory = path;
    const std::string configPath = directory + "cossacks_patch.ini";
    {
        std::ofstream config(configPath, std::ios::binary | std::ios::trunc);
        if (!config)
            return 8;
        config << "[Logging]\r\nLevel=Error\r\nCore="
               << (coreOff ? "Off" : coreError ? "Error" : "Info") << "\r\n";
        if (!defaults) {
            config << "[Fixes]\r\nRefreshRate=" << (none ? 0 : 1)
                   << "\r\nMinimizedHostLag=0\r\nAllowMultipleInstances="
                   << (none ? 0 : 1) << "\r\n";
            config << "[Features]\r\nScriptModule="
                   << (none || scriptOff ? 0 : 1) << "\r\n";
            config << "[Anticheat]\r\nEnabled=" << (none ? 0 : 1) << "\r\n";
        }
    }
    if (RuntimeLog::ScriptModuleEnabled() != !(none || scriptOff))
        return 9;
    path += "cossacks_patch.log";

    {
        std::ofstream oldLog(path, std::ios::binary | std::ios::trunc);
        if (!oldLog)
            return 3;
        oldLog << "stale previous run\r\n";
    }
    RuntimeLog::Write(RuntimeLog::Level::Error, "[LoggerTest] first");
    RuntimeLog::Start(); // Must not add a second startup entry.
    RuntimeLog::Write(RuntimeLog::Level::Error, "[LoggerTest] second");

    std::ifstream log(path, std::ios::binary);
    if (!log)
        return 4;
    std::vector<std::string> lines;
    for (std::string line; std::getline(log, line); ) {
        if (!line.empty() && line.back() == '\r')
            line.pop_back();
        lines.push_back(line);
    }
    if (lines.size() != (startupExpected ? 5u : 2u))
        return 5;
    const std::string timestamp =
        R"(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}\.\d{3}[+-]\d{2}:\d{2})";
    size_t firstMessage = 0;
    if (startupExpected) {
#ifdef C3_RUNTIME_RESEARCH
        const char* enabledFixes = none ? "none" : "RefreshRateFix, Anticheat";
#else
        const char* enabledFixes = defaults
            ? "RefreshRateFix, MinimizedHostLagFix, Anticheat"
            : none ? "none" : "RefreshRateFix, MultipleInstancesFix, Anticheat";
#endif
        if (!std::regex_match(lines[0], std::regex(timestamp +
                R"(  INFO \[Core\] Cossacks 3 Runtime Patch \(d3d9\.dll\) started)")) ||
            !std::regex_match(lines[1], std::regex(timestamp +
                R"(  INFO \[Core\] Enabled fixes: )" + enabledFixes)) ||
            !std::regex_match(lines[2], std::regex(timestamp +
                R"(  INFO \[Core\] Enabled features: )" +
                (none || scriptOff ? "none" : "ScriptModule"))))
            return 6;
        firstMessage = 3;
    }
    if (!std::regex_match(lines[firstMessage], std::regex(
            timestamp + R"( ERROR \[LoggerTest\] first)")) ||
        !std::regex_match(lines[firstMessage + 1], std::regex(
            timestamp + R"( ERROR \[LoggerTest\] second)")))
        return 6;
    DeleteFileA(configPath.c_str());
    return 0;
}
