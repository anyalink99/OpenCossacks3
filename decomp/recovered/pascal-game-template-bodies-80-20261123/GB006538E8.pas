//6538E8 168 _Unit388.sub_006538E8 sub_006538E8
unit GB006538E8;
interface
type
TV = class(TObject)
  procedure v00; virtual;   procedure v04; virtual;   procedure v08; virtual;   procedure v0C; virtual;
  procedure v10; virtual;   function v14: Integer; virtual;
end;
TE = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: Boolean;
  Pad1: array[0..$1C-$19-1] of Byte;
  F1C, F20, F24, F28: TV;
end;
T24 = class(TObject)
  function dep_0083F060(I: Integer): TE;
end;
TC8 = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: T24;
  function dep_00846754(P: T24): Boolean;
end;
TOb = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: TC8;
  function dep_007C7CD4: Integer;
  function dep_007C749C: Integer;
end;
TR = class(TObject) end;
function dep_00705944: TR;
function dep_00706090(R: TR; N: Integer): TOb;
function sub_006538E8(R1, R2, R3: Integer; K, N: Integer): Integer;
implementation
procedure TV.v00; begin end; procedure TV.v04; begin end; procedure TV.v08; begin end;
procedure TV.v0C; begin end; procedure TV.v10; begin end; function TV.v14: Integer; begin Result := 0; end;
function T24.dep_0083F060(I: Integer): TE; begin Result := nil; end;
function TC8.dep_00846754(P: T24): Boolean; begin Result := False; end;
function TOb.dep_007C7CD4: Integer; begin Result := 0; end;
function TOb.dep_007C749C: Integer; begin Result := 0; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_00706090(R: TR; N: Integer): TOb; begin Result := nil; end;
function sub_006538E8(R1, R2, R3: Integer; K, N: Integer): Integer;
var O: TOb; E: TE;
begin
  Result := 0; Result := Result;
  O := dep_00706090(dep_00705944, N);
  if (O <> nil) and O.FC8.dep_00846754(O.FC8.F24) and (O.dep_007C7CD4 >= 0) then
  begin
    E := O.FC8.F24.dep_0083F060(O.dep_007C749C);
    if (E <> nil) and E.F18 then
      case K of
        0: Result := E.F1C.v14;
        1: Result := E.F20.v14;
        2: Result := E.F24.v14;
        3: Result := E.F28.v14;
      end;
  end;
end;
end.
