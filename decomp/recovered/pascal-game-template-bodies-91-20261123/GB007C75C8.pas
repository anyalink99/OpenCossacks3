//SYM TX.sub_007C75C8
unit GB007C75C8;
{$G+}
interface
type
TG = class;
TOb = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_00567AB4: Boolean;
  procedure dep_00567A88(B: Boolean);
end;
TA0 = class(TObject)
  function dep_00567E34(P: Integer; var G: TG): TOb;
end;
T50 = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA0;
end;
TG = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: T50;
end;
{$A1}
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
TY = class(TObject)
  Pad0: array[0..$F4-$4-1] of Byte;
  FF4: Integer;
  Pad1: array[0..$104-$F8-1] of Byte;
  F104: Byte;
  Pad2: array[0..$124-$105-1] of Byte;
  F124: Integer;
  procedure dep_005526A4(V: Integer);
  procedure dep_005519E4(V: Integer);
end;
{$A8}
TX = class(TObject)
  Pad0: array[0..$A4-$4-1] of Byte;
  FA4: TA4;
  procedure dep_007C76B8(V: Integer);
  function dep_007C76A8: TY;
  procedure dep_007CED34;
  procedure sub_007C75C8(P: Integer);
end;
var dep_008FC414: ^TG;
implementation
function TOb.dep_00567AB4: Boolean; begin Result := False; end;
procedure TOb.dep_00567A88(B: Boolean); begin end;
function TA0.dep_00567E34(P: Integer; var G: TG): TOb; begin Result := nil; end;
procedure TA4.dep_00568820; begin end;
procedure TY.dep_005526A4(V: Integer); begin end;
procedure TY.dep_005519E4(V: Integer); begin end;
procedure TX.dep_007C76B8(V: Integer); begin end;
function TX.dep_007C76A8: TY; begin Result := nil; end;
procedure TX.dep_007CED34; begin end;
procedure TX.sub_007C75C8(P: Integer);
var O: TOb;
begin
  if dep_008FC414^.F50.FA0 <> nil then
  begin
    O := dep_008FC414^.F50.FA0.dep_00567E34(P, dep_008FC414^);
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
