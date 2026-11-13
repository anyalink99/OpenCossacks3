"""Real Delphi source on owned buffers; RefreshNative is an explicit callback model."""
import copy,json,subprocess
import build

PROGRAM=r'''program CursorChecks;
{$APPTYPE CONSOLE}{$R-}{$Q-}
uses SysUtils,CursorScalars;
var Buffer,Saved:array[0..435]of Byte;Position,PositionSaved:array[0..67]of Byte;
 View:TCursorView;Point:TCursorPositionView;I,J,K,Checks,Calls:Integer;
 OldValue,NewValue,Expected,ExpectedCalls:Integer;Edited:Boolean;Want:Single;
const Values:array[0..6]of Integer=(-2147483647,-16777217,-1,0,1,16777217,2147483647);
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('assertion ',Checks);Halt(1);end;end;
begin
 Set8087CW($133F);Edited:=ParamStr(1)='1';
 Check(SizeOf(Pointer)=4);Check(SizeOf(Integer)=4);Check(SizeOf(Single)=4);Check(SizeOf(Boolean)=1);
 Check(TCursorView.InstanceSize=$194);Check(TCursorPositionView.InstanceSize=$24);
 Check(Cardinal(@TCursorView(Pointer($10000)).Position)-$10000=$44);
 Check(Cardinal(@TCursorView(Pointer($10000)).CursorIndex)-$10000=$188);
 Check(Cardinal(@TCursorView(Pointer($10000)).CursorFlag)-$10000=$190);
 Check(Cardinal(@TCursorPositionView(Pointer($10000)).X)-$10000=$1C);
 Check(Cardinal(@TCursorPositionView(Pointer($10000)).Y)-$10000=$20);
 View:=TCursorView(@Buffer[16]);Point:=TCursorPositionView(@Position[16]);
 for I:=0 to High(Values)do for J:=0 to High(Values)do begin
  FillChar(Buffer,SizeOf(Buffer),$A5);FillChar(Position,SizeOf(Position),$5A);
  View.Position:=Point;Move(Buffer,Saved,SizeOf(Buffer));Move(Position,PositionSaved,SizeOf(Position));
  RefreshCount:=0;View.SetCoordinates(Values[I],Values[J]);Inc(Calls);
  Want:=Values[I];Check(Point.X=Want);Want:=Values[J];Check(Point.Y=Want);
  Check(RefreshCount=0);Check(CompareMem(@Buffer,@Saved,SizeOf(Buffer)));
  for K:=0 to High(Position)do if(K<16+$1C)or(K>=16+$24)then Check(Position[K]=PositionSaved[K]);
  OldValue:=Values[I];NewValue:=Values[J];View.CursorIndex:=OldValue;
  Move(Buffer,Saved,SizeOf(Buffer));RefreshCount:=0;RefreshSelf:=nil;
  if Edited then ExpectedCalls:=Ord(NewValue>=OldValue)else ExpectedCalls:=Ord(NewValue<>OldValue);
  if ExpectedCalls<>0 then Expected:=NewValue else Expected:=OldValue;
  View.SetCursorIndex(NewValue);Inc(Calls);Check(View.CursorIndex=Expected);Check(RefreshCount=ExpectedCalls);
  if ExpectedCalls<>0 then Check(RefreshSelf=View)else Check(RefreshSelf=nil);
  for K:=0 to High(Buffer)do if(K<16+$188)or(K>=16+$18C)then Check(Buffer[K]=Saved[K]);
 end;
 for I:=0 to 1 do for J:=0 to 1 do begin
  FillChar(Buffer,SizeOf(Buffer),$A5);View.CursorFlag:=I<>0;Move(Buffer,Saved,SizeOf(Buffer));
  RefreshCount:=0;RefreshSelf:=nil;View.SetCursorFlag(J<>0);Inc(Calls);
  Check(View.CursorFlag=(J<>0));Check(RefreshCount=Ord(I<>J));
  if I<>J then Check(RefreshSelf=View)else Check(RefreshSelf=nil);
  for K:=0 to High(Buffer)do if K<>16+$190 then Check(Buffer[K]=Saved[K]);
 end;
 Check(Calls=102);
 WriteLn('{"checks":',Checks,',"invocations":',Calls,',"coordinate_pairs":49,"index_pairs":49,"flag_pairs":4}');
end.
'''

