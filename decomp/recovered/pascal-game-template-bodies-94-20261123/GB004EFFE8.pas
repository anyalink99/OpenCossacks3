unit GB004EFFE8;
interface
type
TPe = class(TObject)
  procedure v0; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure Assign(Source: TObject); virtual;
end;
TL = class(TObject)
  function dep_004F0C3C(const S: AnsiString): AnsiString;
end;
TM = class(TObject)
  procedure dep_004EEBE8(Q: TObject);
end;
TC004E8D80 = class(TPe)
  F4: TL;
  Pad0: array[0..$10-$8-1] of Byte;
  F10: AnsiString;
  F14: Integer;
  F18: TPe;
  F1C: TPe;
  F20: TPe;
  Pad1: array[0..$68-$24-1] of Byte;
  F68: AnsiString;
  Pad2: array[0..$80-$6C-1] of Byte;
  F80: TM;
  class function dep_004F076C(const S: AnsiString): Integer;
  procedure dep_004F09A8;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TPe.Assign(Source: TObject); begin end;
function TL.dep_004F0C3C(const S: AnsiString): AnsiString; begin end;
procedure TM.dep_004EEBE8(Q: TObject); begin end;
class function TC004E8D80.dep_004F076C(const S: AnsiString): Integer; begin Result := 0; end;
procedure TC004E8D80.dep_004F09A8; begin end;
procedure TC004E8D80.Assign(Source: TObject);
begin
  if Source is TC004E8D80 then
    with TC004E8D80(Source) do begin
      Self.F10 := Self.F4.dep_004F0C3C(F10);
      Self.F14 := Self.dep_004F076C(Self.F10);
      Self.F18.Assign(F18);
      Self.F1C.Assign(F1C);
      Self.F20.Assign(F20);
      Self.F68 := F68;
      Self.F80.dep_004EEBE8(F80);
      Self.dep_004F09A8;
    end
  else
    inherited Assign(Source);
end;
end.
