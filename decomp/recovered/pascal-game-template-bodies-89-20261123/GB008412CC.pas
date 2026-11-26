unit GB008412CC;
interface
type
TSt = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  function Write(const Buf; Count: Integer): Integer; virtual;
  procedure dep_00846A88(V: Integer);
end;
TO2 = class(TObject)
  procedure dep_008982D4(S: TSt);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10, F14, F18: Integer;
  F1C: TO2;
  F20: Integer;
  F24: TO2;
  F28: Byte;
  F29: Byte;
  F2C: TO2;
  F30: TO2;
  F34: Integer;
  F38: Integer;
  procedure dep_00839488(S: TSt);
  procedure sub_008412CC(S: TSt);
end;
implementation
procedure TSt.V0; begin end; procedure TSt.V1; begin end; procedure TSt.V2; begin end; procedure TSt.V3; begin end;
function TSt.Write(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TSt.dep_00846A88(V: Integer); begin end;
procedure TO2.dep_008982D4(S: TSt); begin end;
procedure TX.dep_00839488(S: TSt); begin end;
procedure TX.sub_008412CC(S: TSt);
var B: Boolean;
begin
  if S <> nil then begin
    dep_00839488(S);
    S.Write(FC, 4);
    S.dep_00846A88(F10);
    S.dep_00846A88(F14);
    S.dep_00846A88(F18);
    F1C.dep_008982D4(S);
    S.dep_00846A88(F20);
    F24.dep_008982D4(S);
    S.Write(F28, 1);
    S.Write(F29, 1);
    if F2C <> nil then begin
      B := True; S.Write(B, 1); F2C.dep_008982D4(S);
    end else begin
      B := False; S.Write(B, 1);
    end;
    if F30 <> nil then begin
      B := True; S.Write(B, 1); F30.dep_008982D4(S);
    end else begin
      B := False; S.Write(B, 1);
    end;
    S.dep_00846A88(F38);
  end;
end;
end.