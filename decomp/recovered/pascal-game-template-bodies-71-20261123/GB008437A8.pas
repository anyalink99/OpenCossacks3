unit GB008437A8;
interface
type
TW1 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  function V4(const Buffer; Count: Integer): Integer; virtual;
  procedure dep_00846A88(const S: AnsiString);
end;
TSL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TV008437A8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: TSL;
  F20: AnsiString;
  F24: Boolean;
  Pad2: array[0..2] of Byte;
  F28: TSL;
  F2C: Boolean;
  Pad3: array[0..2] of Byte;
  F30: AnsiString;
  F34: Boolean;
  procedure dep_00839488(W: TW1);
  procedure sub_008437A8(W: TW1);
end;
implementation
procedure TW1.V0; begin end; procedure TW1.V1; begin end; procedure TW1.V2; begin end; procedure TW1.V3; begin end;
function TW1.V4(const Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TW1.dep_00846A88(const S: AnsiString); begin end;
procedure TSL.V0; begin end; procedure TSL.V1; begin end; procedure TSL.V2; begin end;
function TSL.V3(I: Integer): AnsiString; begin Result := ''; end;
procedure TSL.V4; begin end;
function TSL.V5: Integer; begin Result := 0; end;
procedure TV008437A8.dep_00839488(W: TW1); begin end;
procedure TV008437A8.sub_008437A8(W: TW1);
var I, N: Integer;
begin
  if W <> nil then begin
    dep_00839488(W);
    W.dep_00846A88(FC);
    W.dep_00846A88(F10);
    W.dep_00846A88(F14);
    W.V4(F18, 1);
    N := F1C.V5;
    W.V4(N, 4);
    for I := 0 to N - 1 do W.dep_00846A88(F1C.V3(I));
    W.dep_00846A88(F20);
    W.V4(F24, 1);
    N := F28.V5;
    W.V4(N, 4);
    for I := 0 to N - 1 do W.dep_00846A88(F28.V3(I));
    W.V4(F2C, 1);
    W.dep_00846A88(F30);
    W.V4(F34, 1);
  end;
end;
end.
