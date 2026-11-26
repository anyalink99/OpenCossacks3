unit GB007C5594;
interface
type
TV3 = record X, Y, Z: Single; end;
T50 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  procedure dep_00890C7C(const V: TV3);
end;
TC8 = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Pointer;
  function dep_00846754(A: Pointer): Boolean;
end;
TP = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TV3;
  F18: Boolean;
  Pad1: array[0..$1C-$19-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
  Pad1: array[0..$A0-$54-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$C8-$A1-1] of Byte;
  FC8: TC8;
  procedure sub_007C5594(P: TP);
end;
function dep_0043A184(A, B: Single): Single;
implementation
procedure T50.dep_00890C7C(const V: TV3); begin end;
function TC8.dep_00846754(A: Pointer): Boolean; begin Result := False; end;
function dep_0043A184(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_007C5594(P: TP);
var K, S: Single;
begin
  Self := Self; Self := Self;
  if P = nil then Exit;
  with FC8 do
    if not dep_00846754(F40) then Exit;
  if not FA0 then Exit;
  F50.dep_00890C7C(P.FC);
  if P.F18 and (P.F1C <> P.F20) then begin
    S := dep_0043A184(P.F1C, P.F20);
    K := Abs(P.F1C - P.F20) * Random + S;
  end else
    K := P.F24;
  with F50 do begin
    F1C := F1C * K;
    F20 := F20 * K;
    F24 := F24 * K;
  end;
end;
end.
