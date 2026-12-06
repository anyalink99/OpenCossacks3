unit XProject;
interface
var
  { The project build version: the script loader 0x7111E4 replaces the initial '0.0' by the ini key BuildVersion.
    Identifier descriptive (from that key); value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The two other AnsiString globals the unit finalization releases are not identified (dep_<VA>). }
  BuildVersion: AnsiString = '0.0';
  dep_00905140: AnsiString;
  dep_008FA510: AnsiString;
implementation
end.
