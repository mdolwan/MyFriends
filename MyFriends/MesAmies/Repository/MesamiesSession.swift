//
//  SignInOut.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 09/05/2022.
//

import Foundation
import Alamofire


protocol AlamofireSession {
    func requestIn(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<Reponse>) -> Void)
    func requestUp(url: URL,method:HTTPMethod,parameters: Parameters, callback: @escaping (AFDataResponse<Reponse>) -> Void)
    func requestCity(url:URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (AFDataResponse<CityElement>) -> Void)
    func requestStudents(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping(AFDataResponse<Student>)->Void)
    func sendMessages(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping(AFDataResponse<Message>)->Void)
    func getMessages(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping(AFDataResponse<GetMessages>)->Void)
    func requestAddNewSchool(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping(AFDataResponse<NewSchool>)->Void)
    func requestStreet(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<StreetElement>) -> Void)
    func requestLevel(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<LevelElement>) -> Void)
    func requestSchool(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<SchoolElement>) -> Void)
    func requestUpdate(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<NoSchool>) -> Void)
    func requestFavorite(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<FavoriteElement>) -> Void)
    func requestFavoriteAll(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<Favorite>) -> Void)
    func uploadImage(multipartFromData: MultipartFormData, url: URL, method: HTTPMethod, callback: @escaping(AFDataResponse<UploadPhoto>)->Void)
    func requestAllLastMessages(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<Allmessages>) -> Void)
    func requestAllYears(url: URL,method:HTTPMethod,parameters: Parameters,callback: @escaping (AFDataResponse<Getyears>) -> Void)
}
final class MesAmiesSession: AlamofireSession {
    
    func requestAllYears<T: Decodable>(url: URL, method: Alamofire.HTTPMethod, parameters: Alamofire.Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func requestAllLastMessages<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func requestUpdate<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    func requestFavoriteAll<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method:.post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
             }
    }
    func requestFavorite<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method:.post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
             }
    }
    
    func requestSchool<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func requestLevel<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func requestStreet<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func uploadImage<T: Decodable>(multipartFromData: MultipartFormData, url: URL, method: HTTPMethod, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.upload(multipartFormData: multipartFromData, to: url, method:.post).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    func requestCity<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    func requestIn<T: Decodable>(url: URL,method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    func requestUp<T: Decodable>(url: URL,method: HTTPMethod, parameters: Parameters , callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func requestAddNewSchool<T: Decodable>(url: URL,method: HTTPMethod, parameters: Parameters , callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func requestStudents<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable { (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func sendMessages<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable{ (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
    
    func getMessages<T: Decodable>(url: URL, method: HTTPMethod, parameters: Parameters, callback: @escaping (DataResponse<T, AFError>) -> Void) {
        AF.request(url, method: .post, parameters: parameters).responseDecodable{ (response: DataResponse<T, AFError>) in
            callback(response)
        }
    }
  }

