import Foundation
import SwiftData


@Model
class Folder {


    var name:String


    @Relationship(
        deleteRule:.cascade
    )
    var words:[FavoriteWord] = []



    init(
        name:String
    ){

        self.name = name

    }


}
