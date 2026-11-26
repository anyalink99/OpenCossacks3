unit GB0088F5C0;
interface
type
TM = record A: array[0..15] of Single; end;
PM = ^TM;
TX = class(TObject)
  F4: array[0..15] of TM;
  procedure sub_0088F5C0(K: Integer; P: PM);
end;
function dep_004A389C(const A, B: TM): Boolean;
procedure dep_004AFD64(K, M: Integer; P: PM); stdcall;
procedure dep_004A229C(var A: TM; const B: TM);
implementation
function dep_004A389C(const A, B: TM): Boolean; begin Result := False; end;
procedure dep_004AFD64(K, M: Integer; P: PM); stdcall; begin end;
procedure dep_004A229C(var A: TM; const B: TM); begin end;
procedure TX.sub_0088F5C0(K: Integer; P: PM);
var I: Integer;
begin
  I := K - $404;
  if not dep_004A389C(F4[I], P^) then begin
    dep_004AFD64(K, $1600, P);
    dep_004A229C(F4[I], P^);
  end;
end;
end.
