unit GB004C37DC;
{$G+}
//keep ["TC0089C04C","TC00892324"]
interface
uses Classes, GC004C37DC;
type
TC0089C04C = class(TObject)
  constructor dep_0089CD54;
end;
TC00892324 = class(TObject)
  constructor dep_008933D8(const A, B: string);
end;
TX = class(TComponent)
public
  F30: TC00892324;
  F34: TC00892324;
  F38: TC0089C04C;
  F3C: string;
  procedure V30; virtual;
  constructor Create(AOwner: TComponent); override;
end;
var
  dep_008F4D2C: string;
  dep_008F4D30: string;
  dep_008F4D34: string;
  dep_008F4D38: string;
  dep_008F4D44: TX;
  dep_008F4D48: TX;
implementation
constructor TC0089C04C.dep_0089CD54; begin end;
constructor TC00892324.dep_008933D8(const A, B: string); begin end;
procedure TX.V30; begin end;
constructor TX.Create(AOwner: TComponent);
begin
  F3C := '';
  dep_008FF8AB := ',';
  dep_008F4D44 := Self;
  inherited Create(AOwner);
  if dep_008F4D48 <> nil then dep_008F4D48.V30;
  dep_008F4D48 := Self;
  F38 := TC0089C04C.dep_0089CD54;
  F30 := TC00892324.dep_008933D8(dep_008F4D34, dep_008F4D34 + '\' + dep_008F4D38);
  F34 := TC00892324.dep_008933D8(dep_008F4D2C, dep_008F4D2C + '\' + dep_008F4D30);
end;
end.
