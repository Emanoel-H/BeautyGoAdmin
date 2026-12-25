unit uClienteDAO;

interface

uses
  System.SysUtils, IRepositorio, uCliente, System.Generics.Collections, uDmConexao,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param, FireDAC.Phys.PG, DB,
  Classes, System.RegularExpressions, System.StrUtils;

type
  TClienteDAO = class(TInterfacedObject, IRepositorio.Repositorio<TCliente>)
    private
      FConexao: TFDConnection;
    public
      constructor Create(AConexao: TFDConnection);

      function Inserir(AEntidade: TCliente): int64;
      procedure Atualizar(AEntidade: TCliente);
      procedure Deletar(AEntidade: TCliente);
      function BuscarPorCodigo(ACodigo: string): TCliente;
      function Listar(AEntidade: TCliente): TFDQuery;
      function Existe(AEntidade: TCliente): boolean;

  end;
implementation

{ TClienteDAO }

procedure TClienteDAO.Atualizar(AEntidade: TCliente);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'UPDATE clientes SET                                '+
            'nome = :nome,                                      '+
            'email = :email,                                    '+
            'telefone = :telefone,                              '+
            'localizacao = ST_MakePoint(:lng, :lat)::geography  '+

            IfThen(AEntidade.Senha <> '',
            ', senha = crypt(:senha, gen_salt(''bf'')) ', '')+

            'WHERE id = :id                                     ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('nome').AsString     := AEntidade.Nome;
    fSet.ParamByName('email').AsString    := AEntidade.Email;
    fSet.ParamByName('telefone').AsString := AEntidade.Telefone;

    if AEntidade.Senha <> '' then
      fSet.ParamByName('senha').AsString  := AEntidade.Senha;

    fSet.ParamByName('lng').AsFloat       := AEntidade.Endereco.Longitude;
    fSet.ParamByName('lat').AsFloat       := AEntidade.Endereco.Latitude;
    fSet.ParamByName('id').AsInteger      := AEntidade.Id;
    fSet.ExecSQL;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

function TClienteDAO.BuscarPorCodigo(ACodigo: string): TCliente;
var
  sSQL: string;
  fGet: TFDQuery;
  Cliente: TCliente;
begin
  fGet := TFDQuery.Create(nil);
  try
    fGet.Connection := FConexao;

    sSQL := 'SELECT                                             '+
            'clientes.id,                                       '+
            'clientes.code as codigo,                           '+
            'clientes.nome,                                     '+
            'clientes.email,                                    '+
            'clientes.telefone,                                 '+
            'clientes.endereco_id,                              '+
            'ST_Y(clientes.localizacao::geometry) AS latitude,  '+
            'ST_X(clientes.localizacao::geometry) AS longitude, '+
            'enderecos.logradouro,                              '+
            'enderecos.complemento,                             '+
            'enderecos.bairro,                                  '+
            'enderecos.numero,                                  '+
            'enderecos.referencia,                              '+
            'enderecos.cidade,                                  '+
            'enderecos.codigo_ibge,                             '+
            'enderecos.cep,                                     '+
            'enderecos.estado                                   '+
            'FROM clientes                                      '+
            'LEFT JOIN enderecos                                '+
            'ON clientes.endereco_id = enderecos.id             '+
            'WHERE clientes.code = :codigo                      ';

    fGet.Close;
    fGet.SQL.Clear;
    fGet.SQL.Text := sSQL;
    fGet.ParamByName('codigo').AsString := ACodigo;
    fGet.Open;

    if not fGet.IsEmpty then
    begin
      Cliente                      := TCliente.Create;
      Cliente.Id                   := fGet.FieldByName('id').AsInteger;
      Cliente.Nome                 := fGet.FieldByName('nome').AsString;
      Cliente.Codigo               := fGet.FieldByName('codigo').AsString;
      Cliente.Email                := fGet.FieldByName('email').AsString;
      Cliente.Telefone             := fGet.FieldByName('telefone').AsString;
      Cliente.Endereco.Id          := fGet.FieldByName('endereco_id').AsInteger;
      Cliente.Endereco.Latitude    := fGet.FieldByName('latitude').AsFloat;
      Cliente.Endereco.Longitude   := fGet.FieldByName('longitude').AsFloat;
      Cliente.Endereco.Logradouro  := fGet.FieldByName('logradouro').AsString;
      Cliente.Endereco.Bairro      := fGet.FieldByName('bairro').AsString;
      Cliente.Endereco.Numero      := fGet.FieldByName('bairro').AsString;
      Cliente.Endereco.Referencia  := fGet.FieldByName('referencia').AsString;
      Cliente.Endereco.Complemento := fGet.FieldByName('complemento').AsString;
      Cliente.Endereco.Cidade      := fGet.FieldByName('cidade').AsString;
      Cliente.Endereco.Cep         := fGet.FieldByName('cep').AsString;
      Cliente.Endereco.CodigoIBGE  := fGet.FieldByName('codigo_ibge').AsInteger;
      Cliente.Endereco.Estado      := fGet.FieldByName('estado').AsString;

      Result := Cliente;
    end;

  finally
    fGet.Close;
    fGet.Free;
  end;
