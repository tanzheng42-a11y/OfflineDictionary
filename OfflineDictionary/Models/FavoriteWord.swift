import Foundation
import SwiftData


@Model
class FavoriteWord {


    var word:String


    var meaning:String


    var createdAt:Date = Date()


    var folder:Folder?



    init(
        word:String,
        meaning:String
    ){

        self.word = word

        self.meaning = meaning

        self.createdAt = Date()

    }


}
