unit uProfissionalDAO;

interface
uses
  System.SysUtils, IRepositorio, uProfissional, uServicoOferecido, System.Generics.Collections, uDmConexao,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param, FireDAC.Phys.PG, DB,
  Classes, System.RegularExpressions, System.StrUtils;
type
  TProfissionalDAO = class(TInterfacedObject, IRepositorio.Repositorio<TProfissional>)
    private
      FConexao: TFDConnection;
    public
      constructor Create(AConexao: TFDConnection);

    function Inserir(AEntidade: TProfissional): Int64;
    procedure Atualizar(AEntidade: TProfissional);
    procedure Deletar(AEntidade: TProfissional);
    function BuscarPorCodigo(ACodigo: string): TProfissional;
    function Listar(AEntidade: TProfissional): TFDQuery;
    function Existe(AEntidade: TProfissional): boolean;

    procedure InserirServico(AServico: TServicoOferecido);
    procedure AtualizarServico(AServico: TServicoOferecido);
    procedure DeletarServico(AServicoId: Int64);
    function ListarServicos(AEntidade: TServicoOferecido): TFDQuery;
    function ExisteServico(AEntidade: TServicoOferecido): boolean;

  end;

implementation

{ TProfissionalDAO }

procedure TProfissionalDAO.Atualizar(AEntidade: TProfissional);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'UPDATE profissionais SET                             '+
            'nome = :nome,                                        '+
            'bio = :bio,                                          '+
            'email = :email,                                      '+
            'telefone = :telefone,                                '+
            'localizacao = ST_MakePoint(:lng, :lat)::geography,   '+
            'raio_atendimento_km = :raio,                         '+
            'atendimento = CAST(:atendimento AS tipo_atendimento) '+

            IfThen(AEntidade.Senha <> '',
            ', senha = crypt(:senha, gen_salt(''bf'')) ', '')+

            'WHERE id = :id                                       ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('nome').AsString        := AEntidade.Nome;
    fSet.ParamByName('bio').AsString         := AEntidade.Bio;
    fSet.ParamByName('email').AsString       := AEntidade.Email;
    fSet.ParamByName('telefone').AsString    := AEntidade.Telefone;

    if AEntidade.Senha <> '' then
      fSet.ParamByName('senha').AsString     := AEntidade.Senha;

    fSet.ParamByName('lng').AsFloat          := AEntidade.Endereco.Longitude;
    fSet.ParamByName('lat').AsFloat          := AEntidade.Endereco.Latitude;
    fSet.ParamByName('raio').AsFloat         := AEntidade.RaioAtendimentoKm;
    fSet.ParamByName('atendimento').AsString := AEntidade.Atendimento;
    fSet.ParamByName('id').AsInteger         := AEntidade.Id;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

procedure TProfissionalDAO.AtualizarServico(AServico: TServicoOferecido);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'UPDATE servicos_oferecidos SET      '+
            'profissional_id = :profissional_id, '+
            'categoria_id = :categoria_id,       '+
            'preco = :preco                      '+
            'WHERE id = :id                      ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('profissional_id').AsInteger := AServico.ProfissionalId;
    fSet.ParamByName('categoria_id').AsInteger    := AServico.CategoriaId;
    fSet.ParamByName('preco').AsCurrency          := AServico.Preco;
    fSet.ParamByName('id').AsInteger              := AServico.Id;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

function TProfissionalDAO.BuscarPorCodigo(ACodigo: string): TProfissional;
var
  sSQL: string;
  fGet: TFDQuery;
  Profissional: TProfissional;
