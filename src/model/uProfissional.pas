unit uProfissional;

interface
uses
  System.SysUtils, uEndereco;

type
  TProfissional = class
    private
      iId: Int64;
      sNome: string;
      sBio: string;
      sCodigo: string;
      sEmail: string;
      sTelefone: string;
      sSenha: string;
      sAtendimento: string;
      dRaioAtendimentoKm: Double;
      fEndereco: TEndereco;
    public
      constructor Create();
      destructor Destroy; override;

      property Id: Int64 read iId write iId;
      property Nome: string read sNome write sNome;
      property Bio: string read sBio write sBio;
      property Codigo: string read sCodigo write sCodigo;
      property Email: string read sEmail write sEmail;
      property Telefone: string read sTelefone write sTelefone;
      property Senha: string read sSenha write sSenha;
      property Atendimento: string read sAtendimento write sAtendimento;
      property RaioAtendimentoKm: Double read dRaioAtendimentoKm write dRaioAtendimentoKm;
      property Endereco: TEndereco read fEndereco write fEndereco;
  end;

implementation

{ TProfissional }

constructor TProfissional.Create;
begin
  fEndereco := TEndereco.Create;
end;

destructor TProfissional.Destroy;
begin
  fEndereco.Free;
  inherited;
end;

end.
