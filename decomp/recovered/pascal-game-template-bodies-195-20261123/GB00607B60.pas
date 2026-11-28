unit GB00607B60;
interface
type TMS = record
  dwLength, dwMemoryLoad, dwTotalPhys, dwAvailPhys, dwTotalPageFile, dwAvailPageFile, dwTotalVirtual, dwAvailVirtual: Cardinal;
end;
TMSX = record
  dwLength, dwMemoryLoad: Cardinal;
  ullTotalPhys, ullAvailPhys, ullTotalPageFile, ullAvailPageFile, ullTotalVirtual, ullAvailVirtual, ullAvailExtendedVirtual: Int64;
end;
var dep_00904458: function(var M: TMSX): LongBool; stdcall;
procedure dep_00408344(var M: TMS); stdcall;
procedure sub_00607B60(var A, B, C, D: Int64);
implementation
procedure dep_00408344(var M: TMS); stdcall; begin end;
procedure sub_00607B60(var A, B, C, D: Int64);
var M: TMS; MS: TMSX;
begin
  try
    if Assigned(dep_00904458) then begin
      MS.dwLength := $40;
      dep_00904458(MS);
      A := MS.ullTotalPhys;
      B := MS.ullAvailPhys;
      C := MS.ullTotalVirtual;
      D := MS.ullAvailVirtual;
    end else begin
      M.dwLength := $20;
      dep_00408344(M);
      A := M.dwTotalPhys;
      B := M.dwAvailPhys;
      C := M.dwTotalVirtual;
      D := M.dwAvailVirtual;
    end;
  except
  end;
end;
end.
