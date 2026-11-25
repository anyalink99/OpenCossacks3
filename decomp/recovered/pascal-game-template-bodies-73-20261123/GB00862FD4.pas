unit GB00862FD4;
interface
type
TFS = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_0089847C(const Name: AnsiString): Boolean;
  function dep_008959F8(const Name: AnsiString): TR;
  function dep_00897A90(const Name, Def: AnsiString; P: Integer): AnsiString;
  procedure dep_008978C0(const Name: AnsiString; V: Pointer; P: Integer);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TR;
end;
TD008986C0C = class of TD008986C0;
TD00864914 = class(TObject)
  F4: Integer;
  F8, FC: AnsiString;
  F10: Word;
  F12: TFS;
  F14: AnsiString;
  F18: Boolean;
  Pad0: array[0..6] of Byte;
  F20: Pointer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  constructor dep_00864914;
  function dep_00864888: Boolean;
end;
TD00864914C = class of TD00864914;
T18 = class(TObject)
  procedure dep_00865F30(N: TR);
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
  Pad1: array[0..$28-$1C-1] of Byte;
  F28: Boolean;
  procedure dep_008628BC;
  procedure dep_00863A38(const S: AnsiString);
  procedure dep_00863B5C(Item: TD00864914);
  procedure sub_00862FD4(A: TObject);
end;
var
  dep_00894E68: TD008986C0C;
  dep_008625E4: TD00864914C;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TR.dep_0089847C(const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_008959F8(const Name: AnsiString): TR; begin Result := nil; end;
function TR.dep_00897A90(const Name, Def: AnsiString; P: Integer): AnsiString; begin end;
procedure TR.dep_008978C0(const Name: AnsiString; V: Pointer; P: Integer); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TR; begin Result := nil; end;
procedure TD00864914.V0; begin end;
procedure TD00864914.V1; begin end;
procedure TD00864914.V2; begin end;
procedure TD00864914.V3; begin end;
procedure TD00864914.V4; begin end;
procedure TD00864914.V5; begin end;
procedure TD00864914.V6; begin end;
procedure TD00864914.V7; begin end;
procedure TD00864914.V8; begin end;
procedure TD00864914.V9; begin end;
constructor TD00864914.dep_00864914; begin end;
function TD00864914.dep_00864888: Boolean; begin Result := False; end;
procedure T18.dep_00865F30(N: TR); begin end;
procedure TV.dep_008628BC; begin end;
procedure TV.dep_00863A38(const S: AnsiString); begin end;
procedure TV.dep_00863B5C(Item: TD00864914); begin end;
procedure TV.sub_00862FD4(A: TObject);
var I: Integer; S: AnsiString; X: TD008986C0; N: TR; Item: TD00864914;
begin
  X := dep_00894E68.dep_008986C0;
  X.dep_0089917C(A);
  dep_008628BC;
  S := '';
  if X.dep_0089909C > 0 then
    for I := 0 to X.dep_0089909C - 1 do begin
      N := X.dep_008990A4(I);
      if (X.dep_0089909C - 1 = I) and (N.dep_0089847C('Variables') or N.dep_0089847C('CurrentState')) then begin
        S := N.dep_00896BAC('CurrentState', '');
        F28 := N.dep_008967B4('SaveVariables', True);
        if F28 then F18.dep_00865F30(N.dep_008959F8('Variables'));
        dep_00863A38(S);
      end else begin
        Item := dep_008625E4.dep_00864914;
        dep_00863B5C(Item);
        Item.F8 := N.dep_00896BAC('Name', Item.F8);
        Item.FC := N.dep_00897A90('Description', Item.FC, 1);
        Item.F12 := [];
        if N.dep_008967B4('ScenarioRecord', False) then Include(Item.F12, e0);
        if N.dep_008967B4('LanClientRecord', False) then Include(Item.F12, e2);
        if N.dep_008967B4('LanServerRecord', False) then Include(Item.F12, e1);
        if N.dep_008967B4('LanClientExecute', False) then Include(Item.F12, e3);
        if N.dep_008967B4('UsedFile', False) then Include(Item.F12, e4);
        Item.F14 := N.dep_00896BAC('UsedFileName', '');
        if Item.dep_00864888 then Item.V9
        else N.dep_008978C0('Code', Item.F20, 1);
        Item.F18 := False;
      end;
    end;
  X.Destroy;
end;
end.
