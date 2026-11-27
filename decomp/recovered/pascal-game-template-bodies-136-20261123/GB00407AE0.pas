unit GB00407AE0;
interface
function dep_00406F64(Instance: LongWord): LongWord;
function dep_004013D0(hInstance: LongWord; uID: LongWord; lpBuffer: PChar; nBufferMax: Integer): Integer; stdcall;
function LoadResString(ResStringRec: PResStringRec): string;
implementation
function dep_00406F64(Instance: LongWord): LongWord; begin Result := 0; end;
function dep_004013D0(hInstance: LongWord; uID: LongWord; lpBuffer: PChar; nBufferMax: Integer): Integer; stdcall; begin Result := 0; end;
function LoadResString(ResStringRec: PResStringRec): string;
var
  Buffer: array [0..4095] of char;
begin
  if ResStringRec = nil then Exit;
  if ResStringRec.Identifier < 64*1024 then
    SetString(Result, Buffer,
      dep_004013D0(dep_00406F64(ResStringRec.Module^),
        ResStringRec.Identifier, Buffer, SizeOf(Buffer)))
  else
    Result := PChar(ResStringRec.Identifier);
end;
end.
