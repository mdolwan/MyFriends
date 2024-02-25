//
//  RequestService.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 09/05/2022.
//

import Foundation
import Alamofire

final class RequestService {
    
    // MARK: - Properties
    let api =  "http://localhost/MyFriends/PHP/"
    private let session: AlamofireSession
    // MARK: - Initializer
    var url: URL!
    static var  gettenCity = [String]()
    static var  gettenSchool = [String]()
    static var  gettenSchoolId = [Int]()
    static var  gettenStreet = [String]()
    static var  gettenStreetId = [Int]()
    static var  gettenLevel = [String]()
    static var  nameArray = [String]()
    static var  idArray = [String]()
    static var  getYears = [String]()
    static var  gettenFromId = [String]() // for allLastMessages
    static var  gettenToId = [String]() // for allLastMessages
//    static var  gettenStudent = [String]()
//    static var  gettenStudentId = [Int]()
    static var  chatId = [Int]()  // For MessengerViewController
    static var  userMessangerId = [String]()  // For MessengerViewController
    static var  userMessage = [String]()  // For MessengerViewController
    //static var  messageDate = [String]()  // For MessengerViewController
    static var  messageTime = [String]()  // For MessengerViewController
    var isPagination: Bool = false  // For Paginiation in MessengerViewController
    var parameters = Parameters()
    init(session: AlamofireSession = MesAmiesSession() ) {
        self.session = session
    }
    // MARK: - favorite
    func getTheFavorite(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<Favorite, RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.requestFavorite(url: urlFull!, method: .post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(Favorite.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    
    // MARK: - favorite
    func getTheFavoriteAll(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<FavoriteAll, RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.requestFavorite(url: urlFull!, method: .post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(FavoriteAll.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    // MARK: - getStreet
    func getAllStreets(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<Street, RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.requestStreet(url: urlFull!, method: .post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(Street.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    
    // MARK: - Management
    func signInRequest(url: String, method: HTTPMethod, parameters: Parameters ,callback: @escaping (Result<ReponseSignIn, RequestError>) -> Void){
        let urlFull = URL(string: api + url)
        session.requestIn(url: urlFull!,method: HTTPMethod.post, parameters: parameters) {  dataResponse in
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(ReponseSignIn.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    
    // MARK: - Management
    func signUpRequest(url:String, method: HTTPMethod, parameters: Parameters ,callback: @escaping (Result<Reponse, RequestError>) -> Void){
        let urlFull = URL(string: api + url)
        session.requestUp(url: urlFull!,method: HTTPMethod.post, parameters: parameters) {  dataResponse in
            guard let data = dataResponse.data else{
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(Reponse.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    func getNoOfSchool(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<NoSchool, RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.requestStreet(url: urlFull!, method: .post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(NoSchool.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
       
   
    func getAllCity(url:String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<City,RequestError>) -> Void){
        let urlFull = URL(string: api + url)
        session.requestCity(url: urlFull!, method: HTTPMethod.post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else{
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(City.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
           callback(.success(dataDecoded))
        }
    }
    
    func getAllSchools(url:String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<School,RequestError>) -> Void){
        let urlFull = URL(string: api + url)
        session.requestSchool(url: urlFull!, method: HTTPMethod.post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else{
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(School.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
           callback(.success(dataDecoded))
        }
    }

    func getLevel(url:String, method: HTTPMethod, parameters: Parameters ,callback: @escaping(Result<Level, RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.requestLevel(url: urlFull!, method: .post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else{
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(Level.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }

    }
    
    func addNewSchool(url:String, method: HTTPMethod, parameters: Parameters ,callback: @escaping (Result<NewSchool, RequestError>) -> Void){
        let urlFull = URL(string: api + url)
        session.requestAddNewSchool(url: urlFull!,method: HTTPMethod.post, parameters: parameters) {  dataResponse in
            guard let data = dataResponse.data else{
                callback(.failure(.noData))
                return
            }
            guard dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(NewSchool.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
            
        }
    }
    
    func getStudent(pagining: Bool, url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<[Student],RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        if pagining && isPagination { return }
        else if ((pagining && !isPagination) || (!pagining )){
            isPagination = true
            session.requestStudents(url: urlFull!, method: HTTPMethod.post, parameters: parameters){ dataResponse in
                guard let data = dataResponse.data else {
                    callback(.failure(.noData))
                    return
                }
                guard  dataResponse.response?.statusCode == 200 else {
                    callback(.failure(.invalidResponse))
                    return
                }
                guard let dataDecoded = try? JSONDecoder().decode([Student].self, from: data) else {
                    callback(.failure(.undecodableData))
                    return
                }
                callback(.success(dataDecoded))
                
                    self.isPagination = false
                         
            }
        }
   }
    
    func sendCurrentMessage(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<Message,RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.sendMessages(url: urlFull!, method: HTTPMethod.post, parameters: parameters){ dataResponse in
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard  dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(Message.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    
    func getMessageBetweenTowStudents(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<GetMessages,RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.getMessages(url: urlFull!, method: HTTPMethod.post, parameters: parameters){ dataResponse in
           
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard  dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(GetMessages.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
            }
        }
    func getAllYears(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<Getyears,RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.requestAllYears(url: urlFull!, method: .post, parameters: parameters) { dataResponse in
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard  dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(Getyears.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    func getAllLastMessages(url: String, method: HTTPMethod, parameters: Parameters, callback: @escaping(Result<Allmessages,RequestError>)-> Void){
        let urlFull = URL(string: api + url)
        session.requestAllLastMessages(url: urlFull!, method: HTTPMethod.post, parameters: parameters){ dataResponse in
        
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard  dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(Allmessages.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded))
        }
    }
    
    func uploadImageProfile(multipartFromData: MultipartFormData, url: String, method: HTTPMethod, callback: @escaping(Result<UploadPhotoElement,RequestError>)-> Void){
        let urlFull = URL(string: api + url)!
        session.uploadImage(multipartFromData: multipartFromData, url: urlFull, method: .post) { dataResponse in
            
            guard let data = dataResponse.data else {
                callback(.failure(.noData))
                return
            }
            guard  dataResponse.response?.statusCode == 200 else {
                callback(.failure(.invalidResponse))
                return
            }
            guard let dataDecoded = try? JSONDecoder().decode(UploadPhoto.self, from: data) else {
                callback(.failure(.undecodableData))
                return
            }
            callback(.success(dataDecoded.first!))
        }
    }
  }

  
