unit GB008EB0B8;
interface
type
TC00487898 = class(TObject) end;
TW008EB0B8_I = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TObject;
end;
TW008EB0B8_L = class(TObject)
  function dep_00452C64: Integer;
  function dep_00452C4C(I: Integer): TW008EB0B8_I;
end;
TW008EB0B8_A = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Boolean;
  procedure dep_008E8034(P: Integer);
  procedure dep_008E7EE0(P, Q: Integer);
end;
TW008EB0B8_B = class(TObject)
  procedure dep_008D280C(const S: AnsiString);
end;
TV008EB0B8 = class(TObject)
  Pad0: array[0..811] of Byte;
  F330: TW008EB0B8_L;
  Pad1: array[0..51] of Byte;
  F368: TW008EB0B8_A;
  F36C: TW008EB0B8_B;
  F370: Boolean;
  procedure dep_008EC080(P: TObject);
  procedure sub_008EB0B8;
end;
function dep_00891EE0: AnsiString;
implementation
function dep_00891EE0: AnsiString;
begin Result := ''; end;
function TW008EB0B8_L.dep_00452C64: Integer;
begin Result := 0; end;
function TW008EB0B8_L.dep_00452C4C(I: Integer): TW008EB0B8_I;
begin Result := nil; end;
procedure TW008EB0B8_A.dep_008E8034(P: Integer);
begin end;
procedure TW008EB0B8_A.dep_008E7EE0(P, Q: Integer);
begin end;
procedure TW008EB0B8_B.dep_008D280C(const S: AnsiString);
begin end;
procedure TV008EB0B8.dep_008EC080(P: TObject);
begin end;
procedure TV008EB0B8.sub_008EB0B8;
var S: AnsiString; I: Integer; O: TObject;
begin
  if F368.FC then
    S := 'hardware.info'
  else
    S := dep_00891EE0 + 'hardware.info';
  F36C.dep_008D280C(S);
  for I := F330.dep_00452C64 - 1 downto 0 do begin
    if (F330.dep_00452C4C(I).FC <> nil) and (F330.dep_00452C4C(I).FC is TC00487898) then
      O := F330.dep_00452C4C(I).FC
    else
      O := F330.dep_00452C4C(I);
    dep_008EC080(O);
  end;
  F368.dep_008E8034(0);
  F368.dep_008E7EE0(0, 0);
  F370 := False;
end;
end.
