unit GB004C0A8C;
interface
uses SysUtils;
type
  TC004BF91C = class(Exception) end;
  TL = class
    F4: Integer;
    F8: Integer;
    procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
    constructor Create; virtual;
    procedure dep_004C0694;
    procedure dep_004C06A4;
    procedure dep_004C09A8(B: Integer);
    function dep_004C09D4: Boolean;
    function dep_004C093C: string;
  end;
  TLClass = class of TL;
  TS = class
    procedure dep_004C0EA0(L: TL);
    procedure Run(A: TLClass; B: Integer; C: Boolean);
  end;
procedure dep_004B0304;
implementation
procedure dep_004B0304; begin end;
procedure TL.V0; begin end; procedure TL.V1; begin end; procedure TL.V2; begin end;
constructor TL.Create; begin end;
procedure TL.dep_004C0694; begin end;
procedure TL.dep_004C06A4; begin end;
procedure TL.dep_004C09A8(B: Integer); begin end;
function TL.dep_004C09D4: Boolean; begin Result := False; end;
function TL.dep_004C093C: string; begin end;
procedure TS.dep_004C0EA0(L: TL); begin end;
procedure TS.Run(A: TLClass; B: Integer; C: Boolean);
var L: TL;
begin
  L := A.Create;
  L.dep_004C0694;
  try
    if L.F8 = 0 then
      raise TC004BF91C.Create('Couldn''t allocate ' + A.ClassName);
    L.dep_004C09A8(B);
    if not L.dep_004C09D4 or (C and (Pos('warning', LowerCase(L.dep_004C093C)) > 0)) then
      raise TC004BF91C.Create(L.ClassName + ': ' + L.dep_004C093C);
    dep_004C0EA0(L);
  finally
    L.dep_004C06A4;
    L.Free;
  end;
  dep_004B0304;
end;
end.
