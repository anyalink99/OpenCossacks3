unit GB00835DCC;
interface
type
TS8 = set of 0..7;
TB = class(TObject)
  procedure dep_00515390(const S: AnsiString);
  procedure dep_005153D0(X: Integer);
  procedure dep_0051521C(X: Integer);
  procedure dep_00515230(X: Single);
end;
TSrc = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TB;
  Pad1: array[0..$50-$1C-1] of Byte;
  F50: Boolean;
  procedure dep_00516B70(A, B: Boolean; C: Single);
  procedure dep_00516C54(B: Boolean);
  procedure dep_00516C78(B: Boolean);
end;
TD = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TS8;
  Pad1: array[0..$18-$D-1] of Byte;
  F18: Single;
  F1C: Integer;
end;
TV00835DCC = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TSrc;
  F10: Boolean;
  F11: Boolean;
  F12: Boolean;
  F13: Boolean;
  F14: Integer;
  Pad1: array[0..$20-$18-1] of Byte;
  F20: Double;
  F28: TD;
  Pad2: array[0..$39-$2C-1] of Byte;
  F39: Boolean;
  F3A: Boolean;
  F3C: Single;
  function dep_00835EE4: AnsiString;
  procedure dep_00835D28(B: Boolean);
  procedure sub_00835DCC;
end;
implementation
procedure TB.dep_00515390(const S: AnsiString); begin end;
procedure TB.dep_005153D0(X: Integer); begin end;
procedure TB.dep_0051521C(X: Integer); begin end;
procedure TB.dep_00515230(X: Single); begin end;
procedure TSrc.dep_00516B70(A, B: Boolean; C: Single); begin end;
procedure TSrc.dep_00516C54(B: Boolean); begin end;
procedure TSrc.dep_00516C78(B: Boolean); begin end;
function TV00835DCC.dep_00835EE4: AnsiString; begin end;
procedure TV00835DCC.dep_00835D28(B: Boolean); begin end;
procedure TV00835DCC.sub_00835DCC;
begin
  if (FC <> nil) and (F28 <> nil) and F10 and (F20 <= 0) then
  begin
    FC.F50 := F39;
    FC.F18.dep_00515390(dep_00835EE4);
    FC.F18.dep_005153D0(F28.F1C);
    FC.F18.dep_0051521C(F14);
    FC.F18.dep_00515230(F28.F18);
    FC.dep_00516B70(True, F3A, F3C);
    FC.dep_00516C54(F11);
    FC.dep_00516C78(F12);
    F3A := False;
    F3C := 0;
    dep_00835D28(F13);
    F28.FC := [];
  end;
end;
end.
