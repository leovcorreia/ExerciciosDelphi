object FRMFormulario: TFRMFormulario
  Left = 0
  Top = 0
  Caption = 'FRMFormulario'
  ClientHeight = 584
  ClientWidth = 969
  Color = clMenuHighlight
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OnKeyDown = TeclaESC
  OnShow = FormShow
  TextHeight = 15
  object Shape1: TShape
    Left = 144
    Top = 48
    Width = 705
    Height = 425
  end
  object Shape2: TShape
    Left = 192
    Top = 128
    Width = 609
    Height = 9
    Brush.Color = clSkyBlue
  end
  object Label1: TLabel
    Left = 312
    Top = 82
    Width = 354
    Height = 40
    Caption = 'FORMUL'#193'RIO DE CLIENTE'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -29
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 184
    Top = 183
    Width = 55
    Height = 25
    Caption = 'Nome:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 192
    Top = 285
    Width = 36
    Height = 25
    Caption = 'CPF:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 452
    Top = 285
    Width = 174
    Height = 25
    Caption = 'Data de Nascimento:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 257
    Top = 401
    Width = 25
    Height = 20
    Caption = 'ESC'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Button1: TButton
    Left = 288
    Top = 383
    Width = 129
    Height = 33
    Cursor = crHandPoint
    Caption = 'Voltar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = Back
  end
  object EditName: TEdit
    Left = 264
    Top = 180
    Width = 529
    Height = 40
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnKeyPress = ProximoCampo
  end
  object DateTimePicker1: TDateTimePicker
    Left = 632
    Top = 276
    Width = 161
    Height = 40
    Date = 46121.000000000000000000
    Time = 0.733840208333276700
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnKeyPress = ProximoCampo
  end
  object MaskEdit1: TMaskEdit
    Left = 264
    Top = 276
    Width = 177
    Height = 40
    EditMask = '999.999.999-99;0;_'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = []
    MaxLength = 14
    ParentFont = False
    TabOrder = 2
    Text = ''
    OnClick = MaskEdit1Click
    OnKeyPress = ProximoCampo
  end
  object Button2: TButton
    Left = 560
    Top = 371
    Width = 145
    Height = 50
    Cursor = crHandPoint
    Caption = 'SALVAR'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    OnClick = SaveClient
  end
end
