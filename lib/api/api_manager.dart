import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news/api/api_constant.dart';
import 'package:news/model/News_response.dart';
import 'package:news/model/Source_response.dart';
import 'package:news/model/end_point.dart';

class ApiManager {

  static Future<SourceResponse> getResource(String categoryId) async{
    try{
      var uri = Uri.https(
          ApiConstant.baseUrl ,
          EndPoint.sourceApi,
          {
            'apiKey' : ApiConstant.apiKey,
            'category' : categoryId
          }
      );
      var response = await  http.get(uri);
      var responseBody = response.body ;
      var json = jsonDecode(responseBody);
      return SourceResponse.fromJson(json);
    }catch(e){
      rethrow ;
    }

  }


  static Future<NewsResponse> getNewsBySourceId(String sourceId , {
    int page = 1 ,
    int pageSize = 10
  }) async{
    try{
      var uri = Uri.https(
          ApiConstant.baseUrl,
          EndPoint.newsApi,
          {
            'sources' : sourceId ,
            'apiKey' : ApiConstant.apiKey,
            'page' : '$page',
            'pageSize' : '$pageSize'
          }
      );
      var response = await http.get(uri);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
    }catch(e){
      rethrow;
    }

  }

  static Future<NewsResponse> searchNews (String searchQuery) async{
    try{
       var uri = Uri.https(
         ApiConstant.baseUrl ,
         EndPoint.newsApi,
         {
           'apiKey' : ApiConstant.apiKey,
           'q' : searchQuery
         }
       );
       var response = await http.get(uri);
       var responseBody = response.body;
       var json = jsonDecode(responseBody);
       return NewsResponse.fromJson(json);
    }catch(e){
      rethrow ;
    }
  }
}

