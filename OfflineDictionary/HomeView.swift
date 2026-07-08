import SwiftUI
import SwiftData


struct HomeView:View {


    @Query
    private var words:[FavoriteWord]


    @Query
    private var folders:[Folder]



    var body: some View{


        ScrollView{


            VStack(
                alignment:.leading,
                spacing:25
            ){



                Text(
                    "你好 👋"
                )
                .font(
                    .largeTitle
                )



                Text(
                    "今天复习几个单词吧"
                )



                Text(
                    "📚 收藏数量 \(words.count)"
                )
                .font(
                    .title2
                )



                Text(
                    "🔥 今日单词"
                )
                .font(
                    .title2
                )



                if let word =
                    words.randomElement(){


                    Text(word.word)
                        .font(.title)



                    Text(word.meaning)


                }



                Text(
                    "📁 分类"
                )
                .font(
                    .title2
                )



                ForEach(folders){folder in


                    Text(
                        "\(folder.name): \(folder.words.count)"
                    )


                }



            }


            .padding()



        }



    }


}
