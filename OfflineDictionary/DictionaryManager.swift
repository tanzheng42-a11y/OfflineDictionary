import Foundation
import Combine


class DictionaryManager: ObservableObject {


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

            print("❌ 找不到dictionary.json")

            return
        }



        do{


            let data =
            try Data(
                contentsOf:url
            )



            // 适配你的json格式
            let dictionary =
            try JSONDecoder()
                .decode(
                    [String:String].self,
                    from:data
                )



            words =
            dictionary.map{


                Word(
                    word:$0.key,
                    meaning:$0.value
                )


            }



            print(
                "✅成功加载:",
                words.count,
                "个单词"
            )


        }
        catch{


            print(
                "❌ JSON错误:",
                error
            )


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
