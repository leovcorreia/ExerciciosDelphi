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
    Left = 296
    Top = 264
    Width = 33
    Height = 15
    Caption = 'Meses'
    Color = clYellow
    ParentColor = False
    Transparent = False
  end
  object Label2: TLabel
    Left = 387
    Top = 264
    Width = 22
    Height = 15
    Caption = 'Dias'
    Color = clYellow
    ParentColor = False
    Transparent = False
  end
  object Label3: TLabel
    Left = 224
    Top = 264
    Width = 27
    Height = 15
    Caption = 'Anos'
    Color = clYellow
    ParentColor = False
    Transparent = False
  end
  object Label4: TLabel
    Left = 128
    Top = 99
    Width = 66
    Height = 15
    Caption = 'Insira a data:'
  end
  object Label5: TLabel
    Left = 208
    Top = 233
    Width = 69
    Height = 15
    Caption = '                       '
    Color = clAquamarine
    ParentColor = False
    Transparent = False
  end
  object Label6: TLabel
    Left = 280
    Top = 233
    Width = 69
    Height = 15
    Caption = '                       '
    Color = clAquamarine
    ParentColor = False
    Transparent = False
  end
  object Label7: TLabel
    Left = 359
    Top = 233
    Width = 69
    Height = 15
    Caption = '                       '
    Color = clAquamarine
    ParentColor = False
    Transparent = False
  end
  object Edit1: TEdit
    Left = 200
    Top = 96
    Width = 169
    Height = 23
    TabOrder = 0
  end
  object Button1: TButton
    Left = 208
    Top = 152
    Width = 185
    Height = 65
    Caption = 'Calcular'
    TabOrder = 1
    OnClick = Button1Click
  end
end
