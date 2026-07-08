import SwiftUI
import SwiftData


@main
struct OfflineDictionaryApp: App {


    var body: some Scene {


        WindowGroup {


            ContentView()


        }


        .modelContainer(
            for:[
                Folder.self,
                FavoriteWord.self
            ]
        )


    }


}
