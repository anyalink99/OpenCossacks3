unit GB004A1D44;
//keep ["TC004A0714"]
interface
type
TC004A0714 = class(TObject)
  procedure dep_004A1174(const S: AnsiString; A: Integer);
  procedure dep_004A0F60(A: Integer; B: Integer; C: Integer);
  procedure dep_004A07EC(P: Pointer);
end;
TP004A1D44 = class(TObject)
  function V0: Integer; virtual;
  destructor Destroy; override;
end;
TOSWZipWriter = class(TP004A1D44)
  F4: Integer;
  Pad0: array[0..$14-9] of Byte;
  F14: Pointer;
  destructor Destroy; override;
end;
function dep_0040D1C0(P: Pointer): AnsiString;
implementation
procedure TC004A0714.dep_004A1174(const S: AnsiString; A: Integer); begin end;
procedure TC004A0714.dep_004A0F60(A: Integer; B: Integer; C: Integer); begin end;
procedure TC004A0714.dep_004A07EC(P: Pointer); begin end;
function TP004A1D44.V0: Integer; begin Result := 0; end;
destructor TP004A1D44.Destroy; begin end;
function dep_0040D1C0(P: Pointer): AnsiString; begin end;
destructor TOSWZipWriter.Destroy;
var L: TC004A0714;
begin
  if F14 <> nil then begin
    L := TC004A0714.Create;
    L.dep_004A1174(dep_0040D1C0(F14), 0);
    L.dep_004A0F60(0, F4, V0);
    L.dep_004A07EC(F14);
    L.Free;
  end;
  inherited Destroy;
end;
end.
