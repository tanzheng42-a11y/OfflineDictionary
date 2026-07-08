import SwiftUI
import SwiftData


struct ContentView: View {


    @StateObject
    private var dictionary = DictionaryManager()



    @State
    private var searchText = ""



    @State
    private var selectedWord: Word?



    @Environment(\.modelContext)
    private var context





    var body: some View {



        TabView {



            // 搜索页面

            NavigationSplitView {


                List(
                    dictionary.search(
                        keyword: searchText
                    ),
                    selection: $selectedWord
                ) { word in



                    Text(
                        word.word
                    )
                    .tag(word)



                }



            } detail: {



                if let word = selectedWord {



                    WordDetailView(
                        word: word
                    )



                }
                else if searchText.isEmpty {



                    HomeView()



                }
                else {



                    Text(
                        "没有找到单词"
                    )



                }


            }

            .searchable(
                text: $searchText
            )

            .tabItem {



                Label(
                    "搜索",
                    systemImage: "magnifyingglass"
                )



            }






            // 收藏夹页面

            LibraryView()



                .tabItem {



                    Label(
                        "收藏",
                        systemImage: "folder"
                    )



                }




        }


        // 程序启动时创建文件夹

        .onAppear {


            createFolders()


        }



    }







    // MARK: - 创建默认收藏夹


    func createFolders() {



        let descriptor =
        FetchDescriptor<Folder>()



        let existingFolders =
        (try? context.fetch(descriptor))
        ?? []



        let folderNames =
        existingFolders.map {


            $0.name


        }





        if !folderNames.contains("SAT") {


            context.insert(

                Folder(
                    name: "SAT"
                )

            )


        }





        if !folderNames.contains("TOEFL") {


            context.insert(

                Folder(
                    name: "TOEFL"
                )

            )


        }






        if !folderNames.contains("Advanced Placement") {


            context.insert(

                Folder(
                    name: "Advanced Placement"
                )

            )


        }




        // 保存数据库

        try? context.save()



    }



}
