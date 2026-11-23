unit GB008C55F0;
interface
type
TW008C55F0_0 = class;
TV008C55F0 = class;
TW008C55F0_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
TV008C55F0 = class(TObject)
  Pad0: array[0..1279] of Byte;
  F504: TW008C55F0_0;
  procedure sub_008C55F0;
end;
procedure dep_0089F2E0;
function dep_0089F2BC: Integer;
procedure dep_0089F2FC(P0: Integer; P1: Integer);
procedure dep_00479174(P0: Integer);
implementation
procedure dep_0089F2E0;
begin end;
function dep_0089F2BC: Integer;
begin Result := 0; end;
procedure dep_0089F2FC(P0: Integer; P1: Integer);
begin end;
procedure dep_00479174(P0: Integer);
begin end;
procedure TV008C55F0.sub_008C55F0;
begin
  dep_0089F2E0;
  dep_0089F2FC(dep_0089F2BC, F504.F18);
  dep_00479174(dep_0089F2BC);
end;
end.
