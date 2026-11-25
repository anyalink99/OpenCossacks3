unit GB007CA724;
interface
type
TEvt = procedure of object;
TH = class(TObject)
  procedure dep_00811F38;
  procedure dep_00811F68;
  procedure dep_008120E8;
end;
TS = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Boolean; F19: Byte;
end;
TC8 = class(TObject)
  Pad: array[0..$4C-4-1] of Byte;
  F4C: TS;
  function dep_00846754(S: TS): Boolean;
  function dep_00846764(S: TS): Boolean;
end;
TX = class(TObject)
  Pad: array[0..$A0-4-1] of Byte;
  FA0: Boolean;
  Pad1: array[0..$C8-$A1-1] of Byte;
  FC8: TC8;
  Pad2: array[0..$1B0-$CC-1] of Byte;
  F1B0: TEvt;
  procedure sub_007CA724(B: Boolean);
end;
var dep_008FC414: ^TObject;
function dep_007101F8(O: TObject): TH;
implementation
procedure TH.dep_00811F38; begin end;
procedure TH.dep_00811F68; begin end;
procedure TH.dep_008120E8; begin end;
function TC8.dep_00846754(S: TS): Boolean; begin Result := False; end;
function TC8.dep_00846764(S: TS): Boolean; begin Result := False; end;
function dep_007101F8(O: TObject): TH; begin Result := nil; end;
procedure TX.sub_007CA724(B: Boolean);
begin
  if FA0 and FC8.dep_00846754(FC8.F4C) then
  begin
    if not FC8.dep_00846764(FC8.F4C) then FC8.F4C.F18 := B;
    if B then
      case FC8.F4C.F19 of
        0: F1B0 := dep_007101F8(dep_008FC414^).dep_00811F38;
        1: F1B0 := dep_007101F8(dep_008FC414^).dep_00811F68;
        2: F1B0 := dep_007101F8(dep_008FC414^).dep_008120E8;
        3: F1B0 := nil;
      end
    else
      F1B0 := nil;
  end
  else
    F1B0 := nil;
end;
end.
