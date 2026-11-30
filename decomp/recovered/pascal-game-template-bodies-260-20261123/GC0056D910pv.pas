unit GC0056D910pv;
interface
type
  TPB = function(A: Integer): Boolean; stdcall;
  TPC = function(D: Integer; var C: Cardinal): Boolean; stdcall;
  TPI = function(A, B, C: Integer): Boolean; stdcall;
var
  dep_009030D8: TPB;
  dep_009030DC: TPB;
  dep_009030F8: TPI;
  dep_00903134: TPC;
implementation
end.
