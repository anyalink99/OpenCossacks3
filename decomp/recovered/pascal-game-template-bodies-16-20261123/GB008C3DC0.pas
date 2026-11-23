unit GB008C3DC0;
interface
type
TV008C3DC0 = class(TObject) procedure sub_008C3DC0; end;
var dep_009059C0: Integer;
var dep_009059BC: Integer;
procedure dep_0089E038(P0: Integer; P1: Integer);
procedure dep_0089E1B4(P0: Integer);
implementation
procedure dep_0089E038(P0: Integer; P1: Integer);
begin end;
procedure dep_0089E1B4(P0: Integer);
begin end;
procedure TV008C3DC0.sub_008C3DC0;
begin
  if Pointer(dep_009059C0) = nil then Exit;
  if dep_009059BC <> 0 then begin
dep_0089E038(dep_009059C0, dep_009059BC);
end;
  dep_0089E1B4(dep_009059C0);
  dep_009059C0 := 0;
end;
end.
