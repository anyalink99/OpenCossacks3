unit XFOWRender;
{ The fog-of-war renderer unit (RTTI unit name of TOSWFOWRender, TypeInfo 0x761FBC). Its classes in native VMT order:
  TLOSInfo 0x761D90 (size 0x20), TLOSData 0x761DE8 (0x64), TFOWLerpInfo 0x761E40 (0x1C), TFOWLerpData 0x761E9C
  (0x14), TOSWFOWRender 0x761EF8 (0x120, parent TOSWBaseSceneObject); anonymous types .1-.5 are these classes,
  the implementation .6, an unexplained entity .7 (the Gap local below), and the dynamic array local of
  TLOSData.GetRadius .8 (0x762004). Wave 14 THUNK16 source revision of GetRadius 0x762024 (round 100).

  TLOSData's fields up to the default radius (the fast-script-98e view TFowGrid98, typed by the accesses of the
  unit's routines: constructor 0x762150, Assign 0x762210, cells 0x762110/0x762130, UpdateAll 0x762B48,
  UpdateStep 0x762C10, script get/set 0x7620C4/0x7620EC, GetRadius): 04 the cell count, 08/0C the grid size,
  10 the cell array (ReallocMem), 14 the phase, 28 the measured time (Double), 30 whether to measure, 38/3C two
  settings copied by Assign, 40/44 the group and object lists (TPersistentObjectList.Create), 48 the script
  function (the script manager's lookup by name; +04 its name, +14 its code), 4C the default radius (1).
  18..27 and 34..37: no access in any build (the unit's code and every outside caller of TLOSData's methods,
  0x6B83B3/0x6B83F1/0x6B8546, 0x709066/0x7093D0 and 0x76447E..0x7644F5, checked in the DRM-free image); 31..33 is
  the alignment before 34. The fields after 4C, the other classes' members and the other routines are outside
  this description (member-less classes are type stubs, owner decision Q-META6-1 A). Names are descriptive. }
interface
uses OSWPersistentClasses, OSWScene, dsBase;
type
  TLOSInfo = class(TObject)
  end;

  TLOSInfoArray = array[0..$0FFFFFFF] of TLOSInfo;
  PLOSInfoArray = ^TLOSInfoArray;

  TLOSData = class(TObject)
  private
    FCount: Integer;
    FWidth: Integer;
    FHeight: Integer;
    FCells: PLOSInfoArray;
    FPhase: Integer;
    FUnknown18: Integer;   // no access in any build; type not evidenced; owner decision 2026-12-07
    FUnknown1C: Integer;   // no access in any build; type not evidenced; owner decision 2026-12-07
    FUnknown20: Integer;   // no access in any build; type not evidenced; owner decision 2026-12-07
    FUnknown24: Integer;   // no access in any build; type not evidenced; owner decision 2026-12-07
    FElapsed: Double;
    FMeasureTime: Boolean;
    FUnknown34: Integer;   // no access in any build; type not evidenced; owner decision 2026-12-07
    FSetting38: Integer;
    FSetting3C: Integer;
    FGroups: TPersistentObjectList;
    FObjects: TPersistentObjectList;
    FScript: TDSFunction;
    FDefaultRadius: Integer;
  public
    function GetRadius(AObject: Pointer): Integer;
  end;

  TFOWLerpInfo = class(TObject)
  end;

  TFOWLerpData = class(TObject)
  end;

  TOSWFOWRender = class(TOSWBaseSceneObject)
  end;

implementation

uses XDMScript;

function TLOSData.GetRadius(AObject: Pointer): Integer;
var
  Gap: record end;   // the unexplained anonymous ordinal .7; no build shows its type (owner decision 2026-12-07)
  Args: array of Pointer;
begin
  if (FScript <> nil) and (FScript.Address <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Result;
    Args[1] := AObject;
    dep_007059F0(FScript.Address, Args);
  end
  else
    Result := FDefaultRadius;
end;

end.
