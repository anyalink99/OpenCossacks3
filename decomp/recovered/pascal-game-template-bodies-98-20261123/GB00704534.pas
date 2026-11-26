unit GB00704534;
interface
type TBig = record D: array[0..$90] of Integer; end;
TPB = procedure(R: TBig); cdecl;
TP0 = procedure; cdecl;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..6] of Byte;
  F38: TBig;
  procedure dep_0070444C;
  procedure dep_00704778;
  procedure sub_00704534;
end;
var dep_008FBB6C: ^Integer; dep_008FBEFC: ^Integer;
function dep_006F415C: Boolean;
function dep_008CEBEC(const S: AnsiString): AnsiString;

implementation
procedure TX.dep_0070444C; begin end;
procedure TX.dep_00704778; begin end;
function dep_006F415C: Boolean; begin Result := False; end;
function dep_008CEBEC(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.sub_00704534;
var SA: Pointer absolute Self;
begin
  try
    if dep_006F415C and (dep_008FBB6C^ <> 0) and (dep_008FBEFC^ <> 0) then
    begin
      if F30 then
      begin
        TPB(dep_008FBEFC^ + 0)(F38);
        F30 := False;
      end;
      TP0(dep_008FBB6C^ + 0);
      dep_0070444C;
    end;
  except
    dep_00704778;
    dep_008CEBEC('[Steamwrap - Error] UpdateCallbacks');
  end;
end;
end.
