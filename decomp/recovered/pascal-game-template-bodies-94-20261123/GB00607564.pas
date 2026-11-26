unit GB00607564;
interface
type
TX = class(TObject)
  F4: LongWord;
  function sub_00607564(const Name: AnsiString; Buffer: Pointer; BufSize: Integer; RegData: Byte): Boolean;
end;
function dep_00607444(V: Byte): Integer;
function dep_004080FC(hKey: LongWord; lpValueName: PAnsiChar; Reserved: LongWord; dwType: LongWord; lpData: Pointer; cbData: LongWord): Longint; stdcall;
implementation
function dep_00607444(V: Byte): Integer; begin Result := 0; end;
function dep_004080FC(hKey: LongWord; lpValueName: PAnsiChar; Reserved: LongWord; dwType: LongWord; lpData: Pointer; cbData: LongWord): Longint; stdcall; begin Result := 0; end;
function TX.sub_00607564(const Name: AnsiString; Buffer: Pointer; BufSize: Integer; RegData: Byte): Boolean;
var DataType: Integer;
begin
  DataType := DataType;
  DataType := dep_00607444(RegData);
  Result := dep_004080FC(F4, PChar(Name), 0, DataType, Buffer, BufSize) = 0;
end;
end.
