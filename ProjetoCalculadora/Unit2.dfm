object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 623
  ClientWidth = 992
  Color = clBtnFace
  TransparentColor = True
  TransparentColorValue = clRed
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clMenuHighlight
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Visible = True
  TextHeight = 15
  object Shape1: TShape
    Left = 200
    Top = 56
    Width = 561
    Height = 521
    Brush.Color = clBeige
  end
  object Shape2: TShape
    Left = 240
    Top = 80
    Width = 481
    Height = 105
  end
  object Label1: TLabel
    Left = 256
    Top = 104
    Width = 7
    Height = 36
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = 36
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object Label2: TLabel
    Left = 448
    Top = 104
    Width = 7
    Height = 36
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = 36
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object Label3: TLabel
    Left = 528
    Top = 104
    Width = 7
    Height = 36
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = 36
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object Button1: TButton
    Left = 240
    Top = 232
    Width = 73
    Height = 57
    Caption = '7'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clYellow
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = BtnNumeroClick
  end
  object Button2: TButton
    Left = 336
    Top = 232
    Width = 73
    Height = 57
    Caption = '8'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnClick = BtnNumeroClick
  end
  object Button3: TButton
    Left = 432
    Top = 232
    Width = 73
    Height = 57
    Caption = '9'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    OnClick = BtnNumeroClick
  end
  object Button4: TButton
    Left = 240
    Top = 312
    Width = 73
    Height = 57
    Caption = '4'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    OnClick = BtnNumeroClick
  end
  object Button5: TButton
    Left = 336
    Top = 312
    Width = 73
    Height = 57
    Caption = '5'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    OnClick = BtnNumeroClick
  end
  object Button6: TButton
    Left = 432
    Top = 312
    Width = 73
    Height = 57
    Caption = '6'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    OnClick = BtnNumeroClick
  end
  object Button7: TButton
    Left = 240
    Top = 472
    Width = 265
    Height = 57
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    OnClick = BtnNumeroClick
  end
  object Button10: TButton
    Left = 560
    Top = 232
    Width = 169
    Height = 57
    Caption = 'C'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
    OnClick = BtnClearClick
  end
  object Button11: TButton
    Left = 560
    Top = 312
    Width = 73
    Height = 57
    Caption = '/'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    OnClick = BtnOperacaoClick
  end
  object Button12: TButton
    Left = 240
    Top = 392
    Width = 73
    Height = 57
    Caption = '1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    OnClick = BtnNumeroClick
  end
  object Button13: TButton
    Left = 336
    Top = 392
    Width = 73
    Height = 57
    Caption = '2'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    OnClick = BtnNumeroClick
  end
  object Button14: TButton
    Left = 432
    Top = 392
    Width = 73
    Height = 57
    Caption = '3'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 11
    OnClick = BtnNumeroClick
  end
  object Button15: TButton
    Left = 560
    Top = 392
    Width = 73
    Height = 57
    Caption = '-'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
    OnClick = BtnOperacaoClick
  end
  object Button16: TButton
    Left = 560
    Top = 472
    Width = 73
    Height = 57
    Caption = '='
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 13
    OnClick = BtnIgualClick
  end
  object Button17: TButton
    Left = 656
    Top = 312
    Width = 73
    Height = 57
    Caption = 'X'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 14
    OnClick = BtnOperacaoClick
  end
  object Button18: TButton
    Left = 656
    Top = 392
    Width = 73
    Height = 137
    Caption = '+'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuHighlight
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 15
    OnClick = BtnOperacaoClick
  end
end
