object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 305
  Top = 376
  Height = 411
  Width = 475
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=C:\OB' +
      '\ob.mdb;Mode=Share Deny None;Persist Security Info=False;Jet OLE' +
      'DB:System database="";Jet OLEDB:Registry Path="";Jet OLEDB:Datab' +
      'ase Password="";Jet OLEDB:Engine Type=5;Jet OLEDB:Database Locki' +
      'ng Mode=1;Jet OLEDB:Global Partial Bulk Ops=2;Jet OLEDB:Global B' +
      'ulk Transactions=1;Jet OLEDB:New Database Password="";Jet OLEDB:' +
      'Create System Database=False;Jet OLEDB:Encrypt Database=False;Je' +
      't OLEDB:Don'#39't Copy Locale on Compact=False;Jet OLEDB:Compact Wit' +
      'hout Replica Repair=False;Jet OLEDB:SFP=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 24
    Top = 8
  end
  object QuerySP: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    BeforeDelete = QuerySPBeforeDelete
    AfterScroll = QuerySPAfterScroll
    Parameters = <>
    SQL.Strings = (
      'select '#1057#1055' from '#1057#1055' order by '#1057#1055)
    Left = 8
    Top = 56
  end
  object QueryCountRab: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      'select count(*) as cc from '#1056#1072#1073#1086#1090#1085#1080#1082#1080' where '#1057#1055' like :sp')
    Left = 112
    Top = 48
  end
  object QueryRab: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    BeforeDelete = QueryRabBeforeDelete
    AfterScroll = QueryRabAfterScroll
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      'select * from '#1056#1072#1073#1086#1090#1085#1080#1082#1080' where '#1057#1055' like :sp order by '#1060#1048#1054)
    Left = 24
    Top = 128
    object QueryRabDSDesigner: TWideStringField
      FieldName = #1060#1048#1054
      Size = 255
    end
    object QueryRabDSDesigner2: TWideStringField
      FieldName = #1057#1055
      Size = 255
    end
    object QueryRabDSDesigner3: TAutoIncField
      FieldName = #1050#1086#1076
      ReadOnly = True
    end
    object QueryRabDSDesigner4: TWideStringField
      FieldName = #1044#1077#1087#1072#1088#1090#1072#1084#1077#1085#1090
      Size = 255
    end
    object QueryRabDSDesigner5: TWideStringField
      FieldName = #1076#1086#1083#1078#1085#1086#1089#1090#1100
      Size = 255
    end
    object QueryRabDSDesigner6: TWideStringField
      FieldName = #1089#1083#1091#1078#1077#1073#1085#1099#1081' '#1090#1077#1083#1077#1092#1086#1085
      Size = 255
    end
    object QueryRabDSDesigner7: TWideStringField
      FieldName = #1084#1077#1089#1090#1086#1087#1086#1083#1086#1078#1077#1085#1080#1077
      Size = 255
    end
    object QueryRabDSDesigner8: TWideStringField
      FieldName = #1086#1073#1103#1079#1072#1090#1077#1083#1100#1089#1090#1074#1086
      Size = 255
    end
  end
  object QueryPhones: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'fio'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      
        'select '#1057#1055', '#1060#1048#1054', '#1052#1086#1076#1077#1083#1100', '#1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081', '#1057#1077#1088#1080#1081#1085#1099#1081' from '#1058#1077#1083#1077#1092#1086#1085#1099' wher' +
        'e '#1057#1055' like :sp and '#1060#1048#1054' like :fio order by '#1052#1086#1076#1077#1083#1100)
    Left = 32
    Top = 208
    object QueryPhonesDSDesigner: TWideStringField
      FieldName = #1057#1055
      Size = 255
    end
    object QueryPhonesDSDesigner2: TWideStringField
      FieldName = #1060#1048#1054
      Size = 255
    end
    object QueryPhonesDSDesigner3: TWideStringField
      FieldName = #1052#1086#1076#1077#1083#1100
      Size = 255
    end
    object QueryPhonesDSDesigner4: TWideStringField
      FieldName = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081
      Size = 255
    end
    object QueryPhonesDSDesigner5: TWideStringField
      FieldName = #1057#1077#1088#1080#1081#1085#1099#1081
      Size = 255
    end
  end
  object QueryCountPhones: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'sp'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'fio'
        Attributes = [paNullable]
        DataType = ftFixedChar
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      
        'select count(*)  as cc from '#1058#1077#1083#1077#1092#1086#1085#1099' where '#1057#1055' like :sp and '#1060#1048#1054' l' +
        'ike :fio')
    Left = 112
    Top = 136
    object QueryCountPhonescc: TIntegerField
      FieldName = 'cc'
    end
  end
  object QueryModels: TADOQuery
    Connection = ADOConnection1
    AfterPost = QueryModelsAfterPost
    Parameters = <>
    SQL.Strings = (
      'select '#1052#1086#1076#1077#1083#1100' from '#1052#1086#1076#1077#1083#1080' order by '#1052#1086#1076#1077#1083#1100)
    Left = 24
    Top = 256
    object QueryModelsDSDesigner: TWideStringField
      FieldName = #1052#1086#1076#1077#1083#1100
      Size = 255
    end
  end
end
