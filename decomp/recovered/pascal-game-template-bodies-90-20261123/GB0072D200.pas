unit GB0072D200;
interface
type
TN = class(TObject)
  Pad: array[0..$33-4] of Byte;
  F34: Boolean;
end;
TM = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TN;
end;
TE = class(TObject)
  Pad: array[0..$33-4] of Byte;
  F34: Boolean;
  Pad2: array[0..2] of Byte;
  F38: TM;
end;
TL = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Integer;
  function dep_005DFBF8(I: Integer): TE;
  function dep_0089DF38(N: TN): Integer;
end;
TX = class(TObject)
  Pad: array[0..$57-4] of Byte;
  F58: TL;
  procedure sub_0072D200;
end;
implementation
function TM.dep_0089DF30(I: Integer): TN; begin Result := nil; end;
function TL.dep_005DFBF8(I: Integer): TE; begin Result := nil; end;
function TL.dep_0089DF38(N: TN): Integer; begin Result := 0; end;
procedure TX.sub_0072D200;
var Idx: Integer; B: Boolean; I, N: Integer; L: TM;
begin
  N := F58.FC;
  if N <> 0 then
  begin
    for I := 0 to N - 1 do
      F58.dep_005DFBF8(I).F34 := False;
    B := True;
    Idx := 0;
    F58.dep_005DFBF8(Idx).F34 := True;
    while B do
    begin
      B := False;
      L := F58.dep_005DFBF8(Idx).F38;
      for I := 0 to L.FC - 1 do
        if not L.dep_0089DF30(I).F34 then
        begin
          B := True;
          L.dep_0089DF30(I).F34 := True;
          Idx := F58.dep_0089DF38(L.dep_0089DF30(I));
          Break;
        end;
    end;
  end;
end;
end.
