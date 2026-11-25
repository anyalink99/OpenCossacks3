unit GB0053C558;
interface
type
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  procedure dep_004AEDE8(const S: AnsiString);
  function dep_004AEDE0(I: Integer): Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABAF4(I: Integer): Integer;
  function dep_004ABB24(I: Integer): AnsiString;
end;
TD004AB874C = class of TD004AB874;
TF = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34, F38: Integer;
  Pad1: array[0..$48-$3C-1] of Byte;
  F48: Integer;
  function dep_0053C340(C: Integer): Integer;
  function dep_0053D098(const S: AnsiString): TF;
  procedure sub_0053C558(const S: AnsiString; var W: Integer; var H: Integer; Parse: Boolean);
end;
var dep_004AAC98: TD004AB874C;
  dep_00903000: AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: AnsiString); begin end;
procedure TD004AB874.dep_004AEDE8(const S: AnsiString); begin end;
function TD004AB874.dep_004AEDE0(I: Integer): Boolean; begin Result := False; end;
function TD004AB874.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABB24(I: Integer): AnsiString; begin Result := ''; end;
function TF.dep_0053C340(C: Integer): Integer; begin Result := 0; end;
function TF.dep_0053D098(const S: AnsiString): TF; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TF.sub_0053C558(const S: AnsiString; var W: Integer; var H: Integer; Parse: Boolean);
var L, MaxW: Integer; F: TF; I: Integer; P: TD004AB874; R: Integer; C: Char;
begin
  W := 0;
  H := 0;
  if S <> '' then begin
    if Parse then begin
      P := dep_004AAC98.dep_004AB874;
      P.dep_004AB9EC('%([\w]*?)\((.*?)\)%');
      P.dep_004AEDE8(S);
    end;
    I := 1;
    MaxW := 0;
    F := Self;
    L := Length(S);
    H := F.F48;
    while I <= L do begin
      if Parse and (S[I] = '%') and P.dep_004AEDE0(I) and (P.dep_004ABAC0(0) = I) then begin
        if dep_0040BE30(dep_00903000, P.dep_004ABB24(1)) then
          F := dep_0053D098(P.dep_004ABB24(2));
        I := P.dep_004ABAC0(0) + P.dep_004ABAF4(0);
      end else begin
        C := S[I];
        if C = #13 then begin
          if W > MaxW then MaxW := W;
          W := 0;
          R := 0;
          H := H + F.F48 + F.F38;
        end else if C = #9 then begin
          if F.dep_0053C340(9) <= 0 then R := F.dep_0053C340(32)
          else R := F.dep_0053C340(9);
        end else if C < ' ' then R := 0
        else R := F.dep_0053C340(Ord(C));
        if R > 0 then W := R + W + F.F34;
        Inc(I);
      end;
    end;
    if W < MaxW then W := MaxW;
    if Parse then P.Free;
  end;
end;

end.
