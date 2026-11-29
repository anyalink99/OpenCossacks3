unit GB00859AB0;
{$G+}
interface
uses GC00859AB0;
type
TC004BF5C8 = class(TObject) end;
TC004BF63C = class(TObject) end;
T4 = class(TObject)
  procedure dep_004C06C0;
  procedure dep_004C0C9C(C: TClass; const S: AnsiString; X: Integer);
  function dep_004C093C: AnsiString;
  function dep_004C0EB4: Boolean;
  procedure dep_004C0710;
end;
TX = class(TObject)
  F4: T4;
  F8: AnsiString;
  FC: AnsiString;
  Pad0: array[0..$1C-$10-1] of Byte;
  F1C: Boolean;
  F1D: Boolean;
  Pad1: array[0..1] of Byte;
  F20: AnsiString;
  F24: AnsiString;
  Pad2: array[0..$2C-$28-1] of Byte;
  F2C: Integer;
  procedure sub_00859AB0;
end;
procedure dep_00848410(var S: AnsiString);
function dep_008CECB0(const S: AnsiString): AnsiString;
procedure dep_004B03B8;
procedure dep_004AFBC4(PName: Cardinal; P: PInteger); stdcall;
implementation
procedure T4.dep_004C06C0; begin end;
procedure T4.dep_004C0C9C(C: TClass; const S: AnsiString; X: Integer); begin end;
function T4.dep_004C093C: AnsiString; begin Result := ''; end;
function T4.dep_004C0EB4: Boolean; begin Result := False; end;
procedure T4.dep_004C0710; begin end;
procedure dep_00848410(var S: AnsiString); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure dep_004B03B8; begin end;
procedure dep_004AFBC4(PName: Cardinal; P: PInteger); stdcall; begin end;
procedure TX.sub_00859AB0;
var B: Boolean; Status: Integer;
begin
  if not F1D then
  begin
    B := False;
    F1C := False;
    F4.dep_004C06C0;
    dep_00848410(F8);
    dep_00848410(FC);
    try
      F4.dep_004C0C9C(TC004BF5C8, F8, 0);
    except
      B := True;
      dep_008CECB0(F20 + ' - ' + F4.dep_004C093C);
    end;
    try
      if not B then F4.dep_004C0C9C(TC004BF63C, FC, 0);
    except
      B := True;
      dep_008CECB0(F24 + ' - ' + F4.dep_004C093C);
    end;
    {$B+}
    if B or not F4.dep_004C0EB4 then
    {$B-}
    begin
      if dep_008F4C88 then F1D := True else F1D := False;
      dep_004B03B8;
    end
    else
      F1D := True;
    if not F1D then F4.dep_004C0710;
    dep_004AFBC4($8B4A, @Status);
    if F2C > Status div 16 + 8 then F2C := Status div 16;
  end;
end;
end.
