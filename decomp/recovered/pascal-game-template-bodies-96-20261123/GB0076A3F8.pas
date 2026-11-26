unit GB0076A3F8;
interface
type
TB = class(TObject)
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
  procedure v50; virtual; abstract;
  procedure v51; virtual; abstract;
  procedure v52; virtual; abstract;
  procedure v53; virtual; abstract;
  procedure v54; virtual; abstract;
  procedure v55; virtual; abstract;
  procedure v56; virtual; abstract;
  procedure v57; virtual; abstract;
  procedure v58; virtual; abstract;
  procedure v59; virtual; abstract;
  procedure v60; virtual; abstract;
  procedure v61; virtual; abstract;
  procedure v62; virtual; abstract;
  procedure v63; virtual; abstract;
  procedure v64; virtual; abstract;
  procedure v65; virtual; abstract;
  procedure v66; virtual; abstract;
  procedure v67; virtual; abstract;
  procedure v68; virtual; abstract;
  procedure v69; virtual; abstract;
  procedure v70; virtual; abstract;
  procedure v71; virtual; abstract;
  procedure v72; virtual; abstract;
  procedure v73; virtual; abstract;
  procedure v74; virtual; abstract;
  procedure v75; virtual; abstract;
  procedure v76; virtual; abstract;
  procedure v77; virtual; abstract;
  procedure v78; virtual; abstract;
  procedure v79; virtual; abstract;
  procedure v140(const S: AnsiString); virtual; abstract;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TB;
end;
TI = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: AnsiString;
end;
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TI;
end;
TM = class(TObject)
  function dep_005DDBE8(const S: AnsiString): AnsiString;
  function dep_005DE2D8(const S: AnsiString): AnsiString;
end;
TN = class(TObject)
  Pad: array[0..$138-5] of Byte;
  F138: TM;
  F13C: TM;
end;
TO2 = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: TN;
end;
TP = class(TObject)
  Pad: array[0..$294-5] of Byte;
  F294: TO2;
end;
TX = class(TObject)
  F4: TB;
  F8: Integer;
  FC: Integer;
  F10: TP;
  F14: TL;
  F18: Boolean;
  procedure sub_0076A3F8(V: Single);
end;
var dep_00867434: TClass;
function dep_004A698C(X: Single): Integer;
function dep_004A6A5C(X: Single): Integer;
implementation
function TB.dep_004C9D90: Integer; begin Result := 0; end;
function TB.dep_004C9D70(I: Integer): TB; begin Result := nil; end;
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TI; begin Result := nil; end;
function TM.dep_005DDBE8(const S: AnsiString): AnsiString; begin end;
function TM.dep_005DE2D8(const S: AnsiString): AnsiString; begin end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure TX.sub_0076A3F8(V: Single);
var S, T: AnsiString; N, I: Integer;
begin
  if F14 <> nil then begin
    N := dep_004A698C(V * 100);
    if (N >= F8) and (N <= FC) then begin
      if not F18 and (F4 is dep_00867434) and (F14.dep_008959B0 > 0) then begin
        with F14 do
          S := dep_00895D5C(dep_004A6A5C((dep_008959B0 - 0.9) * Random)).F10;
        if (F10 <> nil) and (F10.F294 <> nil) then begin
          T := F10.F294.F50.F138.dep_005DDBE8(S);
          if T <> '' then S := T;
          S := F10.F294.F50.F13C.dep_005DE2D8(S);
        end;
        F4.v140(S);
        for I := F4.dep_004C9D90 - 1 downto 0 do
          if F4.dep_004C9D70(I) is dep_00867434 then
            F4.dep_004C9D70(I).v140(S);
      end;
      F18 := True;
    end else
      F18 := False;
  end;
end;
end.
