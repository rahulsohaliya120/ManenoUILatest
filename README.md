# ManenoUI

[![CI Status](https://img.shields.io/travis/Antalinka/ManenoUI.svg?style=flat)](https://travis-ci.org/Antalinka/ManenoUI)
[![Version](https://img.shields.io/cocoapods/v/ManenoUI.svg?style=flat)](https://cocoapods.org/pods/ManenoUI)
[![License](https://img.shields.io/cocoapods/l/ManenoUI.svg?style=flat)](https://cocoapods.org/pods/ManenoUI)
[![Platform](https://img.shields.io/cocoapods/p/ManenoUI.svg?style=flat)](https://cocoapods.org/pods/ManenoUI)


# Requirements
+ iOS 11.2 +
+ Installed cocoapods https://cocoapods.org/
+ accessibility remove/setup on 2 places: podspec and pod file. On pod file set name 
  pod 'ManenoAccessibility', :git => 'https://Antalinka@bitbucket.org/maneno/maneno-accessibility.git'

 
# CocoaPods
1. Add a pod entry for `ManenoUI` to your Podfile 
```ruby
source 'https://Antalinka@bitbucket.org/maneno/maneno-pod-spec.git'

target 'TargetName' do
  use_frameworks!
  pod 'ManenoUI'
end
```
2. Install the pod(s) by running 
```ruby
pod install
```
3. Include `ManenoUI` wherever you need it with `import ManenoUI`.

# Usage
Before using call: 
```swift
 func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplicationLaunchOptionsKey: Any]?) -> Bool {
        ManenoUI.setup()
        return true
    }
```


## Open Close animation 
Use BookAnimationView. You need to setup number of sheets and 3 images: cover, and opened left and right. Also you can customize each page in book. See available initialization  

*Example:*

```
bookView = BookAnimationView(frame: CGRect(x: 0, y: 0, width: bookWidth, height: bookHeight),
                             numberOfSheets: 4,
                             coverImage: UIImage(named: "bookCover"),
                             coverBgColor: #colorLiteral(red: 0.9529411793, green: 0.6862745285, blue: 0.1333333403, alpha: 1),
                             leftImage: UIImage(named: "leftBookImg"),
                             rightImage: UIImage(named: "rightBookImg"),
                             initialState: .close)
bookView.animationPoints = [0, 0.05, 0.2, 0.4,
                            0.6, 0.8, 0.85, 0.9]
bookView.rotationPoints = [0, 0.2, 0.3, 0.42,
                           0.6, 0.4, 0.2, 0]
```

Depece of initial state: close or open after call animation it shows open or close
```
bookView.animate()
```

## OpenBook transition animation
Use `BookTransitionHandler` to show open book transition.
1. Initialize with `AnimatedBookView` on your ViewController. 
2. Call appearAnimation when needed.
3. Setup transition delegate to detailsVC
4. Both VCs should conform `ManenoViewTransitionAnimatorProtocol`

```swift
//1
override func viewDidLoad() {
    super.viewDidLoad()
    let transitionHandler = BookTransitionHandler(bookView: bookView)
}

//2
override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    transitionHandler.appearBookAnimation {
        self.showDetailsVC()
    }
}

//3
func showDetailsVC() {
    let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
    let vc = storyboard.instantiateViewController(withIdentifier: "DetailsViewController")
    vc.transitioningDelegate = transitionHandler
    show(vc, sender: self)
}

//4
extension DetailsViewController: ManenoViewTransitionAnimatorProtocol {
    var animatedView: UIView {
        return bookAnimatedView
    }
}

//4
extension ViewController: ManenoViewTransitionAnimatorProtocol {
    var animatedView: UIView {
        return bookView
    }
}
```

## TableNode animation 
Difference between CollectionNode and TableNode is TableNode has a header, and contents collection view inside, as a second row in section
To show tableNode animated use `ManenoHeaderBookTableNode` . Type of animation depends on CellNode
*Example:*
```swift
//create node
let tableNode              = ManenoHeaderBookTableNode(style: UITableViewStyle.plain)
tableNode.manenoDelegate   = self
tableNode.manenoDataSource = self

//return type of node
func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
    return ManenoBookCellNode()
}

//setup header
func manenoTitleData(in tableNode: ManenoHeaderBookTableNode, for section: Int) -> (String?, String?) {
    return ("MY SHELF", "8")
}

//start animation 
tableNode.show(animated: true)

//reset animation
tableNode.reset()
````

## CollectionNode animation 
To show collectionNode animated use `ManenoBookCollectionNode` . Type of animation depends on CellNode
*Example:*
```swift
//create node
let collectionNode = ManenoBookCollectionNode(frame: self.node.bounds)
collectionNode.dataSource = self
collectionNode.manenoDelegate = self

//return type of node
public func collectionNode(_ collectionNode: ASCollectionNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
    return ManenoBookCellNode()
}

//start animation 
collectionNode.show(animated: true)

//reset animation
collectionNode.reset()
````

## Labels
Use ```CounterView``` to create label with text. Its size is calculated dynamic, so you don't need setup its width and height. Call `.intrinsicContentSize` if you want to calculate its size.

*Example:*
```swift
let levelLabel   = CounterView()
levelLabel.text  = "LEVEL "
levelLabel.count = "504"

levelLabel.textStyle  = CounterView.DefaultConfiguration.white.style()
levelLabel.countStyle = CounterView.DefaultConfiguration.funchsiaPink.style()

view.addSubview(levelLabel)
levelLabel.translatesAutoresizingMaskIntoConstraints = false

levelLabel.centerYAnchor.constraint(equalTo: self.view.centerYAnchor).isActive = true
levelLabel.centerXAnchor.constraint(equalTo: self.view.centerXAnchor).isActive = true
```

Disable label `let disableLabel = DisabledCounterView()`


## Buttons
There are several types of buttons: `PrimaryButton1, PrimaryButton2, CircleButton, RoundedRectButton`
use ```BaseShapeButtonConfiguration``` to setup gradient color, font and etc.

*Example:*
```swift
let button = PrimaryButton1(frame: CGRect(x: 200, y: 200, width: 200, height: 67), configuration: .default)
button.setTitle("+ Add new", for: .normal)
button.isEnabled = true
button.iconImage = UIImage(named: "Image_name")
self.view.addSubview(button)
```
*Menu button:*
```swift
let menuButton = MenuButton(frame: CGRect(origin: .zero, size: UIButton.defaultIconSize), configuration: .yellow)
self.view.addSubview(menuButton)
```

*Default button:*
```swift
let backButton = BaseShapeButton(.back)
self.view.addSubview(backButton)
```
## Slider
Use `ManenoSlider` to initialized it
to get start/end/change events conform `ProgressProtocol` protocol 

*Example:*
```swift
let slider = ManenoSlider(frame: CGRect(x: 0, y: 0, width: 400, height: 50))
slider.center = self.view.center
slider.delegate = self
self.view.addSubview(slider)
```
```swift
extension ViewController: ProgressProtocol {
    func touchBegan(sender: UIView, event: UIEvent?) {
        if let slider = sender as? ManenoSlider {
        }
    }
    
    func touchChanged(sender: UIView, event: UIEvent?) {
        if let slider = sender as? ManenoSlider {
        }
    }
    
    func touchEnd(sender: UIView, event: UIEvent?) {
        if let slider = sender as? ManenoSlider {
        }
    }
}
```

## Progress bar
Use `ManenoProgressView`  To setup colors use ManenoProgressView.Style property
*Example:*
```swift
let progressView = ManenoProgressView()
progressView.delegate = self
progressView.progress = 0.5
progressView.isTouchable = true
```

## Colors
*Get gradient colors*
```swift
let gradientColors = UIColor.manenoYellowGradientColors
```
*Create gradient layer*
```swift
let gradientColors = UIColor.manenoYellowGradientColors
let layer = CAGradientLayer.gradient(gradientColors, direction: .topToBottom)
```
*Create gradient view*
```swift
let gradientColors = UIColor.manenoYellowGradientColors        
let gradientView = ManenoGradientView()
gradientView.setupGradient(gradientColors, direction: .topToBottom)
```
*If you use ManenoGradientView on cell don't forget reset gradient here* 
```swift
override func prepareForReuse() {
    super.prepareForReuse()
    gradientView.reset()
}
```
*To use dynamic Color use*
```swift
let color = UIColor.dynamicColor(lightColor: .white, darkColor: .black) 
```
Default colors you can use from both: storyboard and code. *Example:*
```swift
let color = UIColor.manenoBgIndigo
```

## Typography
Samle how to use text style. You can use one of default styles or create own using `ManenoTextStyle.custom(lightColor: UIColor, darkColor: UIColor, font: UIFont)` init. 
Dark and light mode is enabled only for iOS  13 and above.

```swift
let textLabel = UILabel()
textLabel.setupAttributedTitle("Heading 1", style: .balooHeading1, attributes: nil)
self.view.addSubview(textLabel)

let textLabel1 = UILabel()
textLabel1.text = "Heading 1"
textLabel1.setupStyle(.balooHeading1)
self.view.addSubview(textLabel1)
```


## TabDisplayNode

```swift
let contentNode = TabDisplayNode(withBlock: {
    return UIImageView(image: UIImage(named:"category"))
}, type: .categories1, sizeOptions: .small)
addSubnode(contentNode)


let contentNode1 = TabDisplayNode(withBlock: {
    return UIImageView(image: UIImage(named:"category"))
})
contentNode!.text = "Adventures"
addSubnode(contentNode1)

```

## ManenoSegmentedControl

```swift
let segmentControl = ManenoSegmentedControl(items: ["Dragons", "Filter"])
segmentControl.selectedSegmentIndex = 1
segmentControl.addTarget(self, action: #selector(tapped(_:)), for: .valueChanged)
```

## ManenoReadingBarView

```swift
speedButton = tabBar.addSpeedButton(to: .left)
speedButton!.text = "Reading speed x1"
speedButton!.addLeftTarget(self, action: #selector(onSpeedLeft(_:)), for: .touchUpInside)
speedButton!.addRightTarget(self, action: #selector(onSpeedRight(_:)), for: .touchUpInside)

let counterLabel = tabBar.addCounterLabel()
counterLabel.leftText = "2.00 "
counterLabel.rightText = "/ 56.00"

_ = tabBar.addBackwardButton()
_ = tabBar.addPlayButton()
_ = tabBar.addForwardButton()
_ = tabBar.addSleepTimerButton()
```
or use customize function
```swift
let musicButton = ManenoDoubleSideButton.manenoButton(with: .music)
musicButton.backgroundColor = backgroundColor
tabBar.add(customView: musicButton, to: .center)
```

## UserNarrationCell

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "identifier") as! UserNarrationCell
cell.userURL = userURL
cell.text = "Username"
cell.isSeparatorHidden = indexPath.row == (userListVMs.count - 1)
```

##ManenoTabBar
```swift
manenoTabBar?.dataSource = self
manenoTabBar?.setupUI()

extension UITabViewController: ManenoTabBarDataSource {
    func tabBarAnimationView(_ tabBar: ManenoTabBar, for index: Int) -> UIView? {
        let lottieView = LottieAnimationView()
        lottieView.animationName = animationNames[index]
        return lottieView
    }
    
    func manenoNumberOfItems(in tabBar: ManenoTabBar) -> Int {
        return animationNames.count
    }
}
```
## Author

Antalinka, yantalinka@gmail.com

## License

ManenoUI is available under the MIT license. See the LICENSE file for more info.
