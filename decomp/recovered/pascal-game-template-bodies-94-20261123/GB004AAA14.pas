unit GB004AAA14;
interface
type
TV = record X, Y, Z, W: Single; end;
TB = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004AA9D0(I: Integer): TV;
end;
TC004A8FBC = class(TB)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; 
  procedure v40(N: Integer); virtual; abstract;
  procedure dep_004AA9E8(I: Integer; const V: TV);
  procedure sub_004AAA14(A, B: TB; T: Single);
end;
function dep_004A6FA4(const V1, V2: TV; T: Single): TV;
implementation
function dep_004A6FA4(const V1, V2: TV; T: Single): TV; begin end;
function TB.dep_004AA9D0(I: Integer): TV; begin end;
procedure TC004A8FBC.dep_004AA9E8(I: Integer; const V: TV); begin end;
procedure TC004A8FBC.sub_004AAA14(A, B: TB; T: Single);
var I: Integer;
begin
  if (A is TC004A8FBC) and (B is TC004A8FBC) then begin
    v40(A.F8);
    F8 := A.F8;
    for I := 0 to F8 - 1 do
      dep_004AA9E8(I, dep_004A6FA4(A.dep_004AA9D0(I), B.dep_004AA9D0(I), T));
  end;
end;
end.
