unit GB004094A0;
interface
type
TV004094A0 = class(TObject) procedure sub_004094A0(A: Integer); end;
var dep_008FF89E: Byte;
var dep_008FD680: Byte;
procedure dep_00408C74(P0: Integer; P1: TObject; P2: Integer; P3: Integer); stdcall;
implementation
procedure dep_00408C74(P0: Integer; P1: TObject; P2: Integer; P3: Integer); stdcall;
begin end;
procedure TV004094A0.sub_004094A0(A: Integer);
begin
  if dep_008FF89E <> 0 then Exit;
  if dep_008FD680 <> 0 then Exit;
  dep_008FF89E := 1;
  dep_00408C74(0, Self, A, 139280);
  dep_008FF89E := 0;
end;
end.
