unit GB00663B94;
interface
type
TV3 = record X, Y, Z: Single; end;
TOb = class(TObject)
  Pad: array[0..$54-4-1] of Byte;
  F54: TV3;
  procedure dep_007B3C28;
  procedure dep_007B4520(const A: TV3; var B: TV3; X, Y: Single);
end;
TM = class(TObject)
  function dep_007060D8(A: Integer): TOb;
end;
function dep_00705944: TM;
procedure dep_004A3308(const A: TV3; var B: TV3);
procedure sub_00663B94(A1, A2: Integer; A3, A4: Single; var A5, A6: Single); stdcall;
implementation
procedure TOb.dep_007B3C28; begin end;
procedure TOb.dep_007B4520(const A: TV3; var B: TV3; X, Y: Single); begin end;
function TM.dep_007060D8(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure dep_004A3308(const A: TV3; var B: TV3); begin end;
procedure sub_00663B94(A1, A2: Integer; A3, A4: Single; var A5, A6: Single); stdcall;
var R, M: TV3; O1, O2: TOb;
begin
  O1 := dep_00705944.dep_007060D8(A1);
  O2 := dep_00705944.dep_007060D8(A2);
  if (O1 <> nil) and (O2 <> nil) then
  begin
    O2.dep_007B3C28;
    dep_004A3308(O2.F54, M);
    O1.dep_007B4520(M, R, A3, A4);
    A5 := R.X;
    A6 := R.Z;
  end
  else
  begin
    A5 := 0;
    A6 := 0;
  end;
end;
end.
