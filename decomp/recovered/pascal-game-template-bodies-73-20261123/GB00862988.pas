unit GB00862988;
interface
type
TS = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TO1 = class(TObject)
  F4: Integer;
  F8, FC: AnsiString;
  Pad0: array[0..1] of Byte;
  F12: TS;
  Pad1: array[0..0] of Byte;
  F14: AnsiString;
  F18: Boolean;
  Pad2: array[0..$20-$19-1] of Byte;
  F20: Integer;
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
TO1C = class of TO1;
TLst = class;
TE = class(TObject)
  function dep_008959F8(const N: AnsiString): TLst;
  function dep_0089847C(const N: AnsiString): Boolean;
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_00897A90(const N: AnsiString; const D: AnsiString; B: Boolean): AnsiString;
  function dep_008967B4(const N: AnsiString; B: Boolean): Boolean;
  procedure dep_008978C0(const N: AnsiString; V: Integer; B: Boolean);
end;
TLst = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TE;
end;
TF18 = class(TObject)
  procedure dep_00865F30(L: TLst);
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
  procedure dep_008628BC;
  procedure dep_00863A38(const S: AnsiString);
  procedure dep_00863B5C(O: TO1);
  procedure sub_00862988(N: TE; B: Boolean);
end;
var dep_008625E4: TO1C;
implementation
procedure TO1.V0; begin end;
procedure TO1.V1; begin end;
procedure TO1.V2; begin end;
procedure TO1.V3; begin end;
procedure TO1.V4; begin end;
procedure TO1.V5; begin end;
procedure TO1.V6; begin end;
procedure TO1.V7; begin end;
procedure TO1.V8; begin end;
procedure TO1.V9; begin end;
constructor TO1.dep_00864914; begin end;
function TO1.dep_00864888: Boolean; begin Result := False; end;
function TE.dep_008959F8(const N: AnsiString): TLst; begin Result := nil; end;
function TE.dep_0089847C(const N: AnsiString): Boolean; begin Result := False; end;
function TE.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TE.dep_00897A90(const N: AnsiString; const D: AnsiString; B: Boolean): AnsiString; begin end;
function TE.dep_008967B4(const N: AnsiString; B: Boolean): Boolean; begin Result := False; end;
procedure TE.dep_008978C0(const N: AnsiString; V: Integer; B: Boolean); begin end;
function TLst.dep_008959B0: Integer; begin Result := 0; end;
function TLst.dep_00895D5C(I: Integer): TE; begin Result := nil; end;
procedure TF18.dep_00865F30(L: TLst); begin end;
procedure TV.dep_008628BC; begin end;
procedure TV.dep_00863A38(const S: AnsiString); begin end;
procedure TV.dep_00863B5C(O: TO1); begin end;
procedure TV.sub_00862988(N: TE; B: Boolean);
var I: Integer; S: AnsiString; L: TLst; O: TO1;
begin
  if not B then dep_008628BC;
  L := N.dep_008959F8('States');
  if (L <> nil) and (L.dep_008959B0 > 0) then
    for I := 0 to L.dep_008959B0 - 1 do begin
      N := L.dep_00895D5C(I);
      if (L.dep_008959B0 - 1 = I) and (N.dep_0089847C('Variables') or N.dep_0089847C('CurrentState')) then begin
        S := N.dep_00896BAC('CurrentState', '');
        F18.dep_00865F30(N.dep_008959F8('Variables'));
        dep_00863A38(S);
      end else begin
        O := dep_008625E4.dep_00864914;
        dep_00863B5C(O);
        O.F8 := N.dep_00896BAC('Name', '');
        O.FC := N.dep_00897A90('Description', O.FC, True);
        O.F12 := [];
        if N.dep_008967B4('ScenarioRecord', False) then Include(O.F12, e0);
        if N.dep_008967B4('LanClientRecord', False) then Include(O.F12, e2);
        if N.dep_008967B4('LanServerRecord', False) then Include(O.F12, e1);
        if N.dep_008967B4('LanClientExecute', False) then Include(O.F12, e3);
        if N.dep_008967B4('UsedFile', False) then Include(O.F12, e4);
        O.F14 := N.dep_00896BAC('UsedFileName', '');
        if O.dep_00864888 then O.V9 else N.dep_008978C0('Code', O.F20, True);
        O.F18 := False;
      end;
    end;
end;
end.
