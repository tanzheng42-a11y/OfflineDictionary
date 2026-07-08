import SwiftUI
import SwiftData


struct LibraryView: View {


    @Query
    private var folders:[Folder]



    var body: some View {


        NavigationStack {


            List {


                if folders.isEmpty {


                    Text(
                        "暂无收藏夹"
                    )


                }
                else {



                    ForEach(
                        folders
                    ) { folder in



                        NavigationLink {



                            FolderDetailView(
                                folder: folder
                            )



                        } label: {



                            HStack {



                                Image(
                                    systemName:
                                    "folder.fill"
                                )



                                Text(
                                    folder.name
                                )



                                Spacer()



                                Text(
                                    "\(folder.words.count)"
                                )
                                .foregroundColor(
                                    .gray
                                )



                            }



                        }



                    }



                }



            }


            .navigationTitle(
                "我的词库"
            )


        }


    }


}
