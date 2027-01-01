unit uFrmProfissionais;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, System.Math,
  Vcl.ExtCtrls, System.RegularExpressions, System.StrUtils, uProfissional, uProfissionalService,
  uDmConexao, Vcl.NumberBox, System.Net.HttpClient, System.JSON, System.NetEncoding, uGeocodingService;

type
  TfrmProfissionaisRegistrar = class(TForm)
    pnPrincipal: TPanel;
    lblName: TLabel;
    lblBio: TLabel;
    edtNome: TEdit;
    mmBio: TMemo;
    tbCategorias: TToolBar;
    btnVoltar: TToolButton;
    btnCancelar: TToolButton;
    btnDeletar: TToolButton;
    btnAtualizar: TToolButton;
    btnInserir: TToolButton;
    btnPesquisar: TToolButton;
    btnConfirmar: TToolButton;
    lblEmail: TLabel;
    edtEmail: TEdit;
    lblSenha: TLabel;
    edtSenha: TEdit;
    lblTelefone: TLabel;
    edtTelefone: TEdit;
    btnServicos: TToolButton;
    cbxMostrarSenha: TCheckBox;
    edtCEP: TEdit;
    lblCEP: TLabel;
    btnLocalizar: TButton;
    lblCidade: TLabel;
    lblEstado: TLabel;
    lblRaioAtendimento: TLabel;
    tbRaioAtendimento: TTrackBar;
    lblRaioValor: TLabel;
    edtCidade: TEdit;
    edtEstado: TEdit;
    lblLogradouro: TLabel;
    edtLogradouro: TEdit;
    lblBairro: TLabel;
    edtBairro: TEdit;
    lblNumero: TLabel;
    edtNumero: TEdit;
    lblComplemento: TLabel;
    edtComplemento: TEdit;
    lblReferencia: TLabel;
    mmReferencia: TMemo;
    cbTipoAtendimento: TComboBox;
    lblTipoAtendimento: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVoltarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnDeletarClick(Sender: TObject);
    procedure btnInserirClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbxMostrarSenhaClick(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure btnLocalizarClick(Sender: TObject);
    procedure btnServicosClick(Sender: TObject);
    procedure edtTelefoneExit(Sender: TObject);
    procedure tbRaioAtendimentoChange(Sender: TObject);
    procedure edtCEPExit(Sender: TObject);
    procedure cbTipoAtendimentoChange(Sender: TObject);
  private
    { Private declarations }
    Profissional: TProfissional;
    Service: TProfissionalService;
    GeocodingService: TGeocodingService;
    EnderecoResponse: TEnderecoResponse;
    function FormatarTelefone(sTelefone: string): string;
    procedure estadoInicial;
    procedure estadoEdicao;
    procedure estadoPesquisar;
    procedure limparCampos;
    procedure atualizarCamposRaio;
  public
    { Public declarations }
    procedure recebeProfissional(AProfissional: TProfissional);
  end;

var
  frmProfissionaisRegistrar: TfrmProfissionaisRegistrar;
const
  TIPOS_ATENDIMENTOS: array[0..2] of string = ('local', 'a_domicilio', 'ambos');

implementation

uses
  uFrmProfissionaisPesquisar, uFrmServicosPesquisar;

{$R *.dfm}

{ TfrmProfissionaisRegistrar }

procedure TfrmProfissionaisRegistrar.atualizarCamposRaio;
var
  bDomicilio: boolean;
begin
  bDomicilio                 := cbTipoAtendimento.ItemIndex <> 0;
  lblRaioAtendimento.Visible := bDomicilio;
  tbRaioAtendimento.Visible  := bDomicilio;
  lblRaioValor.Visible       := bDomicilio;
end;

procedure TfrmProfissionaisRegistrar.btnAtualizarClick(Sender: TObject);
begin
  estadoEdicao;
end;

procedure TfrmProfissionaisRegistrar.btnCancelarClick(Sender: TObject);
begin
  limparCampos;
  estadoInicial;
end;

procedure TfrmProfissionaisRegistrar.btnConfirmarClick(Sender: TObject);
begin
  Profissional.Nome                 := trim(edtNome.Text);
  Profissional.Bio                  := trim(mmBio.Text);
  Profissional.Email                := trim(edtEmail.Text);
  Profissional.Telefone             := TRegEx.Replace(trim(edtTelefone.Text), '\D', '');
  Profissional.Senha                := trim(edtSenha.Text);
  Profissional.Endereco.Cep         := TRegEx.Replace(trim(edtCEP.Text), '\D', '');
  Profissional.Endereco.Logradouro  := trim(edtLogradouro.Text);
  Profissional.Endereco.Bairro      := trim(edtBairro.Text);
  Profissional.Endereco.Estado      := trim(edtEstado.Text);
  Profissional.Endereco.Cidade      := trim(edtCidade.Text);
  Profissional.Endereco.Numero      := trim(edtNumero.Text);
  Profissional.Endereco.Complemento := trim(edtComplemento.Text);
  Profissional.Endereco.Referencia  := trim(mmReferencia.Text);

  if cbTipoAtendimento.ItemIndex >= 0 then
    Profissional.Atendimento := TIPOS_ATENDIMENTO[cbTipoAtendimento.ItemIndex]
  else
    Profissional.Atendimento := '';

  if cbTipoAtendimento.ItemIndex > 0 then
    Profissional.RaioAtendimentoKm := tbRaioAtendimento.Position
  else
    Profissional.RaioAtendimentoKm := 0;

  try
    Profissional.Id := Service.Salvar(Profissional);
    estadoInicial;
  except
    on E: Exception do
    begin
      Application.MessageBox(PChar(E.Message), 'Atenção!', MB_OK + MB_ICONWARNING)
    end;
  end;
end;

procedure TfrmProfissionaisRegistrar.btnDeletarClick(Sender: TObject);
begin
  if MessageBox(Handle, PChar('Tem certeza que deseja excluir esse Profissional?'), PChar('Atenção!'), MB_YESNO + MB_ICONQUESTION) = IDYES then
  begin
    try
      Service.Excluir(Profissional);
      limparCampos;
      estadoInicial;
    except
      on E: Exception do
      begin
        Application.MessageBox(PChar(E.Message), 'Atenção!', MB_OK + MB_ICONWARNING)
      end;
    end;
  end;
end;

procedure TfrmProfissionaisRegistrar.btnInserirClick(Sender: TObject);
begin
  limparCampos;
  estadoEdicao;
end;

procedure TfrmProfissionaisRegistrar.btnLocalizarClick(Sender: TObject);
begin
  try
    EnderecoResponse                 := GeocodingService.Geocodificar(edtCEP.Text);

    Profissional.Endereco.Cep        := EnderecoResponse.sCep;
    Profissional.Endereco.Cidade     := EnderecoResponse.sCidade;
    Profissional.Endereco.Estado     := EnderecoResponse.sEstado;
    Profissional.Endereco.Bairro     := EnderecoResponse.sBairro;
    Profissional.Endereco.Logradouro := EnderecoResponse.sLogradouro;
    Profissional.Endereco.Latitude   := EnderecoResponse.dLatitude;
    Profissional.Endereco.Longitude  := EnderecoResponse.dLongitude;
    Profissional.Endereco.CodigoIBGE := EnderecoResponse.iCodigoIBGE;

    edtCidade.Text     := Profissional.Endereco.Cidade;
    edtEstado.Text     := Profissional.Endereco.Estado;
    edtLogradouro.Text := Profissional.Endereco.Logradouro;
    edtBairro.Text     := Profissional.Endereco.Bairro;
  except
    on E: Exception do
    begin
      Application.MessageBox(PChar(E.Message), 'Atenção!', MB_OK + MB_ICONWARNING)
    end;
  end;
end;

procedure TfrmProfissionaisRegistrar.btnPesquisarClick(Sender: TObject);
begin
  if frmProfissionaisPesquisar = nil then
  begin
    frmProfissionaisPesquisar := TFrmProfissionaisPesquisar.Create(Self);
    frmProfissionaisPesquisar.ShowModal;

    if Profissional.Id <> 0 then
      estadoPesquisar;
  end;
end;

procedure TfrmProfissionaisRegistrar.btnServicosClick(Sender: TObject);
begin
  if (frmServicosPesquisar = nil) and (Profissional.Id <> 0) then
  begin
    frmServicosPesquisar                                 := TFrmServicosPesquisar.Create(Self);
    frmServicosPesquisar.ServicoOferecido.ProfissionalId := Profissional.Id;
    frmServicosPesquisar.ShowModal;
  end;
end;

procedure TfrmProfissionaisRegistrar.btnVoltarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmProfissionaisRegistrar.cbTipoAtendimentoChange(Sender: TObject);
begin
  atualizarCamposRaio;
end;

procedure TfrmProfissionaisRegistrar.cbxMostrarSenhaClick(Sender: TObject);
begin
  if cbxMostrarSenha.Checked then
    edtSenha.PasswordChar := #0
  else
    edtSenha.PasswordChar := '*';
end;

procedure TfrmProfissionaisRegistrar.edtCEPExit(Sender: TObject);
var
  sCep: string;
begin
  sCep := TRegEx.Replace(edtCep.Text, '\D', '');
  if pnPrincipal.Enabled and (sCep.Length = 8) and (sCep <> Profissional.Endereco.Cep) then
    btnLocalizar.Click;
end;

procedure TfrmProfissionaisRegistrar.edtTelefoneExit(Sender: TObject);
begin
  edtTelefone.Text := FormatarTelefone(edtTelefone.Text);
end;

procedure TfrmProfissionaisRegistrar.estadoEdicao;
begin
  btnAtualizar.Enabled := false;
  btnInserir.Enabled   := false;
  btnDeletar.Enabled   := false;
  btnPesquisar.Enabled := false;
  btnCancelar.Enabled  := true;
  btnConfirmar.Enabled := true;
  pnPrincipal.Enabled  := true;

  edtNome.SetFocus;
end;

procedure TfrmProfissionaisRegistrar.estadoInicial;
begin
  btnAtualizar.Enabled := false;
  btnInserir.Enabled   := true;
  btnDeletar.Enabled   := false;
  btnPesquisar.Enabled := true;
  btnCancelar.Enabled  := false;
  btnConfirmar.Enabled := false;
  pnPrincipal.Enabled  := false;

  if Profissional.Id <> 0 then
    btnServicos.Enabled  := true
  else
    btnServicos.Enabled  := false;
end;

procedure TfrmProfissionaisRegistrar.estadoPesquisar;
begin
  btnAtualizar.Enabled := true;
  btnInserir.Enabled   := false;
  btnDeletar.Enabled   := true;
  btnPesquisar.Enabled := false;
  btnCancelar.Enabled  := true;
  btnConfirmar.Enabled := false;
  btnServicos.Enabled  := true;
  pnPrincipal.Enabled  := false;
end;

function TfrmProfissionaisRegistrar.FormatarTelefone(sTelefone: string): string;
var
  sPattern: string;
begin
  sTelefone := TRegEx.Replace(sTelefone, '\D', '');
  sPattern  := IfThen(sTelefone.Length = 11, '(\d{2})(\d{5})(\d{4})', '(\d{2})(\d{4})(\d{4})');

  Result := TRegEx.Replace(sTelefone, sPattern, '($1) $2-$3');
end;

procedure TfrmProfissionaisRegistrar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if Parent <> nil then
  begin
    Action := caNone;
    Exit;
  end;

  try
    Profissional.Free;
    Service.Free;
    GeocodingService.Free;
  finally
    Action                    := caFree;
    frmProfissionaisRegistrar := nil;
  end;
end;

procedure TfrmProfissionaisRegistrar.FormCreate(Sender: TObject);
begin
  Profissional     := TProfissional.Create;
  Service          := TProfissionalService.Create(dmConexao.FDConnection);
  GeocodingService := TGeocodingService.Create;
end;

procedure TfrmProfissionaisRegistrar.FormShow(Sender: TObject);
begin
  btnVoltar.Visible := Parent = nil;
  estadoInicial;
end;

procedure TfrmProfissionaisRegistrar.limparCampos;
begin
  Profissional.Id                   := 0;
  Profissional.Nome                 := '';
  Profissional.Bio                  := '';
  Profissional.Telefone             := '';
  Profissional.Email                := '';
  Profissional.Senha                := '';
  Profissional.Codigo               := '';
  Profissional.RaioAtendimentoKm    := 0;
  Profissional.Endereco.Id          := 0;
  Profissional.Endereco.CodigoIBGE  := 0;
  Profissional.Endereco.Latitude    := 0;
  Profissional.Endereco.Longitude   := 0;
  Profissional.Endereco.Complemento := '';
  Profissional.Endereco.Cep         := '';
  Profissional.Endereco.Logradouro  := '';
  Profissional.Endereco.Bairro      := '';
  Profissional.Endereco.Cidade      := '';
  Profissional.Endereco.Estado      := '';
  Profissional.Endereco.Numero      := '';
  Profissional.Endereco.Referencia  := '';
  Profissional.Atendimento          := '';

  edtNome.Text                      := '';
  edtEmail.Text                     := '';
  edtSenha.Text                     := '';
  edtTelefone.Text                  := '';
  edtCEP.Text                       := '';
  edtLogradouro.Text                := '';
  edtCidade.Text                    := '';
  edtEstado.Text                    := '';
  edtNumero.Text                    := '';
  edtComplemento.Text               := '';
  edtBairro.Text                    := '';
  tbRaioAtendimento.Position        := 10;
  cbTipoAtendimento.ItemIndex       := 1;

  atualizarCamposRaio;

  mmReferencia.Clear;
  mmBio.Clear;
end;

procedure TfrmProfissionaisRegistrar.recebeProfissional(
  AProfissional: TProfissional);
begin
  edtSenha.Text := '';

  Profissional.Id                   := AProfissional.Id;
  Profissional.Nome                 := AProfissional.Nome;
  Profissional.Bio                  := AProfissional.Bio;
  Profissional.Email                := AProfissional.Email;
  Profissional.Telefone             := AProfissional.Telefone;
  Profissional.Endereco.Id          := AProfissional.Endereco.Id;
  Profissional.Endereco.Complemento := AProfissional.Endereco.Complemento;
  Profissional.Endereco.Cep         := AProfissional.Endereco.Cep;
  Profissional.Endereco.Latitude    := AProfissional.Endereco.Latitude;
  Profissional.Endereco.Longitude   := AProfissional.Endereco.Longitude;
  Profissional.Endereco.Logradouro  := AProfissional.Endereco.Logradouro;
  Profissional.Endereco.Bairro      := AProfissional.Endereco.Bairro;
  Profissional.Endereco.Cidade      := AProfissional.Endereco.Cidade;
  Profissional.Endereco.Estado      := AProfissional.Endereco.Estado;
  Profissional.Endereco.Numero      := AProfissional.Endereco.Numero;
  Profissional.Endereco.CodigoIBGE  := AProfissional.Endereco.CodigoIBGE;
  Profissional.Endereco.Referencia  := AProfissional.Endereco.Referencia;
  Profissional.RaioAtendimentoKm    := AProfissional.RaioAtendimentoKm;
  Profissional.Atendimento          := AProfissional.Atendimento;

  edtNome.Text                      := Profissional.Nome;
  edtEmail.Text                     := Profissional.Email;
  edtTelefone.Text                  := FormatarTelefone(Profissional.Telefone);
  mmBio.Text                        := Profissional.Bio;
  tbRaioAtendimento.Position        := Round(Profissional.RaioAtendimentoKm);
  edtCEP.Text                       := Profissional.Endereco.Cep;
  edtCidade.Text                    := Profissional.Endereco.Cidade;
  edtEstado.Text                    := Profissional.Endereco.Estado;
  edtLogradouro.Text                := Profissional.Endereco.Logradouro;
  edtBairro.Text                    := Profissional.Endereco.Bairro;
  edtNumero.Text                    := Profissional.Endereco.Numero;
  edtComplemento.Text               := Profissional.Endereco.Complemento;
  cbTipoAtendimento.ItemIndex       := IndexStr(Profissional.Atendimento, TIPOS_ATENDIMENTO);
  mmReferencia.Text                 := Profissional.Endereco.Referencia;

  if cbTipoAtendimento.ItemIndex < 0 then
    cbTipoAtendimento.ItemIndex := 1;

  atualizarCamposRaio;
end;

procedure TfrmProfissionaisRegistrar.tbRaioAtendimentoChange(Sender: TObject);
begin
  lblRaioValor.Caption := Format('Atende até %d km do Endereço', [tbRaioAtendimento.Position]);
end;

end.
