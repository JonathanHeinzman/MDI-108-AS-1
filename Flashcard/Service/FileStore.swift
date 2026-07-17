//
//  FileStore.swift
//  Flashcard
//
//  Created by Jonathan Heinzman on 7/8/26.
//

import Foundation


// Menu with oprions, of type error
enum FileStoreError: Error{
    case invalidDocumentDirectory
}


struct FileStore{
    
    private var fileName: String
    
    init(fileName: String = "decks.json") {
        self.fileName = fileName
    }
    
    // func that helps us select the folder
    
    private func fileURL() throws -> URL {
        // With filemanager we are able to search for files
        guard let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else{
            throw FileStoreError.invalidDocumentDirectory
        }
        
        // Documents/Flashcard/decks.json
        return docs.appendingPathComponent(fileName)
    }
    
    // Generic Type = <T:Decodable>
    // Positional Argument = _
    // Arrow -> Returns that type of value
    // Throws = If there is an error we can handle that error by throwing something
    func load<T:Decodable>(_ type: T.Type) throws -> T{
        // We need the location of the file
        let url = try fileURL()
        
        // We neeed the data of the file
        let data = try Data(contentsOf: url)

        // We use JSONDecoder to DECODE(Translate data to a model)
        // What's the type that we are using to DECODE(Translate) the data
        //  -> The model(Flashcard or Deck)
        return try JSONDecoder().decode(T.self, from: data)
        
        
    }
    
    // MODEL PARSE TO JSON
    // SwiftObject ->JSON(raw text)
    func save<T:Encodable>(_ value: T) throws {
        // GET THE LOCATION OF THE FILE
        let url = try fileURL()
        // USE THE MODEL FROM THE PARAMETER TO PARSE INTO A JSON(RAW DATA)
        let data = try JSONEncoder().encode(value)
        
        // Save the dara on thar location
        try data.write(to: url, options: .atomic)
        
    }
    
    func delete() throws {
        let url = try fileURL()
        if FileManager.default.fileExists(atPath: url.path()){
            try FileManager.default.removeItem(at: url)
        }
    }
    
    
    
}
