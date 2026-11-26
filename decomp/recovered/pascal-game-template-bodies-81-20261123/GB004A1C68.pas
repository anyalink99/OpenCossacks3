unit GB004A1C68;
//SYM TX.Write
//BINDS {"GB004A1C68.TP.Write": 4359628}
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function Write(const Buffer; Count: Integer): Integer; virtual;
  procedure dep_00427EC8(const Buffer; Count: Integer);
end;
TP = class(TObject)
  F4: Pointer;
  Pad0: array[0..7] of Byte;
  F10: Integer;
  Pad1: array[0..7] of Byte;
  F1C: Integer;
  F20: TS;
  function Write(const Buffer; Count: Integer): Integer;
  procedure dep_00427C84(const N: Int64);
end;
TX = class(TP)
  function Write(const Buffer; Count: Integer): Integer;
end;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.Write(const Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TS.dep_00427EC8(const Buffer; Count: Integer); begin end;
function TP.Write(const Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TP.dep_00427C84(const N: Int64); begin end;
function TX.Write(const Buffer; Count: Integer): Integer;
var V: Integer; S: TS;
begin
  V := F10;
  if V = 0 then
    Result := F20.Write(Buffer, Count)
  else begin
    if V < F1C + Count then begin
      S := F20;
      if S <> nil then begin
        S.dep_00427EC8(F4^, F1C);
        F1C := 0;
        dep_00427C84(0);
      end;
    end;
    Result := inherited Write(Buffer, Count);
    Inc(F1C, Count);
  end;
end;
end.
