unit GB008ED914;
interface
type
TFileName = type string;
TSearchRec = record
  Time: Integer;
  Size: Integer;
  Attr: Integer;
  Name: TFileName;
  ExcludeAttr: Integer;
  FindHandle: LongWord;
  FindData: array[0..319] of Byte;
end;
TWS = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  function V0C(I: Integer): WideString; virtual; abstract;
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure w5; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  function V38(const S: WideString): Integer; virtual; abstract;
end;
TCB = class(TObject)
  Pad0: array[0..$280-4-1] of Byte;
  F280: TWS;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  procedure v33; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v35; virtual; abstract;
  procedure v36; virtual; abstract;
  procedure v37; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v39; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v41; virtual; abstract;
  procedure v42; virtual; abstract;
  procedure v43; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v45; virtual; abstract;
  procedure v46; virtual; abstract;
  procedure v47; virtual; abstract;
  procedure v48; virtual; abstract;
  procedure v49; virtual; abstract;
  function Vc8: Integer; virtual; abstract;
  procedure u1; virtual; abstract;
  procedure Vd0(I: Integer); virtual; abstract;
  procedure u2; virtual; abstract;
  procedure Vd8; virtual; abstract;
end;
T310 = class(TObject)
  procedure dep_00452E00(P: Pointer);
end;
T354 = class(TObject)
  function dep_008DCEE8: WideString;
end;
T368 = class(TObject)
  F4, F8: Integer;
  FC: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$310-4-1] of Byte;
  F310: T310;
  F314: Pointer;
  Pad1: array[0..$354-$318-1] of Byte;
  F354: T354;
  F358: TCB;
  F35C, F360, F364: Integer;
  F368: T368;
  F36C: Integer;
  F370: Boolean;
  procedure sub_008ED914;
end;
function dep_00891EE0: string;
function dep_0040CF50(const Path: string; Attr: Integer; var F: TSearchRec): Integer;
function dep_0040CFA0(var F: TSearchRec): Integer;
procedure dep_0040CFC4(var F: TSearchRec);
function dep_004C3618(const S: string): Boolean;
function dep_0040BE30(const A, B: string): Boolean;
implementation
procedure T310.dep_00452E00(P: Pointer); begin end;
function T354.dep_008DCEE8: WideString; begin end;
function dep_00891EE0: string; begin end;
function dep_0040CF50(const Path: string; Attr: Integer; var F: TSearchRec): Integer; begin Result := 0; end;
function dep_0040CFA0(var F: TSearchRec): Integer; begin Result := 0; end;
procedure dep_0040CFC4(var F: TSearchRec); begin end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
procedure TX.sub_008ED914;
var Dir: string; SR: TSearchRec; I: Integer;
begin
  F310.dep_00452E00(F314);
  F358.Vd8;
  if F368.FC then
    Dir := '.\data\profiles\'
  else
    Dir := dep_00891EE0 + 'profiles' + '\';
  if dep_0040CF50(Dir + '*', $10, SR) = 0 then
  begin
    repeat
      if ((SR.Attr and $10) = $10) and (SR.Name <> '.') and (SR.Name <> '..') then
        if dep_004C3618(Dir + SR.Name + '\' + 'profile.cfg') or dep_004C3618(Dir + SR.Name + '\' + 'profile.dat') then
          F358.F280.V38(SR.Name);
    until dep_0040CFA0(SR) <> 0;
    dep_0040CFC4(SR);
  end;
  for I := F358.Vc8 - 1 downto 0 do
    if dep_0040BE30(F358.F280.V0C(I), F354.dep_008DCEE8) then
    begin
      F358.Vd0(I);
      Break;
    end;
  F370 := False;
end;
end.
