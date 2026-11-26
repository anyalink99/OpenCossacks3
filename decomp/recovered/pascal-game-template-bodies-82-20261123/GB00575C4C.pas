unit GB00575C4C;
interface
type
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TP = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
end;
TZ = class(TObject)
  procedure dep_00574E0C(O: TObject);
end;
TX = class(TObject)
  procedure dep_00575C2C;
  function dep_00575C00: TZ;
  procedure sub_00575C4C(P: TP);
end;
implementation
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TP.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
procedure TZ.dep_00574E0C(O: TObject); begin end;
procedure TX.dep_00575C2C; begin end;
function TX.dep_00575C00: TZ; begin Result := nil; end;
procedure TX.sub_00575C4C(P: TP);
var N: TN; I: Integer; O: TObject;
begin
  dep_00575C2C;
  N := P.dep_008959F8('meshes');
  if N <> nil then
    for I := 0 to N.dep_008959B0 - 1 do begin
      O := N.dep_00895D5C(I);

      dep_00575C00.dep_00574E0C(O);
    end;
end;
end.
