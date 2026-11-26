unit GB00577BAC;
interface
type
TEv = procedure(Sender: TObject) of object;
TIArr = array[0..0] of Integer;
PIArr = ^TIArr;
TEArr = array[0..0] of TEv;
PEArr = ^TEArr;
TMsg = record A, B, F8, FC: Integer; end;
PMsg = ^TMsg;
function sub_00577BAC(Code: Integer; WParam: Integer; LParam: PMsg): Integer; stdcall;
function dep_00408BAC(A, B: Integer): LongBool; stdcall;
function dep_004087C4(H: Integer; Code: Integer; WParam: Integer; LParam: PMsg): Integer; stdcall;
var
  dep_00903854: Integer;
  dep_00903858: PIArr;
  dep_0090385C: PEArr;
  dep_00903860: Integer;
implementation
function dep_00408BAC(A, B: Integer): LongBool; stdcall; begin Result := False; end;
function dep_004087C4(H: Integer; Code: Integer; WParam: Integer; LParam: PMsg): Integer; stdcall; begin Result := 0; end;
function sub_00577BAC(Code: Integer; WParam: Integer; LParam: PMsg): Integer; stdcall;
var I: Integer; P: PMsg;
begin
  if Code = 0 then begin
    P := LParam;
    if P.F8 = 2 then begin
      I := dep_00903854 - 1;
      while I >= 0 do begin
        if dep_00408BAC(P.FC, dep_00903858^[I]) then
          dep_0090385C^[I](nil);
        Dec(I);
        while I >= dep_00903854 do Dec(I);
      end;
    end;
    dep_004087C4(dep_00903860, Code, WParam, LParam);
    Result := 0;
  end else
    Result := dep_004087C4(dep_00903860, Code, WParam, LParam);
end;
end.
