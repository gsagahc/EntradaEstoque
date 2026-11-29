object FrmQuantidade: TFrmQuantidade
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Quantidade'
  ClientHeight = 91
  ClientWidth = 188
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object NumEdtQuant: TNumEdit
    Left = 32
    Top = 24
    Width = 121
    Height = 23
    TabOrder = 0
    Text = '0'
    Numerico = True
  end
  object BitBtn1: TBitBtn
    Left = 40
    Top = 53
    Width = 97
    Height = 33
    Caption = 'OK'
    TabOrder = 1
    OnClick = BitBtn1Click
  end
end
