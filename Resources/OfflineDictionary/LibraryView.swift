import SwiftUI
import SwiftData


struct LibraryView:View{


    @Query
    private var folders:[Folder]



    var body:some View{


        NavigationStack{


            List(folders){folder in



                NavigationLink{


                    FolderDetailView(
                        folder:folder
                    )


                }label:{


                    Text(
                        "📁 \(folder.name)"
                    )


                }



            }


            .navigationTitle(
                "我的词库"
            )


        }



    }


}
