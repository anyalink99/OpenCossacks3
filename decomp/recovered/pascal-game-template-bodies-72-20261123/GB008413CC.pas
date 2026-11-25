unit GB008413CC;
interface
type
TStrm = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Integer): Integer; virtual;
end;
TL = class(TObject)
  procedure dep_008983A4(S: TStrm);
end;
TD008958C4 = class(TL) constructor dep_008958C4(AOwner: TObject); end; TD008958C4C = class of TD008958C4;
TV008413CC = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: TL;
  F20: AnsiString;
  F24: TL;
  F28: Byte;
  F29: Byte;
  F2C: TL;
  F30: TL;
  F34: TObject;
  F38: AnsiString;
  procedure dep_008394B8(S: TStrm);
  procedure sub_008413CC(S: TStrm);
end;
var dep_00894DBC: TD008958C4C;
function dep_00846A44(S: TStrm): AnsiString;
implementation
procedure TStrm.V0; begin end;
procedure TStrm.V1; begin end;
procedure TStrm.V2; begin end;
function TStrm.Read(var Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TL.dep_008983A4(S: TStrm); begin end;
constructor TD008958C4.dep_008958C4(AOwner: TObject); begin end;
procedure TV008413CC.dep_008394B8(S: TStrm); begin end;
function dep_00846A44(S: TStrm): AnsiString; begin Result := ''; end;
procedure TV008413CC.sub_008413CC(S: TStrm);
var B: Byte;
begin
  if S <> nil then begin
    dep_008394B8(S);
    S.Read(FC, 4);
    F10 := dep_00846A44(S);
    F14 := dep_00846A44(S);
    F18 := dep_00846A44(S);
    F1C.dep_008983A4(S);
    F20 := dep_00846A44(S);
    F24.dep_008983A4(S);
    S.Read(F28, 1);
    S.Read(F29, 1);
    if F2C <> nil then F2C.Free;
    F2C := nil;
    S.Read(B, 1);
    if B = 1 then begin
      F2C := dep_00894DBC.dep_008958C4(nil);
      F2C.dep_008983A4(S);
    end;
    if F30 <> nil then F30.Free;
    F30 := nil;
    S.Read(B, 1);
    if B = 1 then begin
      F30 := dep_00894DBC.dep_008958C4(nil);
      F30.dep_008983A4(S);
    end;
    if F34 <> nil then begin
      F34.Free;
      F34 := nil;
    end;
    F38 := dep_00846A44(S);
  end;
end;
end.
