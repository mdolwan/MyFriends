//
//  UploadPhototests.swift
//  MesAmiesTests
//
//  Created by Mohammad Olwan on 09/10/2022.
//

import UIKit
import XCTest
@testable import MesAmies
import Alamofire

class UploadPhotoTests: XCTestCase {
    
    var requestService = RequestService()
//    let multipartFormData = MultipartFormData()
//    multipartFormData.append(imageData!, withName: "fileToUpload", fileName: "\(self.userId).jpg", mimeType: "image/jpg")
//    multipartFormData.append(Data(String(self.userId).utf8), withName: "userId")
    let multipartfromData = MultipartFormData()
     let api = URL(string:"http://localhost/MyFriends/")
     let url = "uploadPhoto.php"
    func testGetData_WhenNoDataIsPassed_ThenShouldReturnFailedCallback_Get_Messages() {
        let session = FakeMesAmiesSession(fakeResponse: FakeResponse(response: nil, data: nil))
        let requestService = RequestService(session: session)
        let expectation = XCTestExpectation(description: "Wait for queue change.")
        requestService.uploadImageProfile(multipartFromData: multipartfromData , url: url, method: .post) { response in
            guard case .failure(let error) = response else {
                            XCTFail("Test getData method with no data failed.")
                            return
                        }
                        print(error)
                        XCTAssertNotNil(error)
                        expectation.fulfill()
            }
        wait(for: [expectation], timeout: 0.01)
        }
        
    func testGetData_WhenIncorrectResponseIsPassed_ThenShouldReturnFailedCallback_Get_Messages() {
        let session = FakeMesAmiesSession(fakeResponse: FakeResponse(response: FakeResponseData.responseKO, data: FakeResponseData.correctData))
        let requestService = RequestService(session: session)
        let expectation = XCTestExpectation(description: "Wait for queue change.")
        requestService.uploadImageProfile(multipartFromData: multipartfromData , url: url, method: .post){ result in
            guard case .failure(let error) = result else {
                XCTFail("Test getData method with incorrect response failed.")
                return
            }
            print(error)
            XCTAssertNotNil(error)
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 0.01)
    }
    
    func testGetData_WhenUndecodableDataIsPassed_ThenShouldReturnFailedCallback_Get_Messages() {
        let session = FakeMesAmiesSession(fakeResponse: FakeResponse(response: FakeResponseData.responseOK, data: FakeResponseData.incorrectData))
        let requestService = RequestService(session: session)
        let expectation = XCTestExpectation(description: "Wait for queue change.")
        requestService.uploadImageProfile(multipartFromData: multipartfromData , url: url, method: .post){ result in
            guard case .failure(let error) = result else {
                XCTFail("Test getData method with undecodable data failed.")
                return
            }
            print(error)
            XCTAssertNotNil(error)
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 0.01)
    }
    
    func testGetData_WhenCorrectDataIsPassed_ThenShouldReturnSuccededCallback_Get_Messages() {
        let session = FakeMesAmiesSession(fakeResponse: FakeResponse(response: FakeResponseData.responseOK, data: FakeResponseData.uploadPhotoProfile))
        let requestService = RequestService(session: session)
        let expectation = XCTestExpectation(description: "Wait for queue change.")
        requestService.uploadImageProfile(multipartFromData: multipartfromData , url: url, method: .post) { dataResponse in
            
            guard case .success(let data) = dataResponse else {
                XCTFail("Test getData method with correct data failed.")
                return
            }
            XCTAssertTrue(data.userID == "2")
            print(data.userID)
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 0.01)
    }
}