begin
  fGet := TFDQuery.Create(nil);
  try
    fGet.Connection := FConexao;

    sSQL := 'SELECT                                                  '+
            'profissionais.id,                                       '+
            'profissionais.code as codigo,                           '+
            'profissionais.nome,                                     '+
            'profissionais.bio::VARCHAR(200),                        '+
            'profissionais.email,                                    '+
            'profissionais.telefone,                                 '+
            'profissionais.endereco_id,                              '+
            'profissionais.atendimento::text,                        '+
            'profissionais.raio_atendimento_km as raio,              '+
            'ST_Y(profissionais.localizacao::geometry) AS latitude,  '+
            'ST_X(profissionais.localizacao::geometry) AS longitude, '+
            'enderecos.logradouro,                                   '+
            'enderecos.complemento,                                  '+
            'enderecos.bairro,                                       '+
            'enderecos.numero,                                       '+
            'enderecos.referencia,                                   '+
            'enderecos.cidade,                                       '+
            'enderecos.codigo_ibge,                                  '+
            'enderecos.cep,                                          '+
            'enderecos.estado                                        '+
            'FROM profissionais                                      '+
            'LEFT JOIN enderecos                                     '+
            'ON profissionais.endereco_id = enderecos.id             '+
            'WHERE profissionais.code = :codigo                      ';

    fGet.Close;
    fGet.SQL.Clear;
    fGet.SQL.Text := sSQL;
    fGet.ParamByName('codigo').AsString := ACodigo;
    fGet.Open;

    if not fGet.IsEmpty then
    begin
      Profissional                      := TProfissional.Create;
      Profissional.Id                   := fGet.FieldByName('id').AsInteger;
      Profissional.Nome                 := fGet.FieldByName('nome').AsString;
      Profissional.Bio                  := fGet.FieldByName('bio').AsString;
      Profissional.Codigo               := fGet.FieldByName('codigo').AsString;
      Profissional.Email                := fGet.FieldByName('email').AsString;
      Profissional.Telefone             := fGet.FieldByName('telefone').AsString;
      Profissional.RaioAtendimentoKm    := fGet.FieldByName('raio').AsFloat;
      Profissional.Atendimento          := fGet.FieldByName('atendimento').AsString;
      Profissional.Endereco.Id          := fGet.FieldByName('endereco_id').AsInteger;
      Profissional.Endereco.Latitude    := fGet.FieldByName('latitude').AsFloat;
      Profissional.Endereco.Longitude   := fGet.FieldByName('longitude').AsFloat;
      Profissional.Endereco.Bairro      := fGet.FieldByName('bairro').AsString;
      Profissional.Endereco.Logradouro  := fGet.FieldByName('logradouro').AsString;
      Profissional.Endereco.Numero      := fGet.FieldByName('numero').AsString;
      Profissional.Endereco.Referencia  := fGet.FieldByName('referencia').AsString;
      Profissional.Endereco.Cidade      := fGet.FieldByName('cidade').AsString;
      Profissional.Endereco.Cep         := fGet.FieldByName('cep').AsString;
      Profissional.Endereco.Complemento := fGet.FieldByName('complemento').AsString;
      Profissional.Endereco.CodigoIBGE  := fGet.FieldByName('codigo_ibge').AsInteger;
      Profissional.Endereco.Estado      := fGet.FieldByName('estado').AsString;

      Result := Profissional;
    end;

  finally
    fGet.Close;
    fGet.Free;
  end;
end;

constructor TProfissionalDAO.Create(AConexao: TFDConnection);
begin
  FConexao := AConexao;
end;

procedure TProfissionalDAO.Deletar(AEntidade: TProfissional);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'DELETE FROM profissionais WHERE id = :id ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('id').AsInteger := AEntidade.Id;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

procedure TProfissionalDAO.DeletarServico(AServicoId: Int64);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'DELETE FROM servicos_oferecidos WHERE id = :id ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('id').AsInteger := AServicoId;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

function TProfissionalDAO.Existe(AEntidade: TProfissional): boolean;
var
  sSQL: string;
  fGet: TFDQuery;
begin
  fGet := TFDQuery.Create(nil);
  try
    fGet.Connection := FConexao;

    sSQL :=
    'SELECT id FROM servicos_oferecidos WHERE profissional_id = :profissional_id ';

    fGet.Close;
    fGet.SQL.Clear;
    fGet.SQL.Text := sSQL;
    fGet.ParamByName('profissional_id').AsInteger := AEntidade.Id;
    fGet.Open;

    Result := not (fGet.IsEmpty);
  finally
    fGet.Close;
    fGet.Free;
  end;
