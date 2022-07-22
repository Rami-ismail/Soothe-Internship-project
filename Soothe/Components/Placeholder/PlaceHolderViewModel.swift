//
//  PlaceHolderViewModel.swift
//  Soothe
//
//  Created by MyMac on 28/06/2022.
//

import Foundation
import Combine
class PlaceholderViewModel{
    @Published var ishidden :Bool = false
    init(model : Placeholder){
        self.model = model
    }
    var model : Placeholder
    var image : String {
        return model.image
    }
    var headline : String{
        return model.headline
    }
    var underline : String{
        return model.underline
    }
    func buttonTap(){
        self.ishidden = true;
        }
}

