// symbol=GB004F7554.sub_004F7554 keep=@Outer
unit GB004F7554;
interface
type
  TVec = record X, Y, Z: Single; end;
  PVec = ^TVec;
  TR4 = record P: Pointer; end;
  TVecArr = array[0..65535] of TVec;
  PVecArr = ^TVecArr;
  TX = class(TObject)
    function dep_004AA618(A: Integer): Integer;
    procedure dep_004AA664(A, B: Integer);
  end;
  TF10 = class(TObject)
    Pad0: array[0..$24-4-1] of Byte;
    F24: PVecArr;
    function dep_004A9C10(var P: TVec): Integer;
  end;
  TY = class(TObject)
    Pad0: array[0..$10-4-1] of Byte;
    F10: TF10;
  end;
var dep_008FC308: PVec;
procedure dep_004A23F8(var D: TVec; const S: TVec);
procedure Outer;
implementation
function TX.dep_004AA618(A: Integer): Integer; begin Result := 0; end;
procedure TX.dep_004AA664(A, B: Integer); begin end;
function TF10.dep_004A9C10(var P: TVec): Integer; begin Result := 0; end;
procedure dep_004A23F8(var D: TVec; const S: TVec); begin end;
procedure Outer;
var X: TX; Count: Integer; Y: TY;
  function sub_004F7554(A: Integer; B: PVec): Integer;
  var BA: Pointer absolute B;
  begin
    Result := X.dep_004AA618(A);
    if Result < Count then
    begin
      Result := Y.F10.dep_004A9C10(dep_008FC308^);
      X.dep_004AA664(A, Result);
    end;
    dep_004A23F8(Y.F10.F24^[Result], B^);
  end;
var V: TVec;
begin
  sub_004F7554(0, @V);
end;
end.
