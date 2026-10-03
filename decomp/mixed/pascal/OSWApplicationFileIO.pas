unit OSWApplicationFileIO;

{$O+}{$R-}{$Q-}{$B-}{$A8}

interface

uses Classes;

function CreateFileStream(const FileName: AnsiString; Mode: Word; Option: Boolean = False): TStream;

implementation

uses CossacksSupport;

function CreateFileStream(const FileName: AnsiString; Mode: Word; Option: Boolean): TStream;
begin MissingImplementation($4C32FC, []); end;

end.