end;

function TProfissionalDAO.ExisteServico(AEntidade: TServicoOferecido): boolean;
var
  sSQL: string;
  fGet: TFDQuery;
begin
  fGet := TFDQuery.Create(nil);
  try
    fGet.Connection := FConexao;

    sSQL := 'SELECT id                                '+
            'FROM servicos_oferecidos                 '+
            'WHERE profissional_id = :profissional_id '+
            'AND categoria_id = :categoria_id         '+
            'AND id <> :id;                           ';

    fGet.Close;
    fGet.SQL.Clear;
    fGet.SQL.Text := sSQL;
    fGet.ParamByName('profissional_id').AsInteger := AEntidade.ProfissionalId;
    fGet.ParamByName('categoria_id').AsInteger := AEntidade.CategoriaId;
    fGet.ParamByName('id').AsInteger := AEntidade.Id;
    fGet.Open;

    Result := not (fGet.IsEmpty);
  finally
    fGet.Close;
    fGet.Free;
  end;
end;

function TProfissionalDAO.Inserir(AEntidade: TProfissional): Int64;
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'INSERT INTO profissionais                                                                  '+
            '(nome, bio, email, telefone, senha,                                                        '+
            'raio_atendimento_km, localizacao, endereco_id, atendimento)                                '+
            'VALUES(:nome, :bio, :email, :telefone, crypt(:senha, gen_salt(''bf'')), :raio,             '+
            'ST_MakePoint(:lng, :lat)::geography, :endereco_id, CAST(:atendimento AS tipo_atendimento)) '+
            'RETURNING id;                                                                              ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('nome').AsString         := AEntidade.Nome;
    fSet.ParamByName('bio').AsString          := AEntidade.Bio;
    fSet.ParamByName('email').AsString        := AEntidade.Email;
    fSet.ParamByName('telefone').AsString     := AEntidade.Telefone;
    fSet.ParamByName('senha').AsString        := AEntidade.Senha;
    fSet.ParamByName('atendimento').AsString  := AEntidade.Atendimento;
    fSet.ParamByName('raio').AsFloat          := AEntidade.RaioAtendimentoKm;
    fSet.ParamByName('lng').AsFloat           := AEntidade.Endereco.Longitude;
    fSet.ParamByName('lat').AsFloat           := AEntidade.Endereco.Latitude;
    fSet.ParamByName('endereco_id').AsInteger := AEntidade.Endereco.Id;
    fSet.Open;

    Result := fSet.FieldByName('id').AsLargeInt;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

procedure TProfissionalDAO.InserirServico(AServico: TServicoOferecido);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'INSERT INTO servicos_oferecidos                 '+
            '(profissional_id, categoria_id, preco)          '+
            'VALUES(:profissional_id, :categoria_id, :preco) ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('profissional_id').AsInteger := AServico.ProfissionalId;
    fSet.ParamByName('categoria_id').AsInteger    := AServico.CategoriaId;
    fSet.ParamByName('preco').AsCurrency          := AServico.Preco;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

function TProfissionalDAO.Listar(AEntidade: TProfissional): TFDQuery;
var
  sSQL: string;
  fGet: TFDQuery;
