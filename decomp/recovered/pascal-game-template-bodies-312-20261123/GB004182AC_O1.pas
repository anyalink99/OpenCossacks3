unit GB004182AC_O1;
interface
uses Windows;
var
  dep_008FFC48: function(ProcessorFeature: DWORD): BOOL; stdcall;   // IsProcessorFeaturePresent, resolved at run time
  dep_008F2FAC: DWORD;
  dep_008FFC55: Boolean;
procedure dep_00418250;
procedure dep_004181B8;
function dep_00418174: Boolean;
function sub_004182AC: Boolean;
implementation
procedure dep_00418250; begin end;
procedure dep_004181B8; begin end;
function dep_00418174: Boolean; begin Result := False; end;
function sub_004182AC: Boolean;
begin
  try
    if Assigned(dep_008FFC48) then
      Result := dep_008FFC48(dep_008F2FAC)
    else
      Result := False;
  except
    Result := False;
  end;
  dep_00418250;
  dep_004181B8;
  dep_008FFC55 := dep_00418174;
end;
end.
