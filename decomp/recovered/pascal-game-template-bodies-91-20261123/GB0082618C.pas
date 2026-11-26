unit GB0082618C;
interface
type
TS8 = set of 0..7;
TG = class(TObject)
  Pad0: array[0..$108-$4-1] of Byte;
  F108: TS8;
  procedure dep_0088F148(B: Byte);
end;
TA = record
  Pad0: array[0..$48-1] of Byte;
  F48: TObject;
  Pad1: array[0..$62-$4C-1] of Byte;
  F62: Boolean;
  Pad2: Byte;
  F64: TG;
  Pad3: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TS = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Byte;
end;
TE = class(TObject)
  procedure dep_004EEC6C(var R: TA);
  procedure dep_004EECC8(var R: TA);
end;
TK = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TS;
  Pad1: array[0..$80-$1C-1] of Byte;
  F80: TE;
  procedure dep_004F00DC(var R: TA);
  procedure dep_004F025C(var R: TA);
end;
TQ = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Boolean;
end;
TQArr = array[0..1000] of TQ;
TQL = class(TObject)
  F4: Integer;
  F8: ^TQArr;
end;
TJ = class(TObject)
  procedure dep_004CBD38(var R: TA);
end;
TIt = class(TObject)
  F4: Integer;
  F8: TQL;
  FC: TJ;
end;
TItArr = array[0..1000] of TIt;
TL = class(TObject)
  F4: Integer;
  F8: ^TItArr;
  FC: Integer;
end;
TOw = class(TObject)
  F4: TL;
  F8: Integer;
  FC: TK;
end;
TOw2 = class(TObject)
  F4: TL;
  F8: Integer;
  FC: TK;
end;
TV0082618C = class(TObject)
  procedure sub_0082618C(var R: TA; O: TOw);
end;
var dep_008FA710: Integer;
implementation
procedure TG.dep_0088F148(B: Byte); begin end;
procedure TE.dep_004EEC6C(var R: TA); begin end;
procedure TE.dep_004EECC8(var R: TA); begin end;
procedure TK.dep_004F00DC(var R: TA); begin end;
procedure TK.dep_004F025C(var R: TA); begin end;
procedure TJ.dep_004CBD38(var R: TA); begin end;
procedure TV0082618C.sub_0082618C(var R: TA; O: TOw);
var B, S: Boolean;
  I: Integer;
  K: TK;
  C: Byte;
begin
  with TOw2(O) do
  begin
    R.F48 := FC;
    if not R.F102 then
    begin
      B := True;
      FC.dep_004F00DC(R);
      if 2 in R.F64.F108 then
        FC.F80.dep_004EEC6C(R);
    end
    else
    begin
      if (FC.F18.F20 = 3) or (FC.F18.F20 = 4) then
      begin
        B := True;
        FC.dep_004F00DC(R);
      end
      else
      begin
        B := False;
        R.F64.dep_0088F148(0);
      end;
    end;
  end;
  S := R.F62;
  for I := O.F4.FC - 1 downto 0 do
    with O.F4.F8^[I] do
    begin
      if F8.F8^[0].F28 then
        R.F62 := True
      else
        R.F62 := S;
      FC.dep_004CBD38(R);
    end;
  with TOw2(O) do
  begin
    Inc(dep_008FA710, F4.FC);
    R.F62 := S;
    if B then
    begin
      if 2 in R.F64.F108 then
        FC.F80.dep_004EECC8(R);
      FC.dep_004F025C(R);
    end;
  end;
  R.F48 := nil;
end;
end.
