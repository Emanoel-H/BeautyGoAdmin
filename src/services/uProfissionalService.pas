unit uProfissionalService;

interface
uses
  System.SysUtils, IRepositorio, uProfissional, FireDAC.Comp.Client, uProfissionalDAO,
  Vcl.Forms, Winapi.Windows, uServicoOferecido, uEnderecoService;
type
  TProfissionalService = class
    private
      FDAO: Repositorio<TProfissional>;
      ProfissionalDAO: TProfissionalDAO;
      EnderecoService: TEnderecoService;
      FConexao: TFDConnection;
    public
      constructor Create(AConexao: TFDConnection);
      destructor Destroy; override;

      function Salvar(AProfissional: TProfissional): Int64; overload;
      procedure Excluir(AProfissional: TProfissional); overload;
      function Listar(AProfissional: TProfissional): TFDQuery; overload;

      procedure Salvar(AServico: TServicoOferecido); overload;
      procedure Excluir(AServico: TServicoOferecido); overload;
      function Listar(AServico: TServicoOferecido): TFDQuery; overload;

  end;
implementation

{ TProfissionalService }

constructor TProfissionalService.Create(AConexao: TFDConnection);
var
  DAO: TProfissionalDAO;
begin
  FConexao        := AConexao;
  DAO             := TProfissionalDAO.Create(AConexao);
  FDAO            := DAO;
  ProfissionalDAO := DAO;
  EnderecoService := TEnderecoService.Create(AConexao);
end;

destructor TProfissionalService.Destroy;
begin
  EnderecoService.Free;
  inherited;
end;

procedure TProfissionalService.Excluir(AProfissional: TProfissional);
begin
  if FDAO.Existe(AProfissional) then
    raise Exception.Create('Este profissional possui serviços vinculados e não pode ser excluída.');

  FConexao.StartTransaction;
  try
    FDAO.Deletar(AProfissional);
    EnderecoService.Excluir(AProfissional.Endereco);

    FConexao.Commit;
  except
    on E: Exception do
    begin
      FConexao.Rollback;
      raise;
    end;
  end;
end;

procedure TProfissionalService.Excluir(AServico: TServicoOferecido);
begin
  ProfissionalDAO.DeletarServico(AServico.Id);
end;

function TProfissionalService.Listar(AServico: TServicoOferecido): TFDQuery;
begin
  Result := ProfissionalDAO.ListarServicos(AServico);
end;

function TProfissionalService.Listar(AProfissional: TProfissional): TFDQuery;
begin
  Result := FDAO.Listar(AProfissional);
end;

function TProfissionalService.Salvar(AProfissional: TProfissional): Int64;
var
  iProfissionalId, iEnderecoId: integer;
begin
  if AProfissional.Nome = '' then
    raise Exception.Create('O Profissional deve possuir um nome!');

  if AProfissional.Email = '' then
    raise Exception.Create('O Profissional deve possuir um email!');

  if (AProfissional.Id = 0) and (AProfissional.Senha = '') then
    raise Exception.Create('O Profissional deve possuir uma senha!');

  if AProfissional.Telefone = '' then
    raise Exception.Create('O Profissional deve possuir um telefone!');

  if AProfissional.Atendimento = '' then
    raise Exception.Create('Informe o tipo de atendimento do Profissional!');

  if Length(AProfissional.Telefone) < 10 then
    raise Exception.Create('O número de telefone deve conter no mínimo 10 dígitos!');

  if (AProfissional.RaioAtendimentoKm <= 0) and (AProfissional.Atendimento <> 'local') then
    raise Exception.Create('O raio de atendimento do Profissional deve ser maior que 0!');

  iProfissionalId := AProfissional.Id;
  iEnderecoId     := AProfissional.Endereco.Id;

  FConexao.StartTransaction;
  try
    AProfissional.Endereco.Id := EnderecoService.Salvar(AProfissional.Endereco);

    if AProfissional.Id = 0 then
      AProfissional.Id := FDAO.Inserir(AProfissional)
    else
      FDAO.Atualizar(AProfissional);

    FConexao.Commit;
  except
    on E: Exception do
    begin
      FConexao.Rollback;
      AProfissional.Id          := iProfissionalId;
      AProfissional.Endereco.Id := iEnderecoId;
      raise;
    end;
  end;

  Result := AProfissional.Id;
end;

procedure TProfissionalService.Salvar(AServico: TServicoOferecido);
begin
  if AServico.ProfissionalId = 0 then
    raise Exception.Create('O Serviço deve possuir um profissional!');

  if AServico.CategoriaId = 0 then
    raise Exception.Create('O Serviço deve possuir uma categoria!');

  if ProfissionalDAO.ExisteServico(AServico) then
    raise Exception.Create('Esse serviço já existe!');

  if AServico.Id = 0 then
    ProfissionalDAO.InserirServico(AServico)
  else
    ProfissionalDAO.AtualizarServico(AServico);
end;

end.
