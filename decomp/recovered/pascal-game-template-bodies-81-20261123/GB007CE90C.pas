unit GB007CE90C;
//SYM TX.sub_007CE90C
interface
type
TH = class(TObject) Pad0: array[0..$68-5] of Byte; F68: Single; end;
TOb = class(TObject) Pad0: array[0..3] of Byte; F8: TH; end;
TK = class(TObject) function dep_00545E0C(O: TOb; Q: Integer; A, B: Single; C: TObject; D: Pointer): Integer; end;
TW = class(TObject) Pad0: array[0..$1A4-5] of Byte; F1A4: TK; end;
TF = class(TObject) Pad0: array[0..$58-5] of Byte; F58: Integer; end;
TX = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TF;
  procedure dep_007CE98C;
  function dep_007CCF9C: Integer;
  function dep_007C749C: Integer;
  function dep_007C76A8: Integer;
  function sub_007CE90C: Integer;
end;
var
  dep_008FC414: ^Integer;
function dep_00565DBC(A, B, C: Integer): TOb;
function dep_00710238(A: Integer): TW;
procedure dep_00825E34;
implementation
function TK.dep_00545E0C(O: TOb; Q: Integer; A, B: Single; C: TObject; D: Pointer): Integer; begin Result := 0; end;
procedure TX.dep_007CE98C; begin end;
function TX.dep_007CCF9C: Integer; begin Result := 0; end;
function TX.dep_007C749C: Integer; begin Result := 0; end;
function TX.dep_007C76A8: Integer; begin Result := 0; end;
function dep_00565DBC(A, B, C: Integer): TOb; begin Result := nil; end;
function dep_00710238(A: Integer): TW; begin Result := nil; end;
procedure dep_00825E34; begin end;
function TX.sub_007CE90C: Integer;
var O: TOb;
begin
  dep_007CE98C;
  O := dep_00565DBC(dep_007C76A8, dep_007C749C, dep_007CCF9C);
  if O <> nil then
    F98.F58 := dep_00710238(dep_008FC414^).F1A4.dep_00545E0C(O, 0, O.F8.F68, O.F8.F68,
      dep_00710238(dep_008FC414^), @dep_00825E34);
  Result := F98.F58;
end;
end.
