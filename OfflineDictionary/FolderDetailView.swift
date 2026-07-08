import SwiftUI
import SwiftData


struct FolderDetailView:View{


    var folder:Folder


    @Environment(\.modelContext)
    private var context



    var body:some View{


        List{


            ForEach(folder.words){ word in



                VStack(
                    alignment:.leading,
                    spacing:8
                ){


                    HStack{


                        Text(
                            word.word
                        )
                        .font(
                            .headline
                        )


                        Spacer()



                        Image(
                            systemName:
                            "calendar"
                        )
                        .foregroundColor(
                            .gray
                        )



                        Text(
                            formatDate(
                                word.createdAt
                            )
                        )
                        .font(
                            .caption
                        )


                    }




                    Text(
                        word.meaning
                    )
                    .font(
                        .subheadline
                    )



                }



                .swipeActions{


                    Button(
                        role:.destructive
                    ){


                        context.delete(
                            word
                        )


                    }label:{


                        Image(
                            systemName:
                            "trash"
                        )


                    }


                }



            }


        }



        .navigationTitle(
            folder.name
        )


    }






    func formatDate(
        _ date:Date
    )->String{


        let formatter =
        DateFormatter()


        formatter.dateFormat =
        "yyyy/MM/dd"



        return formatter.string(
            from:date
        )


    }



}
