unit GB004149F0;
interface
type
TJmp = packed record Op: Byte; Rel: Integer; end;
PJmp = ^TJmp;
function dep_00408454(Addr: Pointer; Size, NewProt: Cardinal; OldProt: PCardinal): LongBool; stdcall;
function dep_00408234: Cardinal; stdcall;
function dep_004081CC(H: Cardinal; Addr: Pointer; Size: Cardinal): LongBool; stdcall;
function dep_0040844C(Addr: Pointer; Size, NewProt: Cardinal; OldProt: PCardinal): LongBool; stdcall;
procedure sub_004149F0(P: Pointer; Target: Integer);
implementation
function dep_00408454(Addr: Pointer; Size, NewProt: Cardinal; OldProt: PCardinal): LongBool; stdcall; begin Result := False; end;
function dep_00408234: Cardinal; stdcall; begin Result := 0; end;
function dep_004081CC(H: Cardinal; Addr: Pointer; Size: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_0040844C(Addr: Pointer; Size, NewProt: Cardinal; OldProt: PCardinal): LongBool; stdcall; begin Result := False; end;
procedure sub_004149F0(P: Pointer; Target: Integer);
var Old: Cardinal;
begin
  if dep_00408454(P, 5, $40, @Old) then begin
    with PJmp(P)^ do begin
      Op := $E9;
      Rel := Target - Integer(P) - 5;
    end;
    dep_004081CC(dep_00408234, P, 5);
    dep_0040844C(P, 5, Old, @Old);
  end;
end;
end.
