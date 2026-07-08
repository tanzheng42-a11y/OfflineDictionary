import SwiftUI
import SwiftData


struct ContentView:View {


    @StateObject
    private var dictionary =
    DictionaryManager()



    @State
    private var searchText = ""



    @State
    private var selectedWord:Word?



    @Environment(\.modelContext)
    private var context




    var body: some View {



        TabView{


            NavigationSplitView{


                List(
                    dictionary.search(
                        keyword:searchText
                    ),
                    selection:$selectedWord
                ){word in


                    Text(word.word)
                        .tag(word)


                }



            }detail:{



                if let word =
                    selectedWord{


                    WordDetailView(
                        word:word
                    )



                }
                else if searchText.isEmpty{


                    HomeView()



                }
                else{


                    Text(
                        "没有找到"
                    )


                }



            }

            .searchable(
                text:$searchText
            )

            .tabItem{


                Label(
                    "搜索",
                    systemImage:"magnifyingglass"
                )

            }






            LibraryView()


            .tabItem{


                Label(
                    "词库",
                    systemImage:"book"
                )


            }



        }



        .onAppear{


            createFolders()


        }



    }






    func createFolders(){



        let folders =
        try?
        context.fetch(
            FetchDescriptor<Folder>()
        )



        if folders?.isEmpty ?? true{


            context.insert(
                Folder(name:"SAT")
            )


            context.insert(
                Folder(name:"TOEFL")
            )


            context.insert(
                Folder(
                    name:"Advanced Placement"
                )
            )


        }



    }


}
