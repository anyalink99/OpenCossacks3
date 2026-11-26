unit GB004C15BC;
interface
type
TGLF = function(A: Cardinal): Integer; stdcall;
PGLF = PInteger;
var dep_008FBC04: PGLF;
procedure dep_004C15B8(const S: string);
procedure sub_004C15BC;
implementation
procedure dep_004C15B8(const S: string); begin end;
procedure sub_004C15BC;
begin
  case TGLF(dep_008FBC04^ + 0)($8D40) of
    $8CD5: Exit;
    $8CD6: dep_004C15B8('Incomplete attachment');
    $8CD7: dep_004C15B8('Missing attachment');
    $8CD8: dep_004C15B8('Duplicate attachment');
    $8CD9: dep_004C15B8('Incomplete dimensions');
    $8CDA: dep_004C15B8('Incomplete formats');
    $8CDB: dep_004C15B8('Incomplete draw buffer');
    $8CDC: dep_004C15B8('Incomplete read buffer');
    $8D56: dep_004C15B8('Incomplete multisample buffer');
    $8CDD: dep_004C15B8('Framebuffer unsupported');
  else
    dep_004C15B8('Framebuffer object status is invalid');
  end;
end;
end.