def run(project,cfg,edited=False):
    directory=project/build.UNIT;source=directory/'CursorScalars.pas';original=source.read_bytes()
    try:
        source.write_bytes(b'{$DEFINE CURSOR_FIXTURE}\n'+original)
        (directory/'CursorChecks.dpr').write_bytes(PROGRAM.encode())
        settings=copy.deepcopy(cfg);settings.update(entry_point='CursorChecks.dpr',output_image='CursorChecks.exe')
        build.base.carrier_compile.compile_carrier(project,settings)
        result=subprocess.run([str(directory/'build/CursorChecks.exe'),'1'if edited else'0'],capture_output=True,text=True,timeout=30)
        assert result.returncode==0,(result.stdout,result.stderr)
        return dict(results=json.loads(result.stdout),native_refresh_modeled=True,game_executed=False,
                    scope='Actual Pascal on owned borrowed-layout buffers; real D7 integer-to-Single conversion; index and Boolean state transitions; modeled native Refresh callback; layout and unrelated-byte preservation. No native GUI allocation, input or rendering.')
    finally:source.write_bytes(original)


RUNTIME_PROGRAM=r'''program CursorRuntimeChecks;
{$APPTYPE CONSOLE}{$R-}{$Q-}
uses Classes,SysUtils,CursorRuntime,CursorScalars;
type PSlot=^Pointer;
var Raw,Saved:array[0..439]of Byte;CatRaw:array[0..63]of Byte;
 ItemRaw,OtherRaw:array[0..71]of Byte;ResourceRaw:array[0..63]of Byte;
 View:TCursorRuntimeView;Catalog:TCursorCatalogView;Item,Other:TCursorItemView;
 Resource:TCursorResourceView;Host:TCursorHostView;List:TList;
 I,J,N,Calls,H,C,Icons,E,Found,R:Integer;Edited:Boolean;Expected:AnsiString;Want:Single;
procedure Check(B:Boolean);begin Inc(N);if not B then begin WriteLn('assertion ',N);Halt(1);end;end;
procedure ResetEvents;
begin Events:='';LastIcon:=123;LastMaterial:=Pointer($12345678);LastWidth:=17;LastHeight:=19;BoundarySelf:=nil;end;
begin
 Set8087CW($133F);Edited:=ParamStr(1)='1';
 Check(TCollection.InstanceSize=$18);Check(TCollectionItem.InstanceSize=$0C);
 Check(TCursorRuntimeView.InstanceSize=$198);Check(TCursorCatalogView.InstanceSize=$20);
 Check(TCursorItemView.InstanceSize=$28);Check(TCursorResourceView.InstanceSize=$1C);
 View:=TCursorRuntimeView(@Raw[16]);Catalog:=TCursorCatalogView(@CatRaw[16]);
 Item:=TCursorItemView(@ItemRaw[16]);Other:=TCursorItemView(@OtherRaw[16]);
 Resource:=TCursorResourceView(@ResourceRaw[16]);Host:=TCursorHostView(Pointer($12340000));
 Check(Cardinal(@View.Visible)-Cardinal(View)=$64);
 Check(Cardinal(@View.CursorIndex)-Cardinal(View)=$188);
 Check(Cardinal(@View.Host)-Cardinal(View)=$18C);
 Check(Cardinal(@View.Enabled)-Cardinal(View)=$190);
 Check(Cardinal(@View.Catalog)-Cardinal(View)=$194);
 Check(Cardinal(@Catalog.FileName)-Cardinal(Catalog)=$18);
 Check(Cardinal(@Catalog.UseIcons)-Cardinal(Catalog)=$1C);
 Check(Cardinal(@Item.CursorID)-Cardinal(Item)=$0C);
 Check(Cardinal(@Item.Name)-Cardinal(Item)=$10);
 Check(Cardinal(@Item.Resource)-Cardinal(Item)=$1C);
 Check(Cardinal(@Item.Width)-Cardinal(Item)=$20);
 Check(Cardinal(@Item.Height)-Cardinal(Item)=$24);
 Check(Cardinal(@Resource.Material)-Cardinal(Resource)=$18);
 FillChar(CatRaw,SizeOf(CatRaw),0);FillChar(ItemRaw,SizeOf(ItemRaw),0);
 FillChar(OtherRaw,SizeOf(OtherRaw),0);FillChar(ResourceRaw,SizeOf(ResourceRaw),0);
 List:=TList.Create;
 try
  { Native GetCount/GetItem read TCollection.FItems at +8; real pinned RTL here. }
  PSlot(Cardinal(Catalog)+8)^:=List;
  Check(Catalog.FindByID(9)=nil);Inc(Calls);
  Item.CursorID:=9;Other.CursorID:=9;List.Add(Item);List.Add(Other);
  Check(Catalog.CursorAt(0)=Item);Check(Catalog.CursorAt(1)=Other);Inc(Calls,2);
  Check(Catalog.FindByID(9)=Item);Check(Catalog.FindByID(-1)=nil);Inc(Calls,2);
  Other.CursorID:=-1;Check(Catalog.FindByID(-1)=Other);Inc(Calls);
  List.Delete(1);
  Item.Width:=-16777217;Item.Height:=2147483647;Resource.Material:=Pointer($23450000);
  for H:=0 to 1 do for C:=0 to 1 do for Icons:=0 to 1 do
   for E:=0 to 1 do for Found:=0 to 1 do for R:=0 to 1 do begin
    FillChar(Raw,SizeOf(Raw),$A5);PSlot(View)^:=Pointer(TCursorRuntimeView);
    View.Visible:=True;View.Host:=nil;View.Catalog:=nil;
    if H<>0 then View.Host:=Host;if C<>0 then View.Catalog:=Catalog;
    Catalog.UseIcons:=Icons<>0;View.Enabled:=E<>0;View.CursorIndex:=8+Found;
    Item.Resource:=nil;if R<>0 then Item.Resource:=Resource;
    Move(Raw,Saved,SizeOf(Raw));ResetEvents;View.Refresh;Inc(Calls);
    Expected:='';
    if(H<>0)and(C<>0)then begin
     Expected:='IV';Check(BoundarySelf=Host);
     if(Icons<>0)and(E<>0)then Check(LastIcon=View.CursorIndex)else Check(LastIcon=-1);
     if(Icons=0)and(E<>0)then begin
      Check(View.Visible=(Found<>0));
      if(Found<>0)and(R<>0)then begin
       Expected:='IVMWH';Check(LastMaterial=Resource.Material);
       Want:=Item.Width;Check(LastWidth=Want);Want:=Item.Height;Check(LastHeight=Want);
      end else begin Expected:='IVM';Check(LastMaterial=nil);end;
     end else Check(not View.Visible);
    end else Check(View.Visible);
    Check(Events=Expected);
    if Pos('M',Expected)=0 then Check(LastMaterial=Pointer($12345678));
    if Pos('W',Expected)=0 then begin Check(LastWidth=17);Check(LastHeight=19);end;
    for J:=0 to High(Raw)do if J<>16+$64 then Check(Raw[J]=Saved[J]);
   end;
  FillChar(Raw,SizeOf(Raw),0);PSlot(View)^:=Pointer(TCursorRuntimeView);
  ResetEvents;View.AttachCatalog(Catalog);Inc(Calls);Check(View.Catalog=Catalog);Check(Events='');
  View.AttachHost(Host);Inc(Calls);Check(View.Host=Host);Check(Events='IV');
  Catalog.UseIcons:=True;View.Enabled:=True;View.CursorIndex:=0;
  ResetEvents;TCursorView(View).SetCursorIndex(-32769);Inc(Calls);
  if Edited then begin Check(Events='');Check(View.CursorIndex=0);end
  else begin Check(Events='IV');Check(LastIcon=32767);Check(View.CursorIndex=-32769);end;
  ResetEvents;TCursorView(View).SetCursorIndex(View.CursorIndex);Inc(Calls);
  if Edited then Check(Events='IV')else Check(Events='');
  ResetEvents;TCursorView(View).SetCursorFlag(False);Inc(Calls);Check(Events='IV');Check(LastIcon=-1);
  ResetEvents;TCursorView(View).SetCursorFlag(False);Inc(Calls);Check(Events='');
  Check(Calls=76);
 finally List.Free;end;
 WriteLn('{"checks":',N,',"invocations":',Calls,',"refresh_combinations":64,"borrowed_view_constructed":false}');
end.
'''


def run_runtime(project,cfg,edited=False):
    directory=project/build.UNIT;source=directory/'CursorRuntime.pas';original=source.read_bytes()
    try:
        source.write_bytes(b'{$DEFINE CURSOR_RUNTIME_FIXTURE}\n'+original)
        (directory/'CursorRuntimeChecks.dpr').write_bytes(RUNTIME_PROGRAM.encode())
        settings=copy.deepcopy(cfg);settings.update(entry_point='CursorRuntimeChecks.dpr',output_image='CursorRuntimeChecks.exe')
        build.base.carrier_compile.compile_carrier(project,settings)
        result=subprocess.run([str(directory/'build/CursorRuntimeChecks.exe'),'1'if edited else'0'],capture_output=True,text=True,timeout=30)
        assert result.returncode==0,(result.stdout,result.stderr)
        return dict(results=json.loads(result.stdout),game_executed=False,
                    scope='Real recovered catalog lookup, attachment, refresh and scalar forwarding on owned raw buffers; real Delphi Classes list/collection methods; modeled host/material/visibility/dimension services. Exact callback order, state, borrowed layouts, unchanged bytes and short-circuit paths. No native allocation or rendering.')
    finally:source.write_bytes(original)
