object Form4: TForm4
  Left = 0
  Top = 0
  Caption = 'Form4'
  ClientHeight = 612
  ClientWidth = 910
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object Shape1: TShape
    Left = 184
    Top = 56
    Width = 313
    Height = 513
    Brush.Color = clGray
  end
  object vermelho: TShape
    Left = 264
    Top = 104
    Width = 153
    Height = 121
    Shape = stCircle
  end
  object amarelo: TShape
    Left = 264
    Top = 256
    Width = 153
    Height = 121
    Shape = stCircle
  end
  object verde: TShape
    Left = 264
    Top = 416
    Width = 153
    Height = 121
    Shape = stCircle
  end
  object Button1: TButton
    Left = 584
    Top = 216
    Width = 281
    Height = 129
    Cursor = crHandPoint
    Caption = 'INICIAR'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -64
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = IniciarTimer
  end
  object Button2: TButton
    Left = 616
    Top = 400
    Width = 209
    Height = 81
    Cursor = crHandPoint
    Caption = 'PARAR'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -37
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnClick = StopTimer
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = TimerSemaforo
    Left = 544
    Top = 152
  end
end
