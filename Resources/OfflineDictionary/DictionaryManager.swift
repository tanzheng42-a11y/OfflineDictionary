import Foundation


class DictionaryManager:
ObservableObject {


    @Published
    var words:[Word] = []



    init(){

        load()

    }



    func load(){


        guard let url =
                Bundle.main.url(
                    forResource:"dictionary",
                    withExtension:"json"
                )
        else{

            print("找不到json")

            return

        }




        do{


            let data =
            try Data(
                contentsOf:url
            )


            words =
            try JSONDecoder()
                .decode(
                    [Word].self,
                    from:data
                )


        }
        catch{


            print(error)

        }


    }






    func search(
        keyword:String
    )->[Word]{



        if keyword.isEmpty{

            return []

        }



        return words.filter{


            $0.word
            .lowercased()
            .contains(
                keyword.lowercased()
            )


        }



    }


}
