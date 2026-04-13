object DataModule1: TDataModule1
  Height = 548
  Width = 767
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=mobiage'
      'User_Name=mobiage'
      
        'Password=77726F981F568BA3348E3BD5F65D6D9F8E618C7C21FBEE2AAEE8656' +
        'A4E68E437'
      'Server=172.16.100.238'
      'Port=7777'
      'DriverID=PG')
    Left = 144
    Top = 136
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 120
    Top = 344
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    VendorLib = 'C:\ProjetosSG22\Delphi-Projetos\ProjetoCRUD\DLLs\libpq.dll'
    Left = 128
    Top = 432
  end
  object FDQuerySelectAllClients: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      '')
    Left = 344
    Top = 144
  end
  object FDQueryDmlClient: TFDQuery
    Connection = FDConnection1
    Left = 344
    Top = 240
  end
  object DataSourceDmlClient: TDataSource
    DataSet = FDQueryDmlClient
    Left = 504
    Top = 232
  end
  object DataSourceSelectAllClients: TDataSource
    DataSet = FDQuerySelectAllClients
    Left = 504
    Top = 144
  end
  object FDQuerySelectClientById: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      '')
    Left = 344
    Top = 64
  end
  object DataSourceSelectClientById: TDataSource
    DataSet = FDQuerySelectClientById
    Left = 512
    Top = 64
  end
end
