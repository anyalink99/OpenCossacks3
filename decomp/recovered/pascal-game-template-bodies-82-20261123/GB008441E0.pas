unit GB008441E0;
interface
type
TI = class(TObject)
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TV = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract;
  procedure v0C(I: TI); virtual; abstract;
end;
TX = class(TObject)
  procedure dep_0084427C;
  function dep_00844234: TV;
  procedure sub_008441E0(P: TL);
end;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TX.dep_0084427C; begin end;
function TX.dep_00844234: TV; begin Result := nil; end;
procedure TX.sub_008441E0(P: TL);
var I: Integer; T: TV;
begin
  Self := Self;
  if P = nil then Exit;
  dep_0084427C;
  for I := 0 to P.FC - 1 do
    if P.dep_0089DF30(I) <> nil then begin
      T := dep_00844234;
      T.v0C(P.dep_0089DF30(I));
    end;
end;
end.
