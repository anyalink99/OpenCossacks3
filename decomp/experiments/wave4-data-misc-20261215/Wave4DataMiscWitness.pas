unit Wave4DataMiscWitness;

{$WRITEABLECONST ON}

interface

uses
  Windows, Messages, Classes, Controls, Consts, Forms;

const
  W_TB_CHECKBUTTON = WM_USER + 2; // $0402
  W_TB_PRESSBUTTON = WM_USER + 3; // $0403

type
  TWVector4f = array[0..3] of Single;
  TWCliffApply = (wcaDecreaseTwo, wcaDecreaseOne, wcaNone, wcaIncreaseOne, wcaIncreaseTwo);

  TWitnessVectorFile = class(TObject)
  public
    procedure Slot0; virtual;
    procedure Slot1; virtual;
    procedure Slot2; virtual;
    procedure Slot3; virtual;
    procedure Slot4; virtual;
    procedure Slot5; virtual;
    procedure Slot6; virtual;
    procedure Slot7; virtual;
    procedure Slot8; virtual;
    procedure Slot9; virtual;
    procedure SaveToStream(Stream: TStream); virtual;
  end;

  TWitnessOSMVectorFile = class(TWitnessVectorFile)
  public
    procedure SaveToStream(Stream: TStream); override;
  end;

  IWitnessDebugger = interface
    procedure DebugBreak;
  end;

  // TComponent instance size is 48 ($30); +908 padding places IWitnessDebugger at offset 956 ($3BC),
  // matching frmDWSDebugger.TFormDWSDebugger's exact interface offset (-956 = $FFFFFC44).
  TWitnessDebuggerForm = class(TComponent, IWitnessDebugger)
  private
    FPadTo3BC: array[0..907] of Byte;
  public
    procedure DebugBreak;
  end;

  IWitnessDynAction = interface
    procedure ExecDyn;
  end;

  // TComponent instance size is 48 ($30); +348 padding places IWitnessDynAction at offset 396 ($18C),
  // matching TntButtons.TTntSpeedButton's exact interface offset (-396 = $FFFFFE74).
  TWitnessDynButton = class(TComponent, IWitnessDynAction)
  private
    FPadTo18C: array[0..347] of Byte;
  public
    procedure ExecDyn; dynamic;
  end;

var
  // 1. System.JITEnable + 3 B DATA alignment fill (0x008F2030..0x008F2034)
  W_JITEnable: Byte = 0;
  W_NoErrMsg: Boolean = False;

  // 2. SysInit.Module: TLibModule (0x008F20BC..0x008F20D4; tail 12 B = 0x008F20C8..0x008F20D4)
  W_SysInitModule: TLibModule = (
    Next: nil;
    Instance: 0;
    CodeInstance: 0;
    DataInstance: 0;
    ResInstance: 0;
    Reserved: 0
  );

  // 3. ComCtrls.TToolButton.SetDown.DownMessage (0x008F39F0..0x008F39F8)
  W_DownMessage: array[Boolean] of Integer = (W_TB_PRESSBUTTON, W_TB_CHECKBUTTON);

  // 4. Forms.HintWindowClass (0x008F3C14..0x008F3C18)
  W_HintWindowClass: THintWindowClass = THintWindow;

  // 5. OSWGeometry.ZHmgPoint (0x008F4B14..0x008F4B24; [3] = 0x008F4B20..0x008F4B24)
  W_ZHmgPoint: TWVector4f = (0.0, 0.0, 1.0, 1.0);

  // 6. OSWFileOSM.OSMFrameName (0x008F6214..0x008F6224)
  W_OSMFrameName: array[0..15] of Char = 'FRAME 000.......';

  // 7. XDMScript.ExactSerializedType & ConvertedSerializedType (0x008FA4F8..0x008FA500)
  W_ExactSerializedType: Integer = 1;
  W_ConvertedSerializedType: Integer = 0;

  // 8-9. XTerrainData.CliffApplyToInt & IntToCliffApply + 3 B DATA alignment fills (0x008FA718..0x008FA728)
  W_CliffApplyToInt: array[TWCliffApply] of ShortInt = (-2, -1, 0, 1, 2);
  W_IntToCliffApply: array[-2..2] of TWCliffApply = (
    wcaDecreaseTwo, wcaDecreaseOne, wcaNone, wcaIncreaseOne, wcaIncreaseTwo
  );
  W_AfterCliffApply: Integer = 0;

  // 10. DDS.UseSharedDDSDecodeBuffer + 3 B DATA alignment fill (0x008FB064..0x008FB068)
  W_UseSharedDDSDecodeBuffer: Boolean = False;
  W_DDSTextureFormats: array[1..14] of Integer = (
    $8051, $8058, $8050, $8056, $803C, $8040, $8045,
    $804B, $1902, $81A5, $81A6, $8051, $881A, $8814
  );

  // 11. OSWUtils.WriteCRLFString.LineEnding (0x008FB308..0x008FB30C; high word = 0x008FB30A..0x008FB30C)
  W_LineEnding: Integer = $0A0D;

  // 12. Forms -> Classes.GlobalNameSpace pointer cell (0x008FCD40..0x008FCD44)
  W_GlobalNameSpaceCell: Pointer = @Classes.GlobalNameSpace;

  // 13. OSWCrossPlatform.OSWAllFilter (triggers System.@InitResStringImports table)
  W_OSWAllFilter: AnsiString = Consts.sAllFilter;

  W_Keep: array[0..17] of Pointer;

