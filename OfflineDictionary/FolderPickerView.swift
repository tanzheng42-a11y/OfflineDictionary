import SwiftUI
import SwiftData


struct FolderPickerView:View{


    var word:Word



    @Query
    private var folders:[Folder]



    @Query
    private var favoriteWords:[FavoriteWord]



    @Environment(\.modelContext)
    private var context



    @Environment(\.dismiss)
    private var dismiss




    var body:some View{


        NavigationStack{


            List(folders){ folder in



                Button{



                    addWord(
                        to: folder
                    )



                }label:{



                    HStack{


                        Image(
                            systemName:"folder.fill"
                        )



                        Text(
                            folder.name
                        )



                        Spacer()



                        if isAlreadySaved(
                            in:folder
                        ){

                            Text(
                                "已收藏"
                            )
                            .foregroundColor(.gray)

                        }



                    }



                }



            }


            .navigationTitle(
                "选择收藏夹"
            )


        }



    }






    // 判断是否已经存在

    func isAlreadySaved(
        in folder:Folder
    )->Bool{


        folder.words.contains{


            $0.word.lowercased()
            ==
            word.word.lowercased()


        }


    }






    // 添加单词

    func addWord(
        to folder:Folder
    ){



        // 如果已经存在
        if isAlreadySaved(
            in:folder
        ){


            dismiss()

            return

        }




        let newWord =
        FavoriteWord(
            word:word.word,
            meaning:word.meaning
        )



        newWord.folder =
        folder



        context.insert(
            newWord
        )



        dismiss()



    }



}
