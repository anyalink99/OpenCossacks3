unit GB008C3CD4;
interface
type
TS8 = set of 0..7;
TF = class(TObject)
  Pad0: array[0..$24C-$4-1] of Byte;
  F24C: Integer;
  Pad1: array[0..$2F4-$250-1] of Byte;
  F2F4: TS8;
  procedure dep_0047916C;
  procedure dep_00478FCC;
end;
TArr = array[0..1000] of TF;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TApp = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TF;
end;
PApp = ^TApp;
procedure sub_008C3CD4(A: TF);
function dep_008C3A98: TL;
var dep_009059BC: TF;
var dep_009059C0: TL;
var dep_008FC6AC: PApp;
implementation
procedure TF.dep_0047916C; begin end;
procedure TF.dep_00478FCC; begin end;
function dep_008C3A98: TL; begin Result := nil; end;
procedure sub_008C3CD4(A: TF);
var I: Integer;
begin
  if (dep_009059BC <> nil) and (dep_008FC6AC^.F44 <> dep_009059BC) and (3 in dep_009059BC.F2F4)
    and (A <> dep_009059BC) then
  begin
    dep_009059BC.F24C := 2;
    dep_009059BC.dep_0047916C;
    dep_009059BC.dep_00478FCC;
  end;
  if dep_009059C0 <> nil then
    for I := 0 to dep_009059C0.FC - 1 do
      if (dep_008C3A98.F8^[I] <> dep_008FC6AC^.F44) and (3 in dep_008C3A98.F8^[I].F2F4)
        and (A <> dep_008C3A98.F8^[I]) then
      begin
        dep_008C3A98.F8^[I].F24C := 2;
        dep_008C3A98.F8^[I].dep_0047916C;
        dep_008C3A98.F8^[I].dep_00478FCC;
      end;
end;
end.
