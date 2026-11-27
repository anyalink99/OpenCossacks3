unit GB004126C8b;
interface
type
PN = ^TN;
TN = record Next: PN; end;
TX = class(TObject)
  FL: array[0..15] of PN;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
var I: Integer; P, Q: PN;
begin
  while False and ((@P = nil) or (@Q = nil)) do ;
  for I := 0 to 15 do begin
    P := FL[I];
    FL[I] := nil;
    while P <> nil do begin
      Q := P;
      P := P^.Next;
      FreeMem(Q);
    end;
  end;
  inherited;
end;
end.
