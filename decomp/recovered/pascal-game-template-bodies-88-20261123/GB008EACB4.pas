unit GB008EACB4;
interface
type
TA = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TObject;
end;
PA = ^TA;
TX = class(TObject)
  procedure dep_008EB0B8;
  procedure dep_00478FCC;
  procedure sub_008EACB4;
end;
var dep_008FC6AC: PA;
procedure dep_0043DC3C(H: Integer; Op, F, P, D: PChar; S: Integer); stdcall;
procedure dep_00891628(T: Integer);
implementation
procedure TX.dep_008EB0B8; begin end;
procedure TX.dep_00478FCC; begin end;
procedure dep_0043DC3C(H: Integer; Op, F, P, D: PChar; S: Integer); stdcall; begin end;
procedure dep_00891628(T: Integer); begin end;
procedure TX.sub_008EACB4;
begin
  dep_008EB0B8;
  if Self = dep_008FC6AC^.F44 then begin
    dep_0043DC3C(0, 'open', 'cossacks.exe', nil, nil, 1);
    dep_00891628(1000);
  end;
  dep_00478FCC;
end;
end.
