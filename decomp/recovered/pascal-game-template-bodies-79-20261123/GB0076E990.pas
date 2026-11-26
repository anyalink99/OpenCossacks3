unit GB0076E990;
interface
type
TE = class(TObject)
  procedure dep_00863FD0(const A, B: AnsiString);
end;
TV = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TE;
  Pad1: array[0..$324-$2C4-1] of Byte;
  F324: Integer;
  procedure dep_00770E7C(B: Byte; C: Integer);
  procedure dep_007701C0;
  procedure dep_00770EB4;
  procedure sub_0076E990(var K: Word);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TE.dep_00863FD0(const A, B: AnsiString); begin end;
procedure TV.dep_00770E7C(B: Byte; C: Integer); begin end;
procedure TV.dep_007701C0; begin end;
procedure TV.dep_00770EB4; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TV.sub_0076E990(var K: Word);
begin
  if (F324 <> 0) and (F2C0 <> nil) then begin
    dep_00770E7C(9, 0);
    F2C0.dep_00863FD0('ElementHandle', '0');
    F2C0.dep_00863FD0('tag', dep_0040C758(K));
    F2C0.dep_00863FD0('Status', 'key');
    F2C0.dep_00863FD0('Press', 'r');
    dep_007701C0;
    dep_00770EB4;
  end;
end;
end.