begin
  fGet := TFDQuery.Create(nil);
    try
      fGet.Connection := FConexao;

      sSQL := 'SELECT                                                  '+
              'profissionais.id,                                       '+
              'profissionais.code as codigo,                           '+
              'profissionais.nome,                                     '+
              'profissionais.bio::VARCHAR(200),                        '+
              'profissionais.email,                                    '+
              'profissionais.telefone,                                 '+
              'profissionais.endereco_id,                              '+
              'profissionais.raio_atendimento_km as raio,              '+
              'profissionais.atendimento::text,                        '+
              'ST_Y(profissionais.localizacao::geometry) AS latitude,  '+
              'ST_X(profissionais.localizacao::geometry) AS longitude, '+
              'enderecos.logradouro,                                   '+
              'enderecos.complemento,                                  '+
              'enderecos.bairro,                                       '+
              'enderecos.numero,                                       '+
              'enderecos.referencia,                                   '+
              'enderecos.cidade,                                       '+
              'enderecos.codigo_ibge,                                  '+
              'enderecos.cep,                                          '+
              'enderecos.estado                                        '+
              'FROM profissionais                                      '+
              'LEFT JOIN enderecos                                     '+
              'ON profissionais.endereco_id = enderecos.id             '+
              'WHERE 1=1                                               ';

      if (AEntidade.Codigo <> '') then
        sSQL := sSQL + 'AND profissionais.code = :codigo ';

      if (AEntidade.Nome <> '') then
        sSQL := sSQL + 'AND profissionais.nome ILIKE :nome ';

      if (AEntidade.Email <> '') then
        sSQL := sSQL + 'AND profissionais.email ILIKE :email ';

      if (AEntidade.Telefone <> '') then
        sSQL := sSQL + 'AND profissionais.telefone ILIKE :telefone ';

      if (AEntidade.Atendimento <> '') then
        sSQL := sSQL + 'AND profissionais.atendimento = CAST(:atendimento AS tipo_atendimento) ';

      sSQL := sSQL + 'ORDER BY profissionais.nome DESC';

      fGet.Close;
      fGet.SQL.Clear;
      fGet.SQL.Text := sSQL;

      if (AEntidade.Nome <> '') then
        fGet.ParamByName('nome').AsString   := '%' + AEntidade.Nome + '%';

      if (AEntidade.Codigo <> '') then
        fGet.ParamByName('codigo').AsString := AEntidade.Codigo;

      if (AEntidade.Email <> '') then
        fGet.ParamByName('email').AsString := AEntidade.Email;

      if (AEntidade.Telefone <> '') then
        fGet.ParamByName('telefone').AsString := TRegEx.Replace(AEntidade.Telefone, '\D', '');

      if (AEntidade.Atendimento <> '') then
        fGet.ParamByName('atendimento').AsString := AEntidade.Atendimento;

      fGet.Open;
    finally
      Result := fGet;
    end;
end;

function TProfissionalDAO.ListarServicos(AEntidade: TServicoOferecido): TFDQuery;
var
  sSQL: string;
  fGet: TFDQuery;
begin
  fGet := TFDQuery.Create(nil);
  try
    fGet.Connection := FConexao;

    sSQL := 'SELECT                                           '+
            'servico.id,                                      '+
            'servico.code as codigo,                          '+
            'profissional.nome as profissional,               '+
            'servico.categoria_id,                            '+
            'categoria.nome as categoria,                     '+
            'servico.preco                                    '+
            'FROM servicos_oferecidos as servico              '+
            'LEFT JOIN profissionais as profissional          '+
            'ON servico.profissional_id = profissional.id     '+
            'LEFT JOIN categorias_servico as categoria        '+
            'ON servico.categoria_id = categoria.id           '+
            'WHERE servico.profissional_id = :profissional_id ';

            if (AEntidade.Codigo <> '') then
              sSQL := sSQL + 'AND servico.code = :codigo ';

            if (AEntidade.CategoriaId <> 0) then
              sSQL := sSQL + 'AND servico.categoria_id = :categoria_id ';

            sSQL := sSQL +  'ORDER BY servico.code DESC ';

    fGet.Close;
    fGet.SQL.Clear;
    fGet.SQL.Text := sSQL;

    if (AEntidade.Codigo <> '') then
        fGet.ParamByName('codigo').AsString := AEntidade.Codigo;

    if (AEntidade.CategoriaId <> 0) then
        fGet.ParamByName('categoria_id').AsInteger := AEntidade.CategoriaId;

    fGet.ParamByName('profissional_id').AsInteger := AEntidade.ProfissionalId;

    fGet.Open;
  finally
    Result := fGet;
  end;
end;

end.
