unit GB004CA8F4;
interface
type
TQ = record A, B, C, D: Single; end;
PQ = ^TQ;
TX = class(TObject)
  function dep_004CA480: PQ;
  function dep_004CA7DC: Single;
  function sub_004CA8F4(A, B: Pointer; C, D: PQ): Boolean;
end;
procedure dep_004A229C(var D: TQ; const S: TQ);
function dep_004A76EC(A, B: Pointer; const R: TQ; S: Single; var X, Y: TQ): Integer;
procedure dep_004A264C(var V: TQ; const W: TQ);
procedure dep_004A3418(var V: TQ);
implementation
function TX.dep_004CA480: PQ; begin Result := nil; end;
function TX.dep_004CA7DC: Single; begin Result := 0; end;
procedure dep_004A229C(var D: TQ; const S: TQ); begin end;
function dep_004A76EC(A, B: Pointer; const R: TQ; S: Single; var X, Y: TQ): Integer; begin Result := 0; end;
procedure dep_004A264C(var V: TQ; const W: TQ); begin end;
procedure dep_004A3418(var V: TQ); begin end;
function TX.sub_004CA8F4(A, B: Pointer; C, D: PQ): Boolean;
var L1, L2, L3: TQ;
begin
  dep_004A229C(L3, dep_004CA480^);
  if dep_004A76EC(A, B, L3, dep_004CA7DC, L1, L2) > 0 then begin
    Result := True;
    if C <> nil then dep_004A229C(C^, L1);
    if D <> nil then begin
      dep_004A264C(L1, L3);
      dep_004A3418(L1);
      dep_004A229C(D^, L1);
    end;
  end else
    Result := False;
end;
end.
