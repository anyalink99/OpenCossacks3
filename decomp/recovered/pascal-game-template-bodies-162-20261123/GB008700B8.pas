unit GB008700B8;
interface
type
TE = class(TObject)
  function dep_00896BAC(const N: string; D: Integer): string;
end;
TN = class(TObject)
  procedure dep_0086EB98(const S: string);
end;
TD = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(P: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TE;
end;
TDC = class of TD;
TX = class(TObject)
  F4: Integer;
  F8: string;
  procedure dep_00870054;
  function dep_00870020(const S: string): TN;
  procedure sub_008700B8(P: TObject);
end;
function dep_00846924(P: TObject): string;
var dep_00894E68: TDC;
implementation
function TE.dep_00896BAC(const N: string; D: Integer): string; begin end;
procedure TN.dep_0086EB98(const S: string); begin end;
constructor TD.dep_008986C0; begin end;
procedure TD.dep_008990CC(P: TObject); begin end;
function TD.dep_0089909C: Integer; begin Result := 0; end;
function TD.dep_008990A4(I: Integer): TE; begin Result := nil; end;
procedure TX.dep_00870054; begin end;
function TX.dep_00870020(const S: string): TN; begin Result := nil; end;
function dep_00846924(P: TObject): string; begin end;
procedure TX.sub_008700B8(P: TObject);
var L: TD; I: Integer; E: TE;
begin
  L := dep_00894E68.dep_008986C0;
  try
    dep_00870054;
    F8 := dep_00846924(P);
    L.dep_008990CC(P);
    for I := 0 to L.dep_0089909C - 1 do begin
      E := L.dep_008990A4(I);
      with dep_00870020(E.dep_00896BAC('Name', 0)) do
        dep_0086EB98(E.dep_00896BAC('FileName', 0));
    end;
  finally
    L.Free;
  end;
end;
end.