end;

constructor TClienteDAO.Create(AConexao: TFDConnection);
begin
  FConexao := AConexao;
end;

procedure TClienteDAO.Deletar(AEntidade: TCliente);
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'DELETE FROM clientes WHERE id = :id ';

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

function TClienteDAO.Existe(AEntidade: TCliente): boolean;
var
  sSQL: string;
  fGet: TFDQuery;
begin
  fGet := TFDQuery.Create(nil);
  try
    fGet.Connection := FConexao;

    sSQL :=
    'SELECT id FROM pedidos WHERE cliente_id = :cliente_id ';

    fGet.Close;
    fGet.SQL.Clear;
    fGet.SQL.Text := sSQL;
    fGet.ParamByName('cliente_id').AsInteger := AEntidade.Id;
    fGet.Open;

    Result := not (fGet.IsEmpty);
  finally
    fGet.Close;
    fGet.Free;
  end;
end;

function TClienteDAO.Inserir(AEntidade: TCliente): int64;
var
  sSQL: string;
  fSet: TFDQuery;
begin
  fSet := TFDQuery.Create(nil);
  try
    fSet.Connection := FConexao;

    sSQL := 'INSERT INTO clientes                                     '+
            '(nome, email, telefone, senha, endereco_id, localizacao) '+
            'VALUES(:nome,  :email, :telefone,                        '+
            'crypt(:senha, gen_salt(''bf'')),                         '+
            ' :endereco_id, ST_MakePoint(:lng, :lat)::geography)      '+
            'RETURNING id;                                            ';

    fSet.Close;
    fSet.SQL.Clear;
    fSet.SQL.Text := sSQL;
    fSet.ParamByName('nome').AsString         := AEntidade.Nome;
    fSet.ParamByName('email').AsString        := AEntidade.Email;
    fSet.ParamByName('telefone').AsString     := AEntidade.Telefone;
    fSet.ParamByName('senha').AsString        := AEntidade.Senha;
    fSet.ParamByName('endereco_id').AsInteger := AEntidade.Endereco.Id;
    fSet.ParamByName('lng').AsFloat           := AEntidade.Endereco.Longitude;
    fSet.ParamByName('lat').AsFloat           := AEntidade.Endereco.Latitude;
    fSet.Open;

    Result := fSet.FieldByName('id').AsLargeInt;
  finally
    fSet.Close;
    fSet.Free;
  end;
end;

function TClienteDAO.Listar(AEntidade: TCliente): TFDQuery;
var
  sSQL: string;
  fGet: TFDQuery;
begin
  fGet := TFDQuery.Create(nil);
    try
      fGet.Connection := FConexao;

      sSQL := 'SELECT                                             '+
              'clientes.id,                                       '+
              'clientes.code as codigo,                           '+
              'clientes.nome,                                     '+
              'clientes.email,                                    '+
              'clientes.telefone,                                 '+
              'clientes.endereco_id,                              '+
              'ST_Y(clientes.localizacao::geometry) AS latitude,  '+
              'ST_X(clientes.localizacao::geometry) AS longitude, '+
              'enderecos.logradouro,                              '+
              'enderecos.complemento,                             '+
              'enderecos.bairro,                                  '+
              'enderecos.numero,                                  '+
              'enderecos.referencia,                              '+
              'enderecos.cidade,                                  '+
              'enderecos.codigo_ibge,                             '+
              'enderecos.cep,                                     '+
              'enderecos.estado                                   '+
              'FROM clientes                                      '+
              'LEFT JOIN enderecos                                '+
              'ON clientes.endereco_id = enderecos.id             '+
              'WHERE 1=1                                          ';

      if (AEntidade.Codigo <> '') then
        sSQL := sSQL + 'AND clientes.code = :codigo ';

      if (AEntidade.Nome <> '') then
        sSQL := sSQL + 'AND clientes.nome ILIKE :nome ';

      if (AEntidade.Email <> '') then
        sSQL := sSQL + 'AND clientes.email ILIKE :email ';

      if (AEntidade.Telefone <> '') then
        sSQL := sSQL + 'AND clientes.telefone ILIKE :telefone ';

      sSQL := sSQL + 'ORDER BY clientes.nome DESC';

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

      fGet.Open;
    finally
      Result := fGet;
    end;
end;

end.
