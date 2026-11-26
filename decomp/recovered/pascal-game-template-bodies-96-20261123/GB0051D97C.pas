unit GB0051D97C;
//va=51D97C
//size=251
//sym=TX.sub_0051D97C
//keep=@TX.sub_0051D97C
//kc=TC0051CAB0
interface
type
TS = set of 0..31;
TR8 = record A, B: Integer; end;
TX = class;
TC0051CAB0 = class(TObject)
  constructor dep_0051D350(A: Pointer; G: TS; X: TX; B: Pointer; K: Byte; Z: Integer);
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  function dep_vm2C(const N: string; S: TS; const L: TR8): Integer; virtual; abstract;
end;
TX = class(TObject)
  F4: Pointer;
  F8, FC: Integer;
  F10: set of 0..7;
  function dep_00520328(A: Pointer): Pointer;
  function dep_005202F8: Pointer;
  function dep_0051FC68(A: Pointer): Pointer;
  procedure dep_005203C4(O: TC0051CAB0);
  procedure dep_005203B8(O: TC0051CAB0);
  function sub_0051D97C(A: Pointer; B: Pointer; K: Byte): TC0051CAB0;
end;
function dep_0040BE30(A: Pointer; B: Pointer): Boolean;
procedure dep_00407E5C(A, B: Integer; var L: TR8; C: TObject; D: Integer);
implementation
function dep_0040BE30(A: Pointer; B: Pointer): Boolean; begin Result := False; end;
procedure dep_00407E5C(A, B: Integer; var L: TR8; C: TObject; D: Integer); begin end;
constructor TC0051CAB0.dep_0051D350(A: Pointer; G: TS; X: TX; B: Pointer; K: Byte; Z: Integer); begin end;
function TX.dep_00520328(A: Pointer): Pointer; begin Result := nil; end;
function TX.dep_005202F8: Pointer; begin Result := nil; end;
function TX.dep_0051FC68(A: Pointer): Pointer; begin Result := nil; end;
procedure TX.dep_005203C4(O: TC0051CAB0); begin end;
procedure TX.dep_005203B8(O: TC0051CAB0); begin end;
function TX.sub_0051D97C(A: Pointer; B: Pointer; K: Byte): TC0051CAB0;
var O: TC0051CAB0; L: TR8;
begin
  Result := nil;
  if 2 in F10 then Exit;
  if (K = 1) and (B = nil) then Exit;
  if K = 3 then begin
    if dep_00520328(A) <> nil then Exit;
  end else if K = 4 then begin
    if dep_005202F8 <> nil then Exit;
    if not dep_0040BE30(A, F4) then Exit;
  end else if dep_0051FC68(A) <> nil then Exit;
  O := TC0051CAB0.dep_0051D350(A, [7, 11], Self, B, K, 0);
  dep_00407E5C(0, 0, L, Self, 0);
  if O.dep_vm2C('self', [3..5], L) = 0 then begin
    O.Free;
    Exit;
  end;
  if O <> nil then begin
    if K in [3..4] then dep_005203C4(O) else dep_005203B8(O);
    Result := O;
  end;
end;
end.
