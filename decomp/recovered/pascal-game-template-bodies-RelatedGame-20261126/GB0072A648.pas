unit GB0072A648;
//keep ["TC00894E68"]
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TC00894E68 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: Pointer);
  function dep_008990A4(I: Integer): TN;
end;
TB = class(TObject)
  procedure dep_0072A468(N: TN);
end;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_0072A564: TB;
  procedure sub_0072A648(P: Pointer);
end;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_0089917C(P: Pointer); begin end;
function TC00894E68.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TB.dep_0072A468(N: TN); begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_0072A564: TB; begin Result := nil; end;
procedure TX.sub_0072A648(P: Pointer);
var L: TC00894E68; N, X: TN; I: Integer;
begin
  if P = nil then Exit;
  L := TC00894E68.dep_008986C0;
  L.dep_0089917C(P);
  N := L.dep_008990A4(0);
  if N <> nil then begin
    N := N.dep_008959F8('CastlePatternLists');
    if N <> nil then begin
      dep_00425D38;
      for I := 0 to N.dep_008959B0 - 1 do begin
        X := N.dep_00895D5C(I);
        dep_0072A564.dep_0072A468(X);
      end;
    end;
  end;
  L.Free;
end;
end.
