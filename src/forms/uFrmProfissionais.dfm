object frmProfissionaisRegistrar: TfrmProfissionaisRegistrar
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Profissionais'
  ClientHeight = 699
  ClientWidth = 537
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnPrincipal: TPanel
    Left = 0
    Top = 56
    Width = 537
    Height = 643
    Align = alClient
    Color = clBlack
    Enabled = False
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 531
    ExplicitHeight = 634
    DesignSize = (
      537
      643)
    object lblName: TLabel
      Left = 14
      Top = 14
      Width = 41
      Height = 17
      Caption = 'Nome:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblBio: TLabel
      Left = 14
      Top = 189
      Width = 24
      Height = 17
      Caption = 'Bio:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblEmail: TLabel
      Left = 14
      Top = 59
      Width = 38
      Height = 17
      Caption = 'Email:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblSenha: TLabel
      Left = 14
      Top = 104
      Width = 41
      Height = 17
      Caption = 'Senha:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblTelefone: TLabel
      Left = 14
      Top = 147
      Width = 57
      Height = 17
      Caption = 'Telefone:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblCEP: TLabel
      Left = 14
      Top = 307
      Width = 27
      Height = 17
      Caption = 'CEP:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblCidade: TLabel
      Left = 14
      Top = 354
      Width = 46
      Height = 17
      Caption = 'Cidade:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblEstado: TLabel
      Left = 351
      Top = 355
      Width = 75
      Height = 17
      Caption = 'Estado (UF):'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblRaioAtendimento: TLabel
      Left = 173
      Top = 547
      Width = 169
      Height = 17
      Caption = 'Raio de Atendimento (KM):'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
      Visible = False
    end
    object lblRaioValor: TLabel
      Left = 173
      Top = 611
      Width = 148
      Height = 17
      Caption = 'Valor Raio Atendimento'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
      Visible = False
    end
    object lblLogradouro: TLabel
      Left = 14
      Top = 406
      Width = 76
      Height = 17
      Caption = 'Logradouro:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblBairro: TLabel
      Left = 351
      Top = 407
      Width = 41
      Height = 17
      Caption = 'Bairro:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblNumero: TLabel
      Left = 14
      Top = 458
      Width = 54
      Height = 17
      Caption = 'N'#250'mero:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblComplemento: TLabel
      Left = 122
      Top = 458
      Width = 91
      Height = 17
      Caption = 'Complemento:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblReferencia: TLabel
      Left = 268
      Top = 458
      Width = 68
      Height = 17
      Caption = 'Refer'#234'ncia:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object lblTipoAtendimento: TLabel
      Left = 17
      Top = 547
      Width = 117
      Height = 17
      Caption = 'Tipo Atendimento:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqClearType
      ParentColor = False
      ParentFont = False
    end
    object edtNome: TEdit
      Left = 14
      Top = 33
      Width = 392
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtValue2'
      MaxLength = 150
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 386
    end
    object mmBio: TMemo
      Left = 14
      Top = 209
      Width = 392
      Height = 89
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 5
      ExplicitWidth = 386
    end
    object edtEmail: TEdit
      Left = 14
      Top = 78
      Width = 392
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtValue2'
      MaxLength = 150
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 386
    end
    object edtSenha: TEdit
      Left = 14
      Top = 123
      Width = 141
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtValue2'
      MaxLength = 150
      ParentFont = False
      PasswordChar = '*'
      TabOrder = 2
      ExplicitWidth = 135
    end
    object edtTelefone: TEdit
      Left = 14
      Top = 166
      Width = 141
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 11
      NumbersOnly = True
      ParentFont = False
      TabOrder = 4
      OnExit = edtTelefoneExit
      ExplicitWidth = 135
    end
    object cbxMostrarSenha: TCheckBox
      Left = 179
      Top = 126
      Width = 97
      Height = 17
      Caption = 'Mostrar Senha'
      TabOrder = 3
      OnClick = cbxMostrarSenhaClick
    end
    object edtCEP: TEdit
      Left = 14
      Top = 326
      Width = 151
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 9
      NumbersOnly = True
      ParentFont = False
      TabOrder = 6
      OnExit = edtCEPExit
      ExplicitWidth = 145
    end
    object btnLocalizar: TButton
      Left = 171
      Top = 326
      Width = 65
      Height = 24
      Anchors = [akTop, akRight]
      Caption = 'Localizar'
      TabOrder = 7
      OnClick = btnLocalizarClick
      ExplicitLeft = 165
    end
    object tbRaioAtendimento: TTrackBar
      Left = 173
      Top = 570
      Width = 321
      Height = 45
      Anchors = [akLeft, akTop, akRight]
      Max = 50
      TabOrder = 8
      Visible = False
      OnChange = tbRaioAtendimentoChange
      ExplicitWidth = 315
    end
    object edtCidade: TEdit
      Left = 14
      Top = 377
      Width = 250
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 100
      ParentFont = False
      TabOrder = 9
      ExplicitWidth = 244
    end
    object edtEstado: TEdit
      Left = 351
      Top = 377
      Width = 88
      Height = 23
      Alignment = taRightJustify
      Anchors = [akLeft, akTop, akRight]
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 2
      ParentFont = False
      TabOrder = 10
      ExplicitWidth = 82
    end
    object edtLogradouro: TEdit
      Left = 14
      Top = 429
      Width = 250
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 100
      ParentFont = False
      TabOrder = 11
      ExplicitWidth = 244
    end
    object edtBairro: TEdit
      Left = 351
      Top = 429
      Width = 165
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 100
      ParentFont = False
      TabOrder = 12
      ExplicitWidth = 159
    end
    object edtNumero: TEdit
      Left = 14
      Top = 481
      Width = 84
      Height = 23
      Alignment = taRightJustify
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 5
      ParentFont = False
      TabOrder = 13
      ExplicitWidth = 78
    end
    object edtComplemento: TEdit
      Left = 122
      Top = 481
      Width = 122
      Height = 23
      Alignment = taRightJustify
      Anchors = [akLeft, akTop, akRight]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImeName = 'edtTelefone'
      MaxLength = 16
      ParentFont = False
      TabOrder = 14
      ExplicitWidth = 116
    end
    object mmReferencia: TMemo
      Left = 268
      Top = 481
      Width = 248
      Height = 60
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 15
      ExplicitWidth = 242
    end
    object cbTipoAtendimento: TComboBox
      Left = 16
      Top = 570
      Width = 139
      Height = 23
      Style = csDropDownList
      Anchors = [akLeft, akTop, akRight]
      DropDownCount = 3
      ItemIndex = 0
      TabOrder = 16
      Text = 'No Local'
      OnChange = cbTipoAtendimentoChange
      Items.Strings = (
        'No Local'
        'A Domic'#237'lio'
        'Ambos')
      ExplicitWidth = 133
    end
  end
  object tbCategorias: TToolBar
    Left = 0
    Top = 0
    Width = 537
    Height = 56
    ButtonHeight = 62
    ButtonWidth = 67
    Caption = 'tbCategorias'
    Color = 6765239
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 6765239
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Images = dmConexao.VirtualImageList1
    ParentColor = False
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 531
    object btnVoltar: TToolButton
      Left = 0
      Top = 0
      Hint = 'Voltar'
      Caption = 'btnVoltar'
      ImageIndex = 6
      ImageName = 'back'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnVoltarClick
    end
    object btnCancelar: TToolButton
      Left = 67
      Top = 0
      Hint = 'Cancelar'
      Caption = 'cancel 72'
      Enabled = False
      ImageIndex = 20
      ImageName = 'cancel 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelarClick
    end
    object btnDeletar: TToolButton
      Left = 134
      Top = 0
      Hint = 'Deletar'
      Caption = 'recycle'
      ImageIndex = 10
      ImageName = 'recycle'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDeletarClick
    end
    object btnAtualizar: TToolButton
      Left = 201
      Top = 0
      Hint = 'Editar'
      Caption = 'btnAtualizar'
      ImageIndex = 22
      ImageName = 'asterisk 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAtualizarClick
    end
    object btnInserir: TToolButton
      Left = 268
      Top = 0
      Hint = 'Inserir'
      Caption = 'btnInserir'
      ImageIndex = 19
      ImageName = 'plus 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnInserirClick
    end
    object btnPesquisar: TToolButton
      Left = 335
      Top = 0
      Hint = 'Pesquisar'
      Caption = 'btnPesquisar'
      ImageIndex = 24
      ImageName = 'search 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPesquisarClick
    end
    object btnConfirmar: TToolButton
      Left = 402
      Top = 0
      Hint = 'Confirmar'
      Caption = 'btnConfirmar'
      Enabled = False
      ImageIndex = 11
      ImageName = 'checkmark 72'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnConfirmarClick
    end
    object btnServicos: TToolButton
      Left = 469
      Top = 0
      Hint = 'Servi'#231'os Oferecidos'
      Caption = 'btnServicos'
      Enabled = False
      ImageIndex = 15
      ImageName = 'app'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnServicosClick
    end
  end
end
