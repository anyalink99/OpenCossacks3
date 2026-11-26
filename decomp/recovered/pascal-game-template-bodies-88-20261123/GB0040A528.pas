unit GB0040A528;
interface
type
THS = record
  TotalAddrSpace, TotalUncommitted, TotalCommitted, TotalAllocated, TotalFree,
  FreeSmall, FreeBig, Unused, Overhead, HeapErrorCode: Cardinal;
end;
var
  dep_008FF89C: Boolean;
procedure dep_0040930C(A, B: PAnsiChar);
procedure dep_004094A0(A, B: PAnsiChar);
function dep_00402F54: Boolean;
function dep_00402BA0: THS;
function sub_0040A528: Boolean;
implementation
procedure dep_0040930C(A, B: PAnsiChar); begin end;
procedure dep_004094A0(A, B: PAnsiChar); begin end;
function dep_00402F54: Boolean; begin Result := False; end;
function dep_00402BA0: THS; begin end;
function sub_0040A528: Boolean;
var
  T: array[0..1023] of AnsiChar;
begin
  Result := False;
  if dep_008FF89C then begin
    dep_0040930C('Already installed.', T);
    dep_004094A0('FastMM4 is already installed.', T);
  end else if dep_00402F54 then begin
    dep_0040930C('Cannot install FastMM4 - Another memory manager is already installed', T);
    dep_004094A0('FastMM4 cannot be installed since another third party memory manager has already installed itself.' + #13 + #10 + 'If you want to use FastMM4, please make sure that FastMM4.pas is the very first unit in the "uses"' + #13 + #10 + 'section of your project''s .dpr file.', T);
  end else if dep_00402BA0.TotalAllocated <> 0 then begin
    dep_0040930C('Cannot install FastMM4 - Memory has already been allocated', T);
    dep_004094A0('FastMM4 cannot install since memory has already been allocated through the default memory manager.' + #13 + #10 + 'FastMM4.pas MUST be the first unit in your project''s .dpr file, otherwise memory may be allocated' + #13 + #10 + 'through the default memory manager before FastMM4 gains control. ' + #13 + #10 + #13 + #10 + 'If you are using an exception trapper like MadExcept (or any tool that modifies the unit initialization order),' + #13 + #10 + 'go into its configuration page and ensure that the FastMM4.pas unit is initialized before any other unit.', T);
  end else
    Result := True;
end;
end.
