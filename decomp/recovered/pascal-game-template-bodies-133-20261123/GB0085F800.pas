unit GB0085F800;
interface
type
TP2 = record X, Y: Single; end;
TV3 = record X, Y, Z: Single; end;
TP2Arr = array[0..$FFFFFF] of TP2;
PP2Arr = ^TP2Arr;
TPath = class(TObject)
  procedure dep_004A96C4;
  procedure dep_004A9C10(const V: TV3);
end;
TConv = class(TObject)
  procedure dep_007D9440(const A: TP2; var R: TV3);
end;
TX = class(TObject)
  F4: TConv;
  F8: Pointer;
  FC: Integer;
  F10: TP2;
  F18: TP2;
  Pad: array[$20..$33] of Byte;
  F34: PP2Arr;
  procedure sub_0085F800(P: TPath);
end;
implementation
procedure TPath.dep_004A96C4; begin end;
procedure TPath.dep_004A9C10(const V: TV3); begin end;
procedure TConv.dep_007D9440(const A: TP2; var R: TV3); begin end;
procedure TX.sub_0085F800(P: TPath);
var C, K: Byte; I: Integer; A, B: TV3;
  function dep_0085F740(I1, I2: Integer): Byte;
  begin
    Result := FC;
  end;
begin
  if P <> nil then if F8 <> nil then
  begin
    P.dep_004A96C4;
    F4.dep_007D9440(F10, B);
    P.dep_004A9C10(B);
    if FC > 2 then
    begin
      C := dep_0085F740(0, 1);
      for I := 1 to FC - 2 do
      begin
        K := dep_0085F740(I, I + 1);
        if K <> C then
        begin
          F4.dep_007D9440(F34^[I], A);
          P.dep_004A9C10(A);
          C := K;
        end;
      end;
    end;
    F4.dep_007D9440(F18, B);
    P.dep_004A9C10(B);
  end;
end;
end.
