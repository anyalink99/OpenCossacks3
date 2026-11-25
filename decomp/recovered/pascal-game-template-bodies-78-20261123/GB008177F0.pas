unit GB008177F0;
interface
type
TEv = procedure of object;
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
T12C = class(TObject)
  Pad0: array[0..$40-$4-1] of Byte;
  F40: TEv;
  F48: TEv;
  procedure dep_0081AC98(A: Integer; B, C: Single);
  procedure dep_0081AE94(I: Integer; A, B: Single);
  procedure dep_0081AEAC(I: Integer; A, B: Single);
end;
TCell = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: Boolean;
  procedure dep_00818920(P: T12C; B: Byte);
end;
TA0 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TES;
  Pad1: array[0..$A0-$1D-1] of Byte;
  FA0: TA0;
  Pad2: array[0..$B0-$A4-1] of Byte;
  FB0: TEv;
  FB8: TEv;
  FC0: TEv;
  Pad3: array[0..$12C-$C8-1] of Byte;
  F12C: T12C;
  F130: array of array of TCell;
  F134: Integer;
  F138: Integer;
  F13C: Integer;
  Pad4: array[0..$148-$140-1] of Byte;
  F148: TES;
  Pad5: array[0..$154-$149-1] of Byte;
  F154: Single;
  F158: Single;
  Pad6: array[0..$168-$15C-1] of Byte;
  F168: Byte;
  procedure dep_008185C0;
  procedure dep_00818554;
  procedure dep_00812E34;
  procedure dep_0081805C;
  procedure sub_008177F0(I, J: Integer);
end;
{$A8}
implementation
procedure T12C.dep_0081AC98(A: Integer; B, C: Single); begin end;
procedure T12C.dep_0081AE94(I: Integer; A, B: Single); begin end;
procedure T12C.dep_0081AEAC(I: Integer; A, B: Single); begin end;
procedure TCell.dep_00818920(P: T12C; B: Byte); begin end;
procedure TX.dep_008185C0; begin end;
procedure TX.dep_00818554; begin end;
procedure TX.dep_00812E34; begin end;
procedure TX.dep_0081805C; begin end;
procedure TX.sub_008177F0(I, J: Integer);
begin
  if (I >= 0) and (I < F134) and (J >= 0) and (J < F138) then
  begin
    if Assigned(FB8) and not (e4 in F1C) then
      F12C.F48 := FB8
    else if Assigned(FC0) and not (e4 in F1C) then
      F12C.F48 := dep_008185C0
    else
      F12C.F48 := dep_00818554;
    if Assigned(FB0) and not (e4 in F1C) then
      F12C.F40 := FB0
    else
      F12C.F40 := dep_00812E34;
    if e0 in F148 then
      dep_0081805C;
    F12C.dep_0081AC98(F13C, F154, F158);
    if F130[I][J].F24 then
    begin
      F12C.dep_0081AE94(I, I * F13C - FA0.F4 div 2, (I + 1) * F13C - FA0.F4 div 2);
      F12C.dep_0081AEAC(J, -(J + 1) * F13C + FA0.F8 div 2, -J * F13C + FA0.F8 div 2);
      F130[I][J].dep_00818920(F12C, F168);
    end;
  end;
end;
end.
