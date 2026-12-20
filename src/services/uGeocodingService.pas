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
      function getEndereco(dLat, dLng: double): string;
      function Geocodificar(sCep: string): TEnderecoResponse;
  end;

implementation

{ TGeocodingService }

function TGeocodingService.Geocodificar(sCep: string): TEnderecoResponse;
var
  Http: THttpClient;
  Response: IHTTPResponse;
  JSON: TJSONArray;
  sURL: string;
begin
  if Trim(sCep) = '' then
    raise Exception.Create('Digite um CEP para localizar.');

  if (TRegEx.Replace(sCep, '\D', '').Length <> 8) then
    raise Exception.Create('O CEP deve conter 8 números (NNNNN-NNN)');

  Http := THTTPClient.Create;
  try
    try
      Http.CustomHeaders['User-Agent'] := 'BeautyGoAdmin/1.0';

      sUrl := 'https://cep.awesomeapi.com.br/json/' +
              TNetEncoding.URL.Encode(Trim(sCep));

      Response := Http.Get(sURL);
      if Response.StatusCode <> 200 then
        raise Exception.CreateFmt('Serviço de localização indisponível (HTTP %d)', [Response.StatusCode]);

      JSON := TJSONObject.ParseJSONValue(Response.ContentAsString()) as TJSONArray;
      try
        if (JSON = nil) or (JSON.Count = 0) then
          raise Exception.Create('CEP não encontrado. Digite um CEP existente.');

        Result.sCep        := JSON.Items[0].GetValue<string>('cep');
        Result.sCidade     := JSON.Items[0].GetValue<string>('city');
        Result.sEstado     := JSON.Items[0].GetValue<string>('state');
        Result.sBairro     := JSON.Items[0].GetValue<string>('district');
        Result.sLogradouro := JSON.Items[0].GetValue<string>('address');
        Result.dLatitude   := StrToFloat(JSON.Items[0].GetValue<string>('lat'), TFormatSettings.Invariant);
        Result.dLongitude  := StrToFloat(JSON.Items[0].GetValue<string>('lon'), TFormatSettings.Invariant);
        Result.iCodigoIBGE := StrToIntDef(JSON.Items[0].GetValue<string>('city_ibge'), TFormatSettings.Invariant, 0);
      finally
        JSON.Free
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

function TGeocodingService.getEndereco(dLat, dLng: double): string;
var
  Http: THttpClient;
  Response: IHTTPResponse;
  JSON: TJSONObject;
  sURL, sEndereco: string;
begin
  Http := THTTPClient.Create;
  try
    try
      Http.CustomHeaders['User-Agent'] := 'BeautyGoAdmin/1.0';

      sUrl := 'https://nominatim.openstreetmap.org/reverse?&format=json'+
              '&lat='+FloatToStr(dLat, TFormatSettings.Invariant)+
              '&lon='+FloatToStr(dLng, TFormatSettings.Invariant);

      Response := Http.Get(sURL);

      if Response.StatusCode <> 200 then
        Exit;

      JSON := TJSONObject.ParseJSONValue(Response.ContentAsString()) as TJSONObject;
      try
        if (JSON <> nil) and (JSON.Count > 0) then
        begin
          if not JSON.TryGetValue<string>('display_name', sEndereco) then
            sEndereco := '';
        end
        else
          raise Exception.Create('Endereço não encontrado conforme as coordenadas.');
      finally
        JSON.Free;
      end;
    except
      on E: ENetHttpClientException do
      begin
        raise Exception.Create(PChar('Não foi possível acessar o serviço de localização: ' + E.Message));
      end;
    end;
  finally
    Result := sEndereco;
    Http.Free;
  end;
end;

end.
