unit GB00877D34;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TVec4;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00890F2C(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$E0-5] of Byte;
  FE0: TL;
  procedure sub_00877D34(var P: TVec4);
end;
procedure dep_004A2328(var V: TVec4);
procedure dep_004A3D14(const A: TVec4; var B: TVec4);
procedure dep_004A6DAC(var A: TVec4; const B: TVec4);
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00890F2C(I: Integer): TI; begin Result := nil; end;
procedure dep_004A2328(var V: TVec4); begin end;
procedure dep_004A3D14(const A: TVec4; var B: TVec4); begin end;
procedure dep_004A6DAC(var A: TVec4; const B: TVec4); begin end;
procedure TX.sub_00877D34(var P: TVec4);
var V: TVec4;
  I: Integer;
begin
  dep_004A2328(P);
  for I := 0 to FE0.dep_00425DDC - 1 do begin
    dep_004A3D14(FE0.dep_00890F2C(I).FC, V);
    dep_004A6DAC(P, V);
  end;
end;
end.
