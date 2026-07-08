import SwiftUI


struct WordDetailView:View{


    var word:Word



    @State
    private var showPicker=false




    var body:some View{


        VStack(
            spacing:30
        ){



            Text(word.word)
                .font(
                    .largeTitle
                )



            Text(word.meaning)



            Button{


                showPicker=true


            }label:{


                Text(
                    "📁 加入收藏夹"
                )
                .font(
                    .title2
                )


            }


            .buttonStyle(
                .borderedProminent
            )


        }



        .sheet(
            isPresented:$showPicker
        ){


            FolderPickerView(
                word:word
            )


        }


    }


}
