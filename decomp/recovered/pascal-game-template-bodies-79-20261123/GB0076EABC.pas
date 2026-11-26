unit GB0076EABC;
interface
type
{$A1}
TC = class(TObject)
  procedure dep_00863FD0(const N, V: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-$4-1] of Byte;
  F2C0: TC;
  Pad1: array[0..$324-$2C4-1] of Byte;
  F324: Pointer;
  procedure dep_00770E7C(B: Byte; P: Integer);
  procedure dep_007701C0;
  procedure dep_00770EB4;
  procedure sub_0076EABC(var Key: Word);
end;
{$A8}
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TC.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TX.dep_00770E7C(B: Byte; P: Integer); begin end;
procedure TX.dep_007701C0; begin end;
procedure TX.dep_00770EB4; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TX.sub_0076EABC(var Key: Word);
begin
  if (F324 <> nil) and (F2C0 <> nil) then
  begin
    dep_00770E7C(8, 0);
    F2C0.dep_00863FD0('ElementHandle', '0');
    F2C0.dep_00863FD0('tag', dep_0040C758(Key));
    F2C0.dep_00863FD0('Status', 'key');
    F2C0.dep_00863FD0('Press', 'u');
    dep_007701C0;
    dep_00770EB4;
  end;
end;
end.
