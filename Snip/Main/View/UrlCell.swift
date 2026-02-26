import SwiftUI


struct UrlCell: View {

  
    var urlData: AllUrlModel.URLElement?
    
  
    
    var body: some View {
        Group {
            HStack(alignment:.center){
                if let imageUrl = urlData?.thumnailImage, let url = URL(string:imageUrl){
                    AsyncImage(url: url) { image in
                        image.resizable().frame(width: 100,height: 100).border(Color.gray)
                    } placeholder: {
                        placeHolderImage()
                    }

                }
                else{
                    placeHolderImage()
                        
                }
                VStack(alignment: .leading,spacing:18) {
                    Text(urlData?.url ?? "")
                        .bold()
                    Text("Click Count: \(urlData?.clickCount ?? 0)")
                }
            }
        }
 
    }
    
    @ViewBuilder
    func placeHolderImage() -> some View{
        Image(systemName: "camera.macro.slash")
            .resizable()
            .frame(width: 100,height: 100)
            .border(Color.gray)
    }
    

}
#Preview{
    UrlCell(urlData: AllUrlModel.URLElement(id: 4, url: "https://ffvii.square-enix-games.com/en-us/games/remake", shortCode: "MaZ", clickCount: 2, userID: "", createdAt: "2026-02-22T13:50:00.947Z", updatedAt: "2026-02-22T13:50:00.947Z", thumnailImage: nil))
}
