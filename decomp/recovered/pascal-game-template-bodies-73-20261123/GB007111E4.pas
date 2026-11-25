unit GB007111E4;
interface
type
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TObject);
  function dep_008990A4(I: Integer): TR;
end;
TD008986C0C = class of TD008986C0;
T6C = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: AnsiString;
end;
T70 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
end;
T50 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: AnsiString;
  procedure dep_00750C1C(const S: AnsiString);
end;
T190 = class(TObject)
  function dep_0073791C(const S: AnsiString): Boolean;
  procedure dep_00737548(const S: AnsiString);
end;
TV = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38, F3C: AnsiString;
  Pad1: array[0..$50-$40-1] of Byte;
  F50: T50;
  Pad2: array[0..$6C-$54-1] of Byte;
  F6C: T6C;
  F70: T70;
  Pad3: array[0..$190-$74-1] of Byte;
  F190: T190;
  Pad4: array[0..$19C-$194-1] of Byte;
  F19C: AnsiString;
  Pad5: array[0..$1A5-$1A0-1] of Byte;
  F1A5: Boolean;
  procedure dep_00715F14;
  procedure sub_007111E4(A: TObject);
end;
var
  dep_00894E68: TD008986C0C;
  dep_008FA504: AnsiString;
function dep_008CE498(const S: AnsiString): AnsiString;
function dep_00891EE0: AnsiString;
function dep_0040D1C0(const S: AnsiString): AnsiString;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TR.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TObject); begin end;
function TD008986C0.dep_008990A4(I: Integer): TR; begin Result := nil; end;
procedure T50.dep_00750C1C(const S: AnsiString); begin end;
function T190.dep_0073791C(const S: AnsiString): Boolean; begin Result := False; end;
procedure T190.dep_00737548(const S: AnsiString); begin end;
procedure TV.dep_00715F14; begin end;
function dep_008CE498(const S: AnsiString): AnsiString; begin end;
function dep_00891EE0: AnsiString; begin end;
function dep_0040D1C0(const S: AnsiString): AnsiString; begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TV.sub_007111E4(A: TObject);
var S: AnsiString; X: TD008986C0; N: TR;
begin
  dep_008CE498('LoadFromStreamProject start');
  if A <> nil then begin
    dep_00715F14;
    dep_008CE498('ResetProject');
    X := dep_00894E68.dep_008986C0;
    X.dep_0089917C(A);
    N := X.dep_008990A4(0);
    if N <> nil then begin
      F19C := N.dep_00896BAC('BuildVersion', F19C);
      if dep_008FA504 = '0.0' then dep_008FA504 := F19C;
      F6C.FA4 := F19C;
      F70.F44 := N.dep_00896A8C('FrameSleepTime', -1);
      F1A5 := N.dep_008967B4('SaveToGameRoot', False);
      if N.dep_00895F6C(S, 'ProjectName') then F38 := S;
      if N.dep_00895F6C(S, 'Resource.LoadFromFile') then begin
        F50.F8 := S;
        if not F1A5 and dep_004C3618(dep_00891EE0 + dep_0040D1C0(S)) then
          F50.dep_00750C1C(dep_00891EE0 + dep_0040D1C0(S))
        else
          F50.dep_00750C1C(F50.F8);
      end;
      F3C := N.dep_00896BAC('StartMapFile', F3C);
      if not F190.dep_0073791C(F50.F10) then F190.dep_00737548('player0');
    end;
    X.Free;
  end;
  dep_008CE498('LoadFromStreamProject end');
end;
end.
