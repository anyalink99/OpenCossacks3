unit GB007CBEB4;
interface
type
TA2 = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  GB4: Integer;
  GB8: Integer;
  Pad1: array[0..$12C-$BC-1] of Byte;
  G12C: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Integer;
  FB8: Integer;
  Pad1: array[0..$12C-$BC-1] of Byte;
  F12C: Integer;
  procedure dep_0056A038(T: Single);
end;
TB = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA2;
end;
TQ = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  F12: Boolean;
end;
TC = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TQ;
  function dep_00846754(Q: TQ): Boolean;
end;
TV007CBEB4 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TB;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: Boolean;
  FA4: TA;
  Pad2: array[0..$C8-$A8-1] of Byte;
  FC8: TC;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TV007CBEB4;
  procedure sub_007CBEB4(T: Single);
end;
implementation
procedure TA.dep_0056A038(T: Single); begin end;
function TC.dep_00846754(Q: TQ): Boolean; begin Result := False; end;
function TV007CBEB4.dep_004C9D90: Integer; begin Result := 0; end;
function TV007CBEB4.dep_004C9D70(I: Integer): TV007CBEB4; begin Result := nil; end;
procedure TV007CBEB4.sub_007CBEB4(T: Single);
var P: TA; PA: Pointer absolute P; Q: TQ; I: Integer; B: Byte;
begin
  if FC8.dep_00846754(FC8.F3C) then
    if FA0 then
    begin
      FA4.dep_0056A038(T);
      if FC8.F3C.F12 then
        for I := 1 to dep_004C9D90 - 1 do
          dep_004C9D70(I).sub_007CBEB4(T);
    end
    else
    begin
      Q := FC8.F3C;
      B := Q.F11;
      if (B = 0) or (B = 1) then
      begin
        P := FA4;
        with F58.FA4 do
        begin
          P.FB4 := GB4;
          P.FB8 := GB8;
          P.F12C := G12C;
        end;
      end
      else if B = 2 then
        with FA4 do
        begin
          dep_0056A038(T);
          FB8 := Self.F58.FA4.GB8;
        end;
      if Q.F12 then
        for I := 1 to dep_004C9D90 - 1 do
          dep_004C9D70(I).sub_007CBEB4(T);
    end;
end;
end.
