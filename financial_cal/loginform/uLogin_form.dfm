object Login: TLogin
  Left = 0
  Top = 0
  AutoSize = True
  Caption = 'Login'
  ClientHeight = 529
  ClientWidth = 1019
  Color = clDarkred
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object Image_login: TImage
    Left = 0
    Top = 0
    Width = 513
    Height = 529
  end
  object Label1: TLabel
    Left = 699
    Top = 8
    Width = 288
    Height = 46
    Caption = 'Please login'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -40
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 699
    Top = 60
    Width = 112
    Height = 27
    Caption = 'Password'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -24
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 528
    Top = 495
    Width = 264
    Height = 23
    Caption = '(C) Afanasii Mironenko'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -20
    Font.Name = 'Courier New'
    Font.Style = [fsItalic]
    ParentFont = False
  end
  object Button1: TButton
    Left = 841
    Top = 101
    Width = 170
    Height = 32
    Caption = 'OK'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 944
    Top = 493
    Width = 75
    Height = 25
    Caption = 'Exit'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnClick = Button2Click
  end
  object Edit_pasword: TEdit
    Left = 817
    Top = 60
    Width = 194
    Height = 35
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Courier New'
    Font.Style = [fsItalic]
    ParentFont = False
    TabOrder = 2
  end
end
