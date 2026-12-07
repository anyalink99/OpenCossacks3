unit ValueNative;
{ Revision copy (LIT15, ScriptGUIMouse) of the accepted pascal-script-values ValueNative declarations that the two GUI
  mouse routines use: the retained native boundaries 0x705944, 0x7061C8, 0x710248 and 0x86AA58, the borrowed dispatch
  view of virtual slot 0x124 and the two owner keepers, unchanged except that the mouse handlers' shift state is
  Classes.TShiftState (a one-byte set; before: Byte): the routines pass the empty set [] there. Exception carriers
  are never installed or counted. Partial class views confer no native lifetime authority. }
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,ValueViews;
function N00705944_Pointer_NoArgs():Pointer;
function N00710248_Pointer_Pointer(A0:Pointer):Pointer;
function N007061C8_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;
procedure N0086AA58_Void_Pointer_ShiftState_Pointer_Pointer(A0:Pointer;A1:TShiftState;A2:Pointer;A3:Pointer);
type TDispatch124_Void_Pointer_ShiftState_Pointer_Pointer=class(TObject) public
procedure Reserved0;virtual;abstract;
procedure Reserved4;virtual;abstract;
procedure Reserved8;virtual;abstract;
procedure ReservedC;virtual;abstract;
procedure Reserved10;virtual;abstract;
procedure Reserved14;virtual;abstract;
procedure Reserved18;virtual;abstract;
procedure Reserved1C;virtual;abstract;
procedure Reserved20;virtual;abstract;
procedure Reserved24;virtual;abstract;
procedure Reserved28;virtual;abstract;
procedure Reserved2C;virtual;abstract;
procedure Reserved30;virtual;abstract;
procedure Reserved34;virtual;abstract;
procedure Reserved38;virtual;abstract;
procedure Reserved3C;virtual;abstract;
procedure Reserved40;virtual;abstract;
procedure Reserved44;virtual;abstract;
procedure Reserved48;virtual;abstract;
procedure Reserved4C;virtual;abstract;
procedure Reserved50;virtual;abstract;
procedure Reserved54;virtual;abstract;
procedure Reserved58;virtual;abstract;
procedure Reserved5C;virtual;abstract;
procedure Reserved60;virtual;abstract;
procedure Reserved64;virtual;abstract;
procedure Reserved68;virtual;abstract;
procedure Reserved6C;virtual;abstract;
procedure Reserved70;virtual;abstract;
procedure Reserved74;virtual;abstract;
procedure Reserved78;virtual;abstract;
procedure Reserved7C;virtual;abstract;
procedure Reserved80;virtual;abstract;
procedure Reserved84;virtual;abstract;
procedure Reserved88;virtual;abstract;
procedure Reserved8C;virtual;abstract;
procedure Reserved90;virtual;abstract;
procedure Reserved94;virtual;abstract;
procedure Reserved98;virtual;abstract;
procedure Reserved9C;virtual;abstract;
procedure ReservedA0;virtual;abstract;
procedure ReservedA4;virtual;abstract;
procedure ReservedA8;virtual;abstract;
procedure ReservedAC;virtual;abstract;
procedure ReservedB0;virtual;abstract;
procedure ReservedB4;virtual;abstract;
procedure ReservedB8;virtual;abstract;
procedure ReservedBC;virtual;abstract;
procedure ReservedC0;virtual;abstract;
procedure ReservedC4;virtual;abstract;
procedure ReservedC8;virtual;abstract;
procedure ReservedCC;virtual;abstract;
procedure ReservedD0;virtual;abstract;
procedure ReservedD4;virtual;abstract;
procedure ReservedD8;virtual;abstract;
procedure ReservedDC;virtual;abstract;
procedure ReservedE0;virtual;abstract;
procedure ReservedE4;virtual;abstract;
procedure ReservedE8;virtual;abstract;
procedure ReservedEC;virtual;abstract;
procedure ReservedF0;virtual;abstract;
procedure ReservedF4;virtual;abstract;
procedure ReservedF8;virtual;abstract;
procedure ReservedFC;virtual;abstract;
procedure Reserved100;virtual;abstract;
procedure Reserved104;virtual;abstract;
procedure Reserved108;virtual;abstract;
procedure Reserved10C;virtual;abstract;
procedure Reserved110;virtual;abstract;
procedure Reserved114;virtual;abstract;
procedure Reserved118;virtual;abstract;
procedure Reserved11C;virtual;abstract;
procedure Reserved120;virtual;abstract;
procedure Invoke(A0:Pointer;A1:TShiftState;A2:Pointer;A3:Pointer);virtual;abstract;end;
type PKeeper_67CA44_Owner0=^TKeeper_67CA44_Owner0;TKeeper_67CA44_Owner0=packed record end;
type PKeeper_67CAA4_Owner0=^TKeeper_67CAA4_Owner0;TKeeper_67CAA4_Owner0=packed record end;
implementation
uses SysUtils;
function N00705944_Pointer_NoArgs():Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00710248_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007061C8_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
procedure N0086AA58_Void_Pointer_ShiftState_Pointer_Pointer(A0:Pointer;A1:TShiftState;A2:Pointer;A3:Pointer);begin raise Exception.Create('Uninstalled retained native boundary');end;
end.
