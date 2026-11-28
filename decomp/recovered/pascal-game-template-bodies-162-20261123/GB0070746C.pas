unit GB0070746C;
interface
type
TItem = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Boolean;
  function dep_00892A9C(const S: string): Boolean;
  function dep_00892B44(const S: string; W: Word; B: Boolean): TObject;
end;
TList3 = class(TObject)
  function dep_0089339C: Integer;
  function dep_008933A4(I: Integer): TItem;
  function dep_008940FC(P: TObject): string;
end;
TG = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TList3;
end;
TC00894E68 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TObject;
  procedure dep_007075F4(M: TC00894E68; P: Integer; A, B, C: Boolean; Q: Integer);
  procedure sub_0070746C(A, B, C: Boolean);
end;
function dep_004C3FAC: Boolean;
function dep_004C3FB8: TG;
implementation
function TItem.dep_00892A9C(const S: string): Boolean; begin Result := False; end;
function TItem.dep_00892B44(const S: string; W: Word; B: Boolean): TObject; begin Result := nil; end;
function TList3.dep_0089339C: Integer; begin Result := 0; end;
function TList3.dep_008933A4(I: Integer): TItem; begin Result := nil; end;
function TList3.dep_008940FC(P: TObject): string; begin Result := ''; end;
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_0089917C(O: TObject); begin end;
procedure TX.dep_007075F4(M: TC00894E68; P: Integer; A, B, C: Boolean; Q: Integer); begin end;
function dep_004C3FAC: Boolean; begin Result := False; end;
function dep_004C3FB8: TG; begin Result := nil; end;
procedure TX.sub_0070746C(A, B, C: Boolean);
var I: Integer; O: TObject; M: TC00894E68;
begin
  if dep_004C3FAC then
    for I := 0 to dep_004C3FB8.F34.dep_0089339C - 1 do
      if not dep_004C3FB8.F34.dep_008933A4(I).F14 then
        if dep_004C3FB8.F34.dep_008933A4(I).dep_00892A9C(dep_004C3FB8.F34.dep_008940FC(FB0)) then begin
          O := dep_004C3FB8.F34.dep_008933A4(I).dep_00892B44(dep_004C3FB8.F34.dep_008940FC(FB0), $40, True);
          if O <> nil then
            try
              M := TC00894E68.dep_008986C0;
              M.dep_0089917C(O);
              dep_007075F4(M, 0, A, B, C, 0);
            finally
              M.Free;
              O.Free;
            end;
        end;
end;
end.
