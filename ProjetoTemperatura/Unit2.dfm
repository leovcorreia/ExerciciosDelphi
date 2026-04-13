object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 441
    Top = 212
    Width = 80
    Height = 36
    Caption = 'Resultado1'
    Color = clLime
    ParentColor = False
    Transparent = False
  end
  object Label2: TLabel
    Left = 441
    Top = 348
    Width = 80
    Height = 37
    Caption = 'Resultado2'
    Color = clLime
    ParentColor = False
    Transparent = False
  end
  object Label3: TLabel
    Left = 32
    Top = 312
    Width = 92
    Height = 15
    Caption = 'Conversao F -> C'
    Color = clHighlight
    ParentColor = False
    Transparent = False
  end
  object Label4: TLabel
    Left = 32
    Top = 168
    Width = 121
    Height = 33
    Caption = 'Conversao C -> F'
    Color = clHighlight
    ParentColor = False
    Transparent = False
  end
  object Edit1: TEdit
    Left = 32
    Top = 225
    Width = 121
    Height = 23
    Color = clBlanchedalmond
    NumbersOnly = True
    TabOrder = 0
  end
  object Button1: TButton
    Left = 224
    Top = 224
    Width = 153
    Height = 25
    Caption = 'CONVERTER PARA F'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Edit4: TEdit
    Left = 32
    Top = 361
    Width = 121
    Height = 23
    Color = clBlanchedalmond
    NumbersOnly = True
    TabOrder = 2
  end
  object Button2: TButton
    Left = 216
    Top = 360
    Width = 153
    Height = 25
    Caption = 'CONVERTER PARA C'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel1: TPanel
    Left = 184
    Top = 24
    Width = 249
    Height = 97
    Caption = 'Converter Temperatura'
    Color = clRed
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 4
  end
end
