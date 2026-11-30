unit GB0070444C_CL2;

{ XDScriptSteamAPP: calls the script's progress function without arguments; an
  exception is logged and swallowed. }
// {TAIL 14} the index entry ends at the finally block's ret; the handler tail follows

interface

uses Classes;

type
  { dsBase.TDSBaseObject (size 0x18): a named object of a compiled DScript program }
  TDSBaseObject = class(TObject)
  private
    FName: AnsiString;
    FOwner: TDSBaseObject;
    FTag: Integer;
    FFlags: Integer;
    FAddress: Pointer;          { entry point once compiled }
  end;

  { OSWVectorLists }
  TPersistentObject = class(TPersistent)
  end;
  TBaseList = class(TPersistentObject)
  end;
  TPtrList = class(TBaseList)
  end;

  { OSWCadencer / OSWMisc }
  TOSWCadencer = class(TComponent)
  end;
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(Sender: TObject); virtual;
  end;

  { _Unit360 (OSWMod): one installed mod }
  TOSWModLib = class(TObject)
  end;

  { steamwraptypes: the callback table handed to steamwrap by value }
  TSteamCallbacks = array[0..144] of Pointer;

  { XDScriptSteamAPP.TSteamCallbacksManager (VMT 0x6F4224, size 0x2E4) }
  TSteamCallbacksManager = class(TOSWCadenceAbleComponent)
  private
    FCallbacksChanged: Boolean;
    FCadencer: TOSWCadencer;
    FCallbacks: TSteamCallbacks;
    FDefaultCallbacks: TPtrList;
    FScriptCallbacks: TPtrList;
    FProgressFunc: TDSBaseObject;
    FPendingMod: TOSWModLib;
    FUpdatingMod: TOSWModLib;
    FUpdateHandle: UInt64;
  public
    procedure sub_0070444C;
  end;

procedure dep_007059F0(Proc: Pointer; const Args: array of Pointer);  { XDMScript: call a compiled script routine }
function dep_008CEBEC(const Msg: AnsiString): AnsiString;  { debug log }

implementation

procedure TOSWCadenceAbleComponent.DoProgress(Sender: TObject);
begin
end;

procedure dep_007059F0(Proc: Pointer; const Args: array of Pointer);
begin
end;

function dep_008CEBEC(const Msg: AnsiString): AnsiString;
begin
  Result := '';
end;

procedure TSteamCallbacksManager.sub_0070444C;
var
  Args: array of Pointer;
begin
  try
    if (FProgressFunc <> nil) and (FProgressFunc.FAddress <> nil) then
    begin
      SetLength(Args, 0);
      dep_007059F0(FProgressFunc.FAddress, Args);
    end;
  except
    dep_008CEBEC('[Steamwrap - Error] DoProgfunc');
  end;
end;

end.
