unit uCliente;

interface

uses
  System.SysUtils, uEndereco;
type
  TCliente = class
    private
      iId: Int64;
      sNome: string;
      sCodigo: string;
      sEmail: string;
      sTelefone: string;
      sSenha: string;
      fEndereco: TEndereco;
    public
      constructor Create();
      destructor Destroy; override;

      property Id: Int64 read iId write iId;
      property Nome: string read sNome write sNome;
      property Codigo: string read sCodigo write sCodigo;
      property Email: string read sEmail write sEmail;
      property Telefone: string read sTelefone write sTelefone;
      property Senha: string read sSenha write sSenha;
      property Endereco: TEndereco read fEndereco write fEndereco;
  end;
implementation

{ TCliente }

constructor TCliente.Create;
begin
  fEndereco := TEndereco.Create;
end;

destructor TCliente.Destroy;
begin
  fEndereco.Free;
  inherited;
end;

end.
