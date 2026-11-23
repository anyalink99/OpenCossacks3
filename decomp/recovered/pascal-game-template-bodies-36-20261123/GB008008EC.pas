unit GB008008EC;
interface
type
TW008008EC_0 = class;
TW008008EC_1 = class;
TV008008EC = class;
TW008008EC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW008008EC_1 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Integer;
  Pad1: array[0..23] of Byte;
  FCC: Integer;
end;
TV008008EC = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW008008EC_1;
  function sub_008008EC(A: TW008008EC_0): Integer;
end;
implementation
function TW008008EC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV008008EC.sub_008008EC(A: TW008008EC_0): Integer;
begin
  if A.dep_0040BE30('Sun') then begin
Result := F14.FCC;
Exit;
end;
  if A.dep_0040BE30('Slices') then begin
Result := F14.FB0;
end else begin
Result := 0;
end;
end;
end.
