import SwiftUI
import SwiftData


struct FolderDetailView:View{


    var folder:Folder



    @Environment(\.modelContext)
    private var context



    var body:some View{


        List{


            ForEach(folder.words){word in



                HStack{


                    VStack(
                        alignment:.leading
                    ){


                        Text(word.word)


                        Text(word.meaning)
                            .font(.caption)


                    }



                    Spacer()



                    Button{


                        context.delete(word)


                    }label:{


                        Image(
                            systemName:"trash"
                        )


                    }



                }



            }



        }



        .navigationTitle(
            folder.name
        )



    }


}
