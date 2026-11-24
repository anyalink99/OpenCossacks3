unit XDScriptSteamAPP;

interface

type
  TArgumentBuffer128 = array[0..127] of Byte;
  TArgumentBuffer256 = array[0..255] of Byte;
  TArgumentBuffer64 = array[0..63] of Byte;
  TArgumentBuffer260 = array[0..259] of Byte;
  TArgumentBuffer400 = array[0..399] of Byte;
  TArgumentBuffer200 = array[0..199] of Byte;
  TArgumentRecord9776 = packed record Storage: array[0..9775] of Byte; end;
  TCallbackInt64Values = array[0..49] of Int64;
  TAchievementName = array[0..127] of AnsiChar;
  TCallbackSlots = array[0..144] of Pointer;
  PCallbackSlots = ^TCallbackSlots;
  PCallbackList = ^TCallbackList;
  TCallbackList = record
    BorrowedPrefix: array[0..$23] of Byte;
    Entries: PCallbackSlots;
  end;
  PCallbacksManager = ^TCallbacksManager;
  TCallbacksManager = record
    BorrowedPrefix: array[0..$27F] of Byte;
    Handlers: PCallbackList;
  end;

var Manager: PCallbacksManager;

procedure OnCallback006(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord); cdecl;
procedure OnCallback008(Arg1: Int64; Arg2: LongWord; Arg3: TArgumentBuffer128); cdecl;
procedure OnCallback022(Arg1: TArgumentBuffer256); cdecl;
procedure OnCallback055(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback061(Arg1: LongWord; Arg2: LongWord; Arg3: TArgumentBuffer64); cdecl;
procedure OnCallback068(Arg1: TArgumentBuffer260; Arg2: LongWord; Arg3: LongWord; Arg4: Int64; Arg5: LongWord); cdecl;
procedure OnCallback071(Arg1: LongWord; Arg2: Int64; Arg3: TArgumentBuffer260); cdecl;
procedure OnCallback074(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
procedure OnCallback076(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200); cdecl;
procedure OnCallback079(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentBuffer260; Arg6: LongWord); cdecl;
procedure OnCallback081(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200; Arg6: LongWord; Arg7: LongWord); cdecl;
procedure OnCallback088(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
procedure OnCallback090(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: TCallbackInt64Values; Arg6: TArgumentBuffer200); cdecl;
procedure OnCallback100(Arg1: TArgumentRecord9776; Arg2: LongWord); cdecl;
procedure OnCallback129(Arg1: TArgumentBuffer64; Arg2: TArgumentBuffer64); cdecl;
procedure OnCallback134(Arg1: Int64; Arg2: TArgumentBuffer256); cdecl;
procedure OnCallback143(Arg1: LongWord; Arg2: TArgumentBuffer400; Arg3: LongWord; Arg4: LongWord); cdecl;

procedure OnUserAchievementStored(GameID: Int64; GroupAchievement: LongWord; Achievement: TAchievementName; CurrentProgress, MaxProgress: LongWord); cdecl;

implementation

procedure Dispatch(Handler: Pointer; const Args: array of Pointer);
begin
end;

procedure OnCallback006(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[6] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[6], Args);
    Args := nil;
  end;
end;

procedure OnCallback008(Arg1: Int64; Arg2: LongWord; Arg3: TArgumentBuffer128); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[8] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[8], Args);
    Args := nil;
  end;
end;

procedure OnCallback022(Arg1: TArgumentBuffer256); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[22] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[22], Args);
    Args := nil;
  end;
end;

procedure OnCallback055(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[55] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[55], Args);
    Args := nil;
  end;
end;

procedure OnCallback061(Arg1: LongWord; Arg2: LongWord; Arg3: TArgumentBuffer64); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[61] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[61], Args);
    Args := nil;
  end;
end;

procedure OnCallback068(Arg1: TArgumentBuffer260; Arg2: LongWord; Arg3: LongWord; Arg4: Int64; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[68] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Dispatch(Manager^.Handlers^.Entries^[68], Args);
    Args := nil;
  end;
end;

procedure OnCallback071(Arg1: LongWord; Arg2: Int64; Arg3: TArgumentBuffer260); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[71] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[71], Args);
    Args := nil;
  end;
end;

procedure OnCallback074(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[74] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[74], Args);
    Args := nil;
  end;
end;

procedure OnCallback076(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[76] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Dispatch(Manager^.Handlers^.Entries^[76], Args);
    Args := nil;
  end;
end;

procedure OnCallback079(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentBuffer260; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[79] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Dispatch(Manager^.Handlers^.Entries^[79], Args);
    Args := nil;
  end;
end;


procedure OnCallback081(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[81] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    Dispatch(Manager^.Handlers^.Entries^[81], Args);
    Args := nil;
  end;
end;

procedure OnCallback088(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[88] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[88], Args);
    Args := nil;
  end;
end;

procedure OnCallback090(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: TCallbackInt64Values; Arg6: TArgumentBuffer200); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[90] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Dispatch(Manager^.Handlers^.Entries^[90], Args);
    Args := nil;
  end;
end;

procedure OnCallback100(Arg1: TArgumentRecord9776; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[100] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[100], Args);
    Args := nil;
  end;
end;

procedure OnCallback129(Arg1: TArgumentBuffer64; Arg2: TArgumentBuffer64); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[129] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[129], Args);
    Args := nil;
  end;
end;

procedure OnCallback134(Arg1: Int64; Arg2: TArgumentBuffer256); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[134] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[134], Args);
    Args := nil;
  end;
end;

procedure OnCallback143(Arg1: LongWord; Arg2: TArgumentBuffer400; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[143] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[143], Args);
    Args := nil;
  end;
end;

procedure OnUserAchievementStored(GameID: Int64; GroupAchievement: LongWord; Achievement: TAchievementName; CurrentProgress, MaxProgress: LongWord); cdecl;
var
  Name: AnsiString;
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[49] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @GameID;
    Args[1] := @GroupAchievement;
    Name := Achievement;
    Args[2] := @Name;
    Args[3] := @CurrentProgress;
    Args[4] := @MaxProgress;
    Dispatch(Manager^.Handlers^.Entries^[49], Args);
    Args := nil;
  end;
end;

end.
