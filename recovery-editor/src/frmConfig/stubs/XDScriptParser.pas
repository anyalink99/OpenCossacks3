unit XDScriptParser;

interface

function DScriptParserCreate(Name: string): Integer; stdcall; // @00763CC0
procedure DScriptParserFreeByHandle(Handle: Integer); stdcall; // @00763D6C
procedure DScriptParserSelectByHandle(Handle: Integer); stdcall; // @00764148
procedure DScriptParserSelectByHandleByIndex(Handle, Index: Integer); stdcall; // @007641D4
function DScriptParserGetValueByKey(Key: string): string; stdcall; // @00764A08
function DScriptParserGetIntValueByKey(Key: string): Integer; stdcall; // @00764AD8
function DScriptParserGetCountByHandle(Handle: Integer): Integer; stdcall; // @00765088

implementation

function DScriptParserCreate(Name: string): Integer; stdcall; {@00763CC0}
begin
  Result := 0;
end;

procedure DScriptParserFreeByHandle(Handle: Integer); stdcall; {@00763D6C}
begin
end;

procedure DScriptParserSelectByHandle(Handle: Integer); stdcall; {@00764148}
begin
end;

procedure DScriptParserSelectByHandleByIndex(Handle, Index: Integer); stdcall; {@007641D4}
begin
end;

function DScriptParserGetValueByKey(Key: string): string; stdcall; {@00764A08}
begin
end;

function DScriptParserGetIntValueByKey(Key: string): Integer; stdcall; {@00764AD8}
begin
  Result := 0;
end;

function DScriptParserGetCountByHandle(Handle: Integer): Integer; stdcall; {@00765088}
begin
  Result := 0;
end;

end.
