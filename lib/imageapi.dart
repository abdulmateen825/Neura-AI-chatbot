import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
class api{
    
    

     static Future<Uint8List?> HandlePrompt(p) async{

     final apiKey = dotenv.env['VYRO_IMAGE_API_KEY'] ?? '';
     if (apiKey.isEmpty) {
      print('Missing VYRO_IMAGE_API_KEY in .env');
      return null;
     }

     var header={
      'Authorization' : 'Bearer  $apiKey'
     };
     var request=http.MultipartRequest('POST', Uri.parse('https://api.vyro.ai/v2/image/generations'));
     request.fields.addAll({
      'prompt' : '$p',
      'style':'realistic',
      'aspect_ratio':'1:1',
      'seed':'5'
     });
     request.headers.addAll(header);

     http.StreamedResponse response = await request.send();

     if(response.statusCode==200){
      final Uint8List resp=await response.stream.toBytes();
      return resp;
     }else{
      print(response.reasonPhrase);
     }
     return null;


     }


}