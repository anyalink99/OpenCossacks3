unit GB0083A014;
interface
type
TR = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
  procedure dep_008970B0(const N: AnsiString; V: Integer);
  procedure dep_008960F4(O: TObject; const N: AnsiString; D: Integer);
end;
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual;
  procedure V11(P: Pointer); virtual;
end;
TD00404544C = class of TD00404544;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Pointer;
  F14: TObject;
  F18: Integer;
  function dep_008394E8(P: TR): Boolean;
  function sub_0083A014(P: TR): Boolean;
end;
var dep_004229D8: TD00404544C;
implementation
procedure TR.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TR.dep_008970B0(const N: AnsiString; V: Integer); begin end;
procedure TR.dep_008960F4(O: TObject; const N: AnsiString; D: Integer); begin end;
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.V0; begin end; procedure TD00404544.V1; begin end; procedure TD00404544.V2; begin end;
procedure TD00404544.V3; begin end; procedure TD00404544.V4; begin end; procedure TD00404544.V5; begin end;
procedure TD00404544.V6; begin end; procedure TD00404544.V7; begin end; procedure TD00404544.V8; begin end;
procedure TD00404544.V9; begin end; procedure TD00404544.V10; begin end;
procedure TD00404544.V11(P: Pointer); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.sub_0083A014(P: TR): Boolean;
var L: TD00404544;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00895F6C(FC, 'CategorieName');
    P.dep_008970B0('StringTag', F18);
    L := dep_004229D8.dep_00404544;
    L.V11(F10);
    P.dep_008960F4(L, 'Description', 0);
    L.Destroy;
    P.dep_008960F4(F14, 'Classification', 0);
    Result := False;
  end;
end;
end.