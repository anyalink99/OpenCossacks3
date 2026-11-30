unit GB008CC328_O1;
interface
uses Windows, Classes, Graphics, Controls, Forms, ActnList, ExtCtrls, ImgList, ComCtrls, StdCtrls, Buttons;
type
  TFormDWSDebugger = class(TForm)
    ActionList: TActionList;
    ActionDebugStepOver: TAction;
    Splitter2: TSplitter;
    ImageList: TImageList;
    ActionDebugSetBreakpoint: TAction;
    ActionDebugRun: TAction;
    ActionEditWatch: TAction;
    PanelMenu: TPanel;
    PanelToolbar2: TPanel;
    PanelToolbar1: TPanel;
    ToolBar: TToolBar;
    ToolButtonStepOver: TToolButton;
    ToolButtonDebugRun: TToolButton;
    ToolButtonBreakpoint: TToolButton;
    ToolButton1: TToolButton;
    PanelWatches: TPanel;
    Panel1: TPanel;
    ListBoxWatches: TListBox;
    PanelWatchStack: TPanel;
    Panel2: TPanel;
    ListBoxStack: TListBox;
    SpeedButtonAddStackVariable: TSpeedButton;
    SpeedButtonDeleteStackVariable: TSpeedButton;
    SpeedButtonEvaluate: TSpeedButton;
    Splitter1: TSplitter;
    ToolButtonStepInto: TToolButton;
    ActionDebugStepInto: TAction;
    ToolButton2: TToolButton;
    ActionAddStackVariable: TAction;
    ActionDeleteStackVariable: TAction;
    ActionEvaluateScript: TAction;
    ToolButtonDeleteAllBreakpoints: TToolButton;
    ToolButtonDebugger: TToolButton;
    SpeedButtonDeleteWatch: TSpeedButton;
    SpeedButtonAddWatch: TSpeedButton;
    ActionDeleteWatch: TAction;
    ActionAddWatch: TAction;
    PanelEditor: TPanel;
    CheckBoxWatches: TCheckBox;
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
  private
    FSynEdit: TCustomControl;   // TSynEdit; the debugger keeps the executing line in its Tag
    function IsBreakpoint(Line: Integer): Boolean;   // 0x8CB2E4
  end;
implementation
function TFormDWSDebugger.IsBreakpoint(Line: Integer): Boolean; begin Result := False; end;
procedure TFormDWSDebugger.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
begin
  Dec(Line);
  if Line = FSynEdit.Tag then
  begin
    Special := True;
    if IsBreakpoint(Line) then
    begin
      Special := True;
      BG := clNavy;
      FG := clRed;
    end
    else
    begin
      BG := clNavy;
      FG := clWhite;
    end;
  end
  else if IsBreakpoint(Line) then
  begin
    Special := True;
    BG := clRed;
    FG := clWhite;
  end;
end;
end.
