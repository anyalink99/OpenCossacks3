unit GB008C9268;
interface
type
TW008C9268_0 = class;
TV008C9268 = class;
TW008C9268_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TV008C9268 = class(TObject)
  Pad0: array[0..1279] of Byte;
  F504: TW008C9268_0;
  procedure sub_008C9268;
end;
procedure dep_008C0D6C;
function dep_008C0D48: Integer;
procedure dep_008C0D88(P0: Integer; P1: Integer);
procedure dep_00479174(P0: Integer);
implementation
procedure dep_008C0D6C;
begin end;
function dep_008C0D48: Integer;
begin Result := 0; end;
procedure dep_008C0D88(P0: Integer; P1: Integer);
begin end;
procedure dep_00479174(P0: Integer);
begin end;
procedure TV008C9268.sub_008C9268;
begin
  dep_008C0D6C;
  dep_008C0D88(dep_008C0D48, F504.F1C);
  dep_00479174(dep_008C0D48);
end;
end.
