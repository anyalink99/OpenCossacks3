unit GB00799554;
interface
type
TN = class(TObject)
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
TB8 = class(TObject)
  procedure dep_008776B8(N: TN);
end;
TA = class(TObject)
  procedure dep_0059B504(O: TObject);
  procedure dep_0059B2B4(N: TN);
end;
TV = class(TObject)
  Pad0: array[4..$A7] of Byte;
  FA8: AnsiString;
  Pad1: array[$AC..$B7] of Byte;
  FB8: TB8;
  Pad2: array[$BC..$CB] of Byte;
  FCC: TA;
  FD0, FD4: Single;
  FD8: TA;
  FDC, FE0, FE4, FE8: Single;
  Pad3: array[$EC..$F7] of Byte;
  FF8, FFC: AnsiString;
  F100, F104, F108: Single;
  procedure sub_00799554(A: TN);
  procedure dep_00795EDC(const S: AnsiString);
  procedure dep_00795E68(B: Boolean);
  procedure dep_00795E78(B: Boolean);
end;
implementation
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
procedure TB8.dep_008776B8(N: TN); begin end;
procedure TA.dep_0059B504(O: TObject); begin end;
procedure TA.dep_0059B2B4(N: TN); begin end;
procedure TV.dep_00795EDC(const S: AnsiString); begin end;
procedure TV.dep_00795E68(B: Boolean); begin end;
procedure TV.dep_00795E78(B: Boolean); begin end;
procedure TV.sub_00799554(A: TN);
begin
  if A <> nil then begin
    dep_00795EDC('');
    FCC.dep_0059B504(nil);
    FD8.dep_0059B504(nil);
    FB8.dep_008776B8(A.dep_008959F8('BorderSetup'));
    FCC.dep_0059B2B4(A.dep_008959F8('ArrowSetup'));
    FD0 := A.dep_00896B1C('ArrowLength', 1);
    FD4 := A.dep_00896B1C('ArrowOffset', 0.05);
    dep_00795EDC(A.dep_00896BAC('MatUnitPosName', ''));
    FA8 := A.dep_00896BAC('MatDefName', '');
    FFC := A.dep_00896BAC('StretchArrMoveName', '');
    FF8 := A.dep_00896BAC('StretchArrAttackName', '');
    dep_00795E68(A.dep_008967B4('DrawBorder', True));
    dep_00795E78(A.dep_008967B4('DrawArrow', True));
    F104 := A.dep_00896B1C('ArrowTestWidth', 0);
    F100 := A.dep_00896B1C('ArrowTestHeight', 0);
    FE4 := A.dep_00896B1C('FadeTime', 0);
    FE8 := A.dep_00896B1C('FadeInTime', FE4);
    F108 := A.dep_00896B1C('MinTargetAngle', 0);
    FD8.dep_0059B2B4(A.dep_008959F8('TargetArrowSetup'));
    FDC := A.dep_00896B1C('TargetArrowLength', 1);
    FE0 := A.dep_00896B1C('TargetArrowOffset', 0.05);
  end;
end;
end.