procedure KeepWitnessSymbols;

implementation

procedure TWitnessVectorFile.Slot0; begin end;
procedure TWitnessVectorFile.Slot1; begin end;
procedure TWitnessVectorFile.Slot2; begin end;
procedure TWitnessVectorFile.Slot3; begin end;
procedure TWitnessVectorFile.Slot4; begin end;
procedure TWitnessVectorFile.Slot5; begin end;
procedure TWitnessVectorFile.Slot6; begin end;
procedure TWitnessVectorFile.Slot7; begin end;
procedure TWitnessVectorFile.Slot8; begin end;
procedure TWitnessVectorFile.Slot9; begin end;
procedure TWitnessVectorFile.SaveToStream(Stream: TStream); begin end;

procedure TWitnessOSMVectorFile.SaveToStream(Stream: TStream);
begin
  if Stream <> nil then
    Stream.WriteBuffer(W_OSMFrameName, SizeOf(W_OSMFrameName));
end;

procedure TWitnessDebuggerForm.DebugBreak;
begin
  FPadTo3BC[0] := 0;
end;

procedure TWitnessDynButton.ExecDyn;
begin
  FPadTo18C[0] := 0;
end;

procedure KeepWitnessSymbols;
var
  O1: TWitnessOSMVectorFile;
  O2: TWitnessDebuggerForm;
  O3: TWitnessDynButton;
begin
  W_Keep[0] := @W_JITEnable;
  W_Keep[1] := @W_NoErrMsg;
  W_Keep[2] := @W_SysInitModule;
  W_Keep[3] := @W_DownMessage;
  W_Keep[4] := @W_HintWindowClass;
  W_Keep[5] := @W_ZHmgPoint;
  W_Keep[6] := @W_OSMFrameName;
  W_Keep[7] := @W_ExactSerializedType;
  W_Keep[8] := @W_ConvertedSerializedType;
  W_Keep[9] := @W_CliffApplyToInt;
  W_Keep[10] := @W_IntToCliffApply;
  W_Keep[11] := @W_AfterCliffApply;
  W_Keep[12] := @W_UseSharedDDSDecodeBuffer;
  W_Keep[13] := @W_DDSTextureFormats;
  W_Keep[14] := @W_LineEnding;
  W_Keep[15] := @W_GlobalNameSpaceCell;
  W_Keep[16] := @W_OSWAllFilter;
  W_Keep[17] := @Forms.HintWindowClass;
  if W_Keep[0] = nil then
  begin
    O1 := TWitnessOSMVectorFile.Create;
    O1.SaveToStream(nil);
    O1.Free;
    O2 := TWitnessDebuggerForm.Create(nil);
    O2.Free;
    O3 := TWitnessDynButton.Create(nil);
    O3.Free;
  end;
end;

end.
