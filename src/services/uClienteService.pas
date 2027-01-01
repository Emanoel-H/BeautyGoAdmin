unit uClienteService;

interface

uses
  System.SysUtils, IRepositorio, uCliente, FireDAC.Comp.Client, uClienteDAO,
  Vcl.Forms, Winapi.Windows, uEnderecoService;

type
  TClienteService = class

    private
      FDAO: Repositorio<TCliente>;
      ClienteDAO: TClienteDAO;
      EnderecoService: TEnderecoService;
      FConexao: TFDConnection;
    public
      constructor Create(AConexao: TFDConnection);
      destructor Destroy; override;

      function Salvar(ACliente: TCliente): Int64;
      procedure Excluir(ACliente: TCliente);
      function Listar(ACliente: TCliente): TFDQuery;
  end;
implementation

{ TClienteService }

constructor TClienteService.Create(AConexao: TFDConnection);
begin
  FConexao        := AConexao;
  FDAO            := TClienteDAO.Create(AConexao);
  EnderecoService := TEnderecoService.Create(AConexao);
end;

destructor TClienteService.Destroy;
begin
  EnderecoService.Free;
  inherited;
end;

procedure TClienteService.Excluir(ACliente: TCliente);
begin
  if FDAO.Existe(ACliente) then
    raise Exception.Create('Este cliente possui pedidos vinculados e não pode ser excluído.');

  FConexao.StartTransaction;
  try
    FDAO.Deletar(ACliente);
    EnderecoService.Excluir(ACliente.Endereco);

    FConexao.Commit;
  except
    on E: Exception do
    begin
      FConexao.Rollback;
      raise;
    end;
  end;
end;

function TClienteService.Listar(ACliente: TCliente): TFDQuery;
begin
  Result := FDAO.Listar(ACliente);
end;

function TClienteService.Salvar(ACliente: TCliente): Int64;
var
  iClienteId, iEnderecoId: integer;
begin
  if ACliente.Nome = '' then
    raise Exception.Create('O Cliente deve possuir um nome!');

  if ACliente.Email = '' then
    raise Exception.Create('O Cliente deve possuir um email!');

  if (ACliente.Id = 0) and (ACliente.Senha = '') then
    raise Exception.Create('O Cliente deve possuir uma senha!');

  if ACliente.Telefone = '' then
    raise Exception.Create('O Cliente deve possuir um telefone!');

  if Length(ACliente.Telefone) < 10 then
    raise Exception.Create('O número de telefone deve conter no mínimo 10 dígitos!');

  iClienteId  := ACliente.Id;
  iEnderecoId := ACliente.Endereco.Id;

  FConexao.StartTransaction;
  try
    ACliente.Endereco.Id := EnderecoService.Salvar(ACliente.Endereco);

    if ACliente.Id = 0 then
      ACliente.Id := FDAO.Inserir(ACliente)
    else
      FDAO.Atualizar(ACliente);

    FConexao.Commit;
  except
  on E: Exception do
    begin
      FConexao.Rollback;
      ACliente.Endereco.Id := iEnderecoId;
      ACliente.Id          := iClienteId;
      raise;
    end;
  end;

  Result := ACliente.Id;
end;

end.
