unit GB00867DCC;
interface
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TF18 = class(TObject)
  Pad0: array[0..$8E-5] of Byte;
  F8E: set of 0..7;
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088FCB0(const R: TRect);
end;
TF50 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
  function dep_004D1868: Integer;
end;
TP = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TF50;
end;
var
  dep_00905288: Integer;
  dep_0090528C: TRect;
  dep_0090529C: Boolean;
function dep_00407E40(A, B, C, D: Integer): TRect;
function dep_004A2208(A, B, C, D: Integer): TRect;
procedure sub_00867DCC(const A: TRect; P: TP; var R: TRect);
implementation
procedure TF18.dep_0088EF90(B: Byte); begin end;
procedure TF18.dep_0088FCB0(const R: TRect); begin end;
function TF50.dep_004D1868: Integer; begin Result := 0; end;
function dep_00407E40(A, B, C, D: Integer): TRect; begin end;
function dep_004A2208(A, B, C, D: Integer): TRect; begin end;
procedure sub_00867DCC(const A: TRect; P: TP; var R: TRect);
begin
  with dep_0090528C do begin
    if P = nil then Exit;
    if dep_00905288 = 0 then begin
      dep_0090529C := 1 in P.F50.F18.F8E;
      P.F50.F18.dep_0088EF90($11);
      dep_0090528C := dep_00407E40(0, 0, 0, 0);
    end;
    R := dep_0090528C;
    dep_0090528C := A;
    P.F50.F18.dep_0088FCB0(dep_004A2208(Left, P.F50.dep_004D1868 - Bottom, Right - Left, Bottom - Top));
    Inc(dep_00905288);
  end;
end;
end.
