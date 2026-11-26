unit GB007CF4F4;
//M TX.sub_007CF4F4
interface
type
TF = class(TObject)
  Pad0: array[0..$15C-$4-1] of Byte;
  F15C: Boolean;
  function dep_007CCFF8: Boolean;
end;
TE = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TF;
end;
TL = class(TObject)
  function dep_0081FBC4: Integer;
  function dep_0081FBCC(I: Integer): TE;
end;
TA0 = class(TObject)
  Pad0: array[0..$EC-$4-1] of Byte;
  FEC: Byte;
end;
TA4 = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA0;
  Pad1: array[0..$D0-$A4-1] of Byte;
  FD0: Boolean;
end;
TB4 = class(TObject)
  Pad1: array[0..$D0-$4-1] of Byte;
  FD0: Boolean;
end;
T58 = class(TObject)
  Pad0: array[0..$98-$4-1] of Byte;
  F98: TL;
end;
TX = class(TObject)
  Pad0: array[0..$58-$4-1] of Byte;
  F58: T58;
  Pad1: array[0..$98-$5C-1] of Byte;
  F98: TL;
  Pad2: array[0..$A0-$9C-1] of Byte;
  FA0: Boolean;
  FA4: Pointer;
  function dep_007CD060: Boolean;
  procedure sub_007CF4F4;
end;
implementation
function TF.dep_007CCFF8: Boolean; begin Result := False; end;
function TL.dep_0081FBC4: Integer; begin Result := 0; end;
function TL.dep_0081FBCC(I: Integer): TE; begin Result := nil; end;
function TX.dep_007CD060: Boolean; begin Result := False; end;
procedure TX.sub_007CF4F4;
var L: TL; I: Integer;
begin
  if not (dep_007CD060 and (TA4(FA4).FA0.FEC = 3) and TB4(FA4).FD0) then Exit;
  if FA0 then L := F98 else L := F58.F98;
  if L = nil then Exit;
  for I := L.dep_0081FBC4 - 1 downto 0 do
    if not L.dep_0081FBCC(I).FC.dep_007CCFF8 then
      L.dep_0081FBCC(I).FC.F15C := False;
end;
end.
