unit GB007C74E8;
interface
type
TIt = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_00567AB4: Boolean;
  procedure dep_00567A88(B: Boolean);
end;
TLib = class(TObject)
  function dep_00567E5C(P: Integer; G: Pointer): TIt;
end;
TH = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TLib;
end;
TG = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: TH;
end;
TA4 = class(TObject)
  Pad0: array[0..$B4-$4-1] of Byte;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  Pad1: array[0..$D0-$C0-1] of Byte;
  FD0: Byte;
  Pad2: array[0..$F4-$D1-1] of Byte;
  FF4: Integer;
  procedure dep_00568820;
end;
TR = class(TObject)
  Pad0: array[0..$F4-$4-1] of Byte;
  FF4: Integer;
  Pad1: array[0..$104-$F8-1] of Byte;
  F104: Byte;
  Pad2: array[0..$124-$105-1] of Byte;
  F124: Integer;
  procedure dep_005526A4(V: Integer);
  procedure dep_005519E4(V: Integer);
end;
TV007C74E8 = class(TObject)
  Pad0: array[0..$A4-$4-1] of Byte;
  FA4: TA4;
  procedure dep_007C76B8(V: Integer);
  function dep_007C76A8: TR;
  procedure dep_007CED34;
  procedure sub_007C74E8(P: Integer);
end;
var dep_008FC414: ^TG;
implementation
function TIt.dep_00567AB4: Boolean; begin Result := False; end;
procedure TIt.dep_00567A88(B: Boolean); begin end;
function TLib.dep_00567E5C(P: Integer; G: Pointer): TIt; begin Result := nil; end;
procedure TA4.dep_00568820; begin end;
procedure TR.dep_005526A4(V: Integer); begin end;
procedure TR.dep_005519E4(V: Integer); begin end;
procedure TV007C74E8.dep_007C76B8(V: Integer); begin end;
function TV007C74E8.dep_007C76A8: TR; begin Result := nil; end;
procedure TV007C74E8.dep_007CED34; begin end;
procedure TV007C74E8.sub_007C74E8(P: Integer);
var L: TLib; O: TIt;
begin
  L := dep_008FC414^.F50.FA0;
  if L <> nil then
  begin
    O := L.dep_00567E5C(P, dep_008FC414);
    if O <> nil then
    begin
      if not O.dep_00567AB4 then O.dep_00567A88(True);
      FA4.dep_00568820;
      dep_007C76B8(O.FC);
      dep_007C76A8.dep_005526A4(FA4.FF4);
      dep_007C76A8.dep_005519E4(FA4.FB4);
      dep_007C76A8.F124 := FA4.FBC;
      dep_007C76A8.FF4 := FA4.FB8;
      dep_007C76A8.F104 := FA4.FD0;
      dep_007CED34;
    end;
  end;
end;
end.
