inherited FrmBuscarProdutos: TFrmBuscarProdutos
  Caption = 'FrmBuscarProdutos'
  StyleElements = [seFont, seClient, seBorder]
  OnShow = FormShow
  TextHeight = 13
  inherited Panel1: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel2: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited Label1: TLabel
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited EditNome: TEdit
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited ButtonBuscar: TButton
      OnClick = ButtonBuscarClick
    end
    inherited ButtonVoltar: TButton
      OnClick = ButtonVoltarClick
    end
  end
end
