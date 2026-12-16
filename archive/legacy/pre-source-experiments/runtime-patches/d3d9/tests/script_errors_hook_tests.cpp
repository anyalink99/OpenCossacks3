#include "../d3d9/script/script_errors_hook.cpp"
#include <vector>

std::string shownDescription, shownContext;
void ShowScriptErrorWindow(const std::string& description, const std::string& context, int, int)
{
    shownDescription = description;
    shownContext = context;
}

int main()
{
    std::string text, line, source;
    int start = 0, end = 0;
    for (int i = 0; i < 30; ++i) {
        source += i == 24 ? "AAAA222" : "ok";
        source += '\n';
    }
    if (!MakeContext(source, 25, &text, &line, &start, &end) ||
        text.find(">    24 | AAAA222") == std::string::npos ||
        text.substr(start, end - start).find("AAAA222") == std::string::npos)
        return 1;
    text.clear();
    if (!MakeContext(source, 25, &text, &line, &start, &end, 7) ||
        text.find(">    24 | AAAA222\r\n        |       ^\r\n") == std::string::npos ||
        std::count(text.begin(), text.end(), '^') != 1)
        return 13;

    text.clear();
    if (!MakeContext(source, 0, &text, &line, &start, &end) ||
        text.find(">     0 | ok") == std::string::npos ||
        text.substr(start, end - start).find("ok") == std::string::npos)
        return 8;
    text.clear();
    if (!MakeContext(source, 0, &text, &line, &start, &end, 0) ||
        text.find(">     0 | ok\r\n        | ^\r\n") == std::string::npos)
        return 14;
    text.clear();
    if (!MakeContext("a\tb", 1, &text, &line, &start, &end, 3) ||
        text.find(">     0 | a   b\r\n        |     ^\r\n") == std::string::npos)
        return 15;
    text.clear();
    if (!MakeContext("abc", 1, &text, &line, &start, &end, 100) ||
        text.find(">     0 | abc\r\n        |    ^\r\n") == std::string::npos)
        return 16;
    text.clear();
    if (!MakeContext("\nnext", 1, &text, &line, &start, &end, 100) ||
        text.find(">     0 | \r\n        | ^\r\n") == std::string::npos)
        return 17;
    text.clear();
    if (MakeContext(source, -1, &text, &line, &start, &end))
        return 9;

    for (const char* separator : {"\n", "\r", "\r\n"}) {
        source = std::string("first") + separator + "middle" + separator + "last";
        text.clear();
        if (!MakeContext(source, 1, &text, &line, &start, &end) ||
            text.find(">     0 | first") == std::string::npos)
            return 2;
        text.clear();
        if (!MakeContext(source, 3, &text, &line, &start, &end) ||
            text.find(">     2 | last") == std::string::npos)
            return 3;
        text.clear();
        if (MakeContext(source, 4, &text, &line, &start, &end))
            return 4;
    }

    std::string snapshot;
    int savedLine = 0;
    g_capture = {};
    if (SnapshotSource(&snapshot, &savedLine))
        return 5;
    CaptureCompilerError(reinterpret_cast<void*>(1));
    if (g_capture.valid || SnapshotSource(&snapshot, &savedLine))
        return 6;
    g_capture = {reinterpret_cast<const char*>(1), 10, 1, 1, true};
    if (SnapshotSource(&snapshot, &savedLine))
        return 7;
    char sourceBlob[9]{};
    const DWORD sourceLength = 5;
    memcpy(sourceBlob, &sourceLength, sizeof(sourceLength));
    memcpy(sourceBlob + 4, "first", 5);
    char token[0x1D]{};
    const DWORD column = 7;
    memcpy(token + 0x15, &column, sizeof(column));
    char sourceObject[0x2C]{};
    const DWORD sourcePointer = reinterpret_cast<DWORD>(sourceBlob + 4);
    const DWORD tokenPointer = reinterpret_cast<DWORD>(token);
    memcpy(sourceObject + 0x04, &sourcePointer, sizeof(sourcePointer));
    memcpy(sourceObject + 0x28, &tokenPointer, sizeof(tokenPointer));
    char compiler[0x40]{};
    const DWORD sourceObjectPointer = reinterpret_cast<DWORD>(sourceObject);
    memcpy(compiler + 0x3C, &sourceObjectPointer, sizeof(sourceObjectPointer));
    g_capture = {};
    CaptureCompilerError(compiler);
    if (!g_capture.valid || g_capture.line != 0 || g_capture.column != 7 ||
        !SnapshotSource(&snapshot, &savedLine) || snapshot != "first" || savedLine != 0)
        return 10;
    text.clear();
    if (!MakeContext(snapshot, savedLine, &text, &line, &start, &end, g_capture.column) ||
        text.find(">     0 | first\r\n        |      ^\r\n") == std::string::npos)
        return 11;
    const DWORD negativeLine = 0xFFFFFFFF;
    memcpy(token + 0x19, &negativeLine, sizeof(negativeLine));
    g_capture = {};
    CaptureCompilerError(compiler);
    if (g_capture.valid)
        return 12;

    int globalLine = -1, frameworkColumn = -1;
    if (!ParseErrorCoordinates("Syntax error: Line: 5, Column: 3: Bad", &globalLine, &frameworkColumn) ||
        globalLine != 5 || frameworkColumn != 3 ||
        ParseErrorCoordinates("Error without coordinates", &globalLine, &frameworkColumn))
        return 18;
    const std::string merged = "intro\r\n//#include<one.inc>\r\nONE\r\n"
                               "//#include<two.inc>\r\nAAA\r\nBAD\r\nTAIL\r\n"
                               "//#include<three.inc>\r\nNEXT";
    std::vector<char> mergedBlob(4 + merged.size());
    const DWORD mergedLength = static_cast<DWORD>(merged.size());
    memcpy(mergedBlob.data(), &mergedLength, 4);
    memcpy(mergedBlob.data() + 4, merged.data(), merged.size());
    const std::string frameworkError = "Syntax error: Line: 5, Column: 3: Bad";
    std::vector<char> errorBlob(4 + frameworkError.size());
    const DWORD errorLength = static_cast<DWORD>(frameworkError.size());
    memcpy(errorBlob.data(), &errorLength, 4);
    memcpy(errorBlob.data() + 4, frameworkError.data(), frameworkError.size());
    char script[0x94]{};
    const DWORD mergedPointer = reinterpret_cast<DWORD>(mergedBlob.data() + 4);
    memcpy(script + 0x90, &mergedPointer, 4);
    g_capture = {reinterpret_cast<const char*>(1), 10, 100, 100, true};
    g_windowShown = true; // A prior unit cascade must not hide the framework error.
    g_frameworkWindowShown = false;
    HandleFrameworkError(script, errorBlob.data() + 4);
    if (shownDescription.find("two.inc:2") == std::string::npos ||
        shownContext.find(">     2 | BAD\r\n        |   ^\r\n") == std::string::npos ||
        shownContext.find("ONE") != std::string::npos ||
        shownContext.find("three.inc") != std::string::npos ||
        !g_frameworkWindowShown)
        return 19;
    InstallScriptErrorHooks(); // This small test EXE has neither expected hook site.
    return 0;
}
