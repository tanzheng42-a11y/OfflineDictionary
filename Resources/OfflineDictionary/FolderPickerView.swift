import SwiftUI
import SwiftData


struct FolderPickerView:View{


    var word:Word


    @Query
    private var folders:[Folder]


    @Environment(\.modelContext)
    private var context




    var body:some View{


        List(folders){folder in


            Button{


                let new =
                FavoriteWord(
                    word:word.word,
                    meaning:word.meaning
                )


                new.folder=folder


                context.insert(new)



            }label:{


                Text(folder.name)


            }



        }



    }


}
