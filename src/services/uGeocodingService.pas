unit uGeocodingService;

interface
uses
  System.Net.HttpClient, System.JSON, System.NetEncoding,
  System.StrUtils, System.SysUtils, System.RegularExpressions;
type
  TEnderecoResponse = record
    sCep, sCidade, sEstado, sBairro, sLogradouro: string;
    dLatitude, dLongitude: Double;
    iCodigoIBGE: integer;
  end;
type
  TGeocodingService = class
    private

    public
      function Geocodificar(sCep: string): TEnderecoResponse;
  end;

implementation

{ TGeocodingService }

function TGeocodingService.Geocodificar(sCep: string): TEnderecoResponse;
var
  Http: THttpClient;
  Response: IHTTPResponse;
  JSON: TJSONObject;
  JSONValue: TJSONValue;
  sURL, sCepLimpo: string;
begin
  if Trim(sCep) = '' then
    raise Exception.Create('Digite um CEP para localizar.');

  sCepLimpo := TRegEx.Replace(sCep, '\D', '');

  if (sCepLimpo.Length <> 8) then
    raise Exception.Create('O CEP deve conter 8 números (NNNNN-NNN)');

  Http := THTTPClient.Create;
  try
    try
      Http.CustomHeaders['User-Agent'] := 'BeautyGoAdmin/1.0';

      sUrl := 'https://cep.awesomeapi.com.br/json/' + TNetEncoding.URL.Encode(Trim(sCepLimpo));

      Response := Http.Get(sURL);

      if (Response.StatusCode = 400) or (Response.StatusCode = 404) then
        raise Exception.Create('CEP não encontrado. Digite um CEP existente.');

      if Response.StatusCode <> 200 then
        raise Exception.CreateFmt('Serviço de localização indisponível (HTTP %d)', [Response.StatusCode]);

      JSONValue := TJSONObject.ParseJSONValue(Response.ContentAsString());

      if JSONValue = nil then
        raise Exception.Create('Resposta inválida do serviço de localização!');

      try
        if not (JSONValue is TJSONObject) then
          raise Exception.Create('Formato de resposta inesperado do serviço de localização.');

        JSON := TJSONObject(JSONValue);

        Result.sCep        := JSON.GetValue<string>('cep', '');
        Result.sCidade     := JSON.GetValue<string>('city', '');
        Result.sEstado     := JSON.GetValue<string>('state', '');
        Result.sBairro     := JSON.GetValue<string>('district', '');
        Result.sLogradouro := JSON.GetValue<string>('address', '');
        Result.dLatitude   := StrToFloatDef(JSON.GetValue<string>('lat', ''), 0, TFormatSettings.Invariant);
        Result.dLongitude  := StrToFloatDef(JSON.GetValue<string>('lng', ''), 0, TFormatSettings.Invariant);
        Result.iCodigoIBGE := StrToIntDef(JSON.GetValue<string>('city_ibge', ''), 0);
      finally
        JSONValue.Free;
      end;
    except
      on E: ENetHttpClientException do
      begin
        raise Exception.Create(PChar('Não foi possível acessar o serviço de localização: ' + E.Message));
      end;
    end;
  finally
    Http.Free;
  end;
end;

end.
