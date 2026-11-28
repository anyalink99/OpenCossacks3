unit GB004066EC;
interface
function dep_004056C0(const S: string): Integer;
procedure dep_00405BB0(var Dest: WideString; Source: PChar; Length: Integer);
function StringToOleStr(const Source: string): PWideChar;
implementation
function dep_004056C0(const S: string): Integer; begin Result := 0; end;
procedure dep_00405BB0(var Dest: WideString; Source: PChar; Length: Integer); begin end;
function StringToOleStr(const Source: string): PWideChar;
begin
  Result := nil;
  dep_00405BB0(WideString(Pointer(Result)), PChar(Pointer(Source)), dep_004056C0(Source));
end;
end.
