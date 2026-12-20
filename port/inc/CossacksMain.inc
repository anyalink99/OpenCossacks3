{ Main block of the program, inside "with FileIO do" (0x008F1AF0..0x008F1B6A). Names of other units' routines and
  globals follow the ported units; see .local/port/needs_summary.md (integrator needs) for the pending ones. }
      SetBaseDirectory(ExtractFilePath(Application.ExeName), False);   { OSWApplicationFileIO 0x004C3C90 }
      Application.Initialize;
      RestartExeName := Application.ExeName;                           { XProject 0x00905140 }
      SetApplicationTitle(Application, 'Cossacks III');                { WinMain 0x008F0AD4 }
      Application.CreateForm(TMainForm, MainForm);                     { WinMain.MainForm 0x00906068 }
      if MainForm.Project <> nil then                                  { TMainForm field +0x2FC (FProject) }
        Application.Run;
