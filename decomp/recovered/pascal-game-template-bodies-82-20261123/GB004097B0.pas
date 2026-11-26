unit GB004097B0;
{$G+}
interface
uses GC004097B0;
var
  dep_008FF870: Integer;
function dep_004092E0(A: Integer; B: Boolean; var C: Integer): Boolean;
procedure dep_0040842C(Ms: Integer); stdcall;
procedure sub_004097B0;
implementation
function dep_004092E0(A: Integer; B: Boolean; var C: Integer): Boolean; begin Result := False; end;
procedure dep_0040842C(Ms: Integer); stdcall; begin end;
procedure sub_004097B0;
begin
  if dep_008FD04D then
    while dep_004092E0(0, True, dep_008FF870) do begin
      dep_0040842C(0);
      if not dep_004092E0(0, True, dep_008FF870) then
        Break;
      dep_0040842C(1);
    end;
end;
end.
