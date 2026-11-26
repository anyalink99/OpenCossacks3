unit GB005F62C0;
interface
type
TA8 = class(TObject)
  procedure dep_005A8C70(V: Single);
end;
TV = class(TObject)
  procedure v00(B: Boolean); virtual; procedure v04(B: Boolean); virtual; procedure v08(B: Boolean); virtual; procedure v0C(B: Boolean); virtual;
  procedure v10(B: Boolean); virtual; procedure v14(B: Boolean); virtual; procedure v18(B: Boolean); virtual; procedure v1C(B: Boolean); virtual;
  procedure v20(B: Boolean); virtual; procedure v24(B: Boolean); virtual; procedure v28(B: Boolean); virtual; procedure v2C(B: Boolean); virtual;
  procedure v30(B: Boolean); virtual; procedure v34(B: Boolean); virtual; procedure v38(B: Boolean); virtual;
end;
{$A1}
TL = class(TV)
  Pad0: array[0..$274-$4-1] of Byte;
  F274: Integer;
  F278: Integer;
  Pad1: array[0..$280-$27C-1] of Byte;
  F280: Integer;
  Pad2: array[0..$2A8-$284-1] of Byte;
  F2A8: TA8;
  function dep_005F5AE4: Integer;
  procedure dep_005F5674(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: TL;
  function dep_005F6390: Boolean;
  procedure dep_005F629C;
  procedure sub_005F62C0;
end;
{$A8}
var dep_009043D4: TX;
implementation
procedure TA8.dep_005A8C70(V: Single); begin end;
procedure TV.v00(B: Boolean); begin end; procedure TV.v04(B: Boolean); begin end; procedure TV.v08(B: Boolean); begin end; procedure TV.v0C(B: Boolean); begin end;
procedure TV.v10(B: Boolean); begin end; procedure TV.v14(B: Boolean); begin end; procedure TV.v18(B: Boolean); begin end; procedure TV.v1C(B: Boolean); begin end;
procedure TV.v20(B: Boolean); begin end; procedure TV.v24(B: Boolean); begin end; procedure TV.v28(B: Boolean); begin end; procedure TV.v2C(B: Boolean); begin end;
procedure TV.v30(B: Boolean); begin end; procedure TV.v34(B: Boolean); begin end; procedure TV.v38(B: Boolean); begin end;
function TL.dep_005F5AE4: Integer; begin end;
procedure TL.dep_005F5674(I: Integer); begin end;
function TX.dep_005F6390: Boolean; begin end;
procedure TX.dep_005F629C; begin end;
procedure TX.sub_005F62C0;
begin
  if not dep_005F6390 then
  begin
    if dep_009043D4 <> nil then dep_009043D4.dep_005F629C;
    dep_009043D4 := Self;
    F268.v38(True);
    if F268.dep_005F5AE4 - F268.F274 > 0 then
    begin
      if F268.F280 >= 0 then F268.dep_005F5674(F268.F280 - F268.F274 div 2)
      else F268.dep_005F5674(-1);
      F268.F2A8.dep_005A8C70(F268.F278 / (F268.dep_005F5AE4 - F268.F274));
    end
    else
      F268.F2A8.dep_005A8C70(0);
  end;
end;
end.
