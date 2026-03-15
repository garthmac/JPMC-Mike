'From VisualWorks® Personal Use Edition, 8.3 of July 28, 2017 on March 15, 2026 at 2:06:12 PM'!


CodeComponent create: #package named: 'Garth'!"Package Garth*"!


CodeComponent type: #package named: 'Garth' property: #comment value: 'Smalltalk Technical Interview Exercises
V1.4 2026
Introduction
This is a set of technical exercises for you to work through on your own. Code these exercises in a Smalltalk environment of your choice. Export your code, as described at the end of this document, and email it back to our HR partner who contacted you originally.
If after an interview phone screen, we would like you to proceed to the technical interview, then we will share this document with you. Our expectation is that you will have worked through these exercises and we can discuss your answers on a Zoom screenshare.
Exercise Prerequisites
You need the following:
	A personal computer with Zoom installed, that allows screensharing
	A graphical Smalltalk programming environment you are comfortable using
If you do not have Smalltalk experience, and you want to do these exercises, please look at Pharo Smalltalk. You should be able to find material online that describes the basic syntax and how to make classes. Pharo runs on all major OS.
The overall exercise
We want you to create a small object model that loosely resembles our system. We will ask you to create domain classes, test classes, and to fill them with code and structure. Your test classes should pass. See how much you can implement; we are interested in discussing your experience and what you produce. There is no right or wrong answer necessarily.
Save your code as you go along, and export it when you are finished.'!

Smalltalk.Core defineClass: #CashflowProductTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.CashflowProductTest comment:
'CashflowProductTest is used by loaded Cincom SUnit package to test the Frame subclass

Unobvious aspects of the implementation...none
'!

Smalltalk.Core defineClass: #TradeTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.TradeTest comment:
'TradeTest is used by loaded Cincom SUnit package to test the Frame subclass

Unobvious aspects of the implementation...none
'!

Smalltalk.Core defineClass: #NamespaceTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Smalltalk.Core defineClass: #Frame
	superclass: #{Core.Object}
	indexedType: #none
	private: false
	instanceVariableNames: 'name '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Frame comment:
'Exercise 1: Class Layout
1.1 Create 2 core classes first
	Frame
	Namespace
Namespaces contain Frames. The Namespace is the only class not related to Frame.
1.2 Then create this class hierarchy below Frame
	Party
	Book
	Portfolio
	Trade
	Market
	Product
		CashflowProduct

Unobvious aspects of the implementation...see 2.1 Frame
Frames can have a name and are constructed with one if required
A Frame without a name is anonymous, and can be useful for testing
You can ask Frames for their name
Frame itself is generally abstract but we don''t care about this constraint. Sometimes it can be useful to create one
We indicate later in this document, using in a non-Smalltalk syntax, making certain types of Frames with given names. You need to translate this to your specific implementation.

Instance Variables:
	name	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of name

'!

Smalltalk.Core defineClass: #Namespace
	superclass: #{Core.Object}
	indexedType: #none
	private: false
	instanceVariableNames: 'frames '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Namespace comment:
'Exercise 1: Class Layout
1.1 Create 2 core classes first
	Frame
	Namespace
Namespaces contain Frames. The Namespace is the only class not related to Frame.

Unobvious aspects of the implementation are that Namespace is not a NameSpace instance.
It could be changed to be one if required...see 2.2 Namespace
You can add a Frame to a Namespace if it''s not anonymous.
You can ask a Namespace for a Frame, if you know its name.

Have a way to create an example Namespace outside of any test classes. This namespace should be interestingly populated. Add to it example frames as you proceed through the exercises.
A Namespace can be asked if it''s empty.

Instance Variables:
	frames	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of frames

'!

Smalltalk.Core defineClass: #FrameTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.FrameTest comment:
'FrameTest is used by loaded Cincom SUnit package to test the Abstract class Frame

Unobvious aspects of the implementation...none

'!

Smalltalk.Core defineClass: #Book
	superclass: #{Core.Frame}
	indexedType: #none
	private: false
	instanceVariableNames: 'owner portfolio '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Book comment:
'2.3 Book
An example Book might be called ''European Book''
A book contains one Portfolio
A book has an owner which is a Party.

Unobvious aspects of the implementation.
Implement presentValueForMarket: aMarket, This is the present value of its Portfolio
Add an example Trade somewhere in the Book''s portfolio structure

Instance Variables:
	owner	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of owner
	portfolio	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of portfolio

'!

Smalltalk.Core defineClass: #BookTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.BookTest comment:
'BookTest is used by loaded Cincom SUnit package to test the Frame subclass

Unobvious aspects of the implementation...none
'!

Smalltalk.Core defineClass: #Portfolio
	superclass: #{Core.Frame}
	indexedType: #none
	private: false
	instanceVariableNames: 'trades portfolios '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Portfolio comment:
'2.7 Portfolio
Can contain an ordered collection of Trades
Can contain an ordered collection of Portfolios
Can be asked if it is empty
Can have a Trade added
Can have a Portfolio added
Update the example Namespace with a Portfolio structure (where indentation indicates child):
Portfolio(''European Portfolio'')
o	Portfolio(''UK Portfolio'')
o	Portfolio(''France Portfolio'')
o	Portfolio(''Germany Portfolio'')

Update the example ''European Book'' so that its Portfolio is ''European Portfolio'' above

2.8 Create these Portfolio iterators where each Portfolio in the iteration is passed to the block:
	Portfolio>>allChildPortfoliosDo: aBlock
	Portfolio>>allPortfoliosDo: aBlock
The first only considers the children, the second evaluates the receiver first then proceeds as before
Using these iterators, create convenient methods that return the result of the iteration in an OrderedCollection.
	Portfolio>>allChildPortfolios
	Portfolio>>allPortfolios

3.5 Portfolio
Add this iterator allTradesDo: aBlock, that recursively iterates through all trades in the Portfolio''s structure.
Implement presentValueForMarket: aMarket. The present value of the Portfolio is the present value of all the recursively contained Trades
Add an example Trade to an example Portfolio

Unobvious aspects of the implementation.

Instance Variables:
	portfolios	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of portfolios
	trades	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of trades

'!

Smalltalk.Core defineClass: #Trade
	superclass: #{Core.Frame}
	indexedType: #none
	private: false
	instanceVariableNames: 'products '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Trade comment:
'3.4 Trade
Can contain an ordered collection of Products
Know if they are empty
Have a present value which is the sum of the present value of Products
Have 0 value if they are empty
Construct a Trade with the example CashflowProduct above

Unobvious aspects of the implementation.

Instance Variables:
	products	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of products

'!

Smalltalk.Core defineClass: #MarketTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.MarketTest comment:
'MarketTest is used by loaded Cincom SUnit package to test the Frame subclass

Unobvious aspects of the implementation...none
'!

Smalltalk.Core defineClass: #PartyTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.PartyTest comment:
'PartyTest is used by loaded Cincom SUnit package to test the Frame subclass

Unobvious aspects of the implementation...none
'!

Smalltalk.Core defineClass: #Market
	superclass: #{Core.Frame}
	indexedType: #none
	private: false
	instanceVariableNames: 'date discountRate '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Market comment:
'Exercise 3: Financial modelling
3.1 Market
Contains a Date
Contains a discount rate, default to 3.71% as a floating point number
Create 2 Markets in the example Namespace with the same default rate but these dates
o	2026-01-01
o	2027-01-01
Name them where the date is encoded in the name in some simple manner

Unobvious aspects of the implementation.

Instance Variables:
	date	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of date
	discountRate	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of discountRate

'!

Smalltalk.Core defineClass: #PortfolioTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.PortfolioTest comment:
'PortfolioTest is used by loaded Cincom SUnit package to test the Frame subclass

Unobvious aspects of the implementation...none
'!

Smalltalk.Core defineClass: #Product
	superclass: #{Core.Frame}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Product comment:
'3.2 Product
Is abstract, but we don''t care about this constraint
Implement an empty or abstract method presentValueForMarket: aMarket
Subclasses will implement this generating their present value (PV) at the date of the given Market, using a standard discounting calculation

3.3 CashflowProduct 
A concrete Product
Has a payment Date
Has an amount, an Integer
After the payment Date, the present value of the product is 0, because the payment is assumed already made
On the payment Date, the present value is just the amount
Before the payment Date, the present value is discounted to the date of the given Market using its discount rate 
Get a standard PV formula online
Have a test that checks a CashflowProduct for present value for these properties
o	amount=1063
o	payment date is the date of the second Market above
And these conditions
o	the first market
o	the second market
o	the day after the second market

Unobvious aspects of the implementation...has a name

'!

Smalltalk.Core defineClass: #CashflowProduct
	superclass: #{Core.Product}
	indexedType: #none
	private: false
	instanceVariableNames: 'paymentDate amount '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.CashflowProduct comment:
'3.3 CashflowProduct 
A concrete Product
Has a payment Date
Has an amount, an Integer
After the payment Date, the present value of the product is 0, because the payment is assumed already made
On the payment Date, the present value is just the amount
Before the payment Date, the present value is discounted to the date of the given Market using its discount rate 
Get a standard PV formula online...

Basic PV Formula
	The standard formula for calculating present value is:
	PV= C/((1+i) raisedTo: n)
	C: Future cash flow amount
	i: Interest rate per period (expressed as a decimal)
	n: Number of compounding periods until the cash flow is received

Have a test that checks a CashflowProduct for present value for these properties
o	amount=1063
o	payment date is the date of the second Market above
And these conditions
o	the first market
o	the second market
o	the day after the second market

Unobvious aspects of the implementation...has a name

Instance Variables:
	amount	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of amount
	paymentDate	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of paymentDate

'!

Smalltalk.Core defineClass: #Party
	superclass: #{Core.Frame}
	indexedType: #none
	private: false
	instanceVariableNames: 'books '
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.Party comment:
'2.4 Party
Party is just a subclass of Frame and reuses the superclass structure and implementation.
Parties are interesting in the real world, because they represent the ownership structure of the financial products. 

Unobvious aspects of the implementation...We don''t need any more code at this stage.

Instance Variables:
	books	<MessageForwarder | Object | ProtoObject | ProtoObject>	description of books

'!

Smalltalk.Core defineClass: #ProductTest
	superclass: #{SUnit.TestCase}
	indexedType: #none
	private: false
	instanceVariableNames: ''
	classInstanceVariableNames: ''
	imports: ''
	category: ''!

Core.ProductTest comment:
'ProductTest is used by loaded Cincom SUnit package to test the Frame subclass

Unobvious aspects of the implementation...none
'!

!Core.Frame class methodsFor: 'instance creation'!

named: aString
	"Answer a newly created and initialized instance named aString."

	^self new name: aString!

new
	"Answer a newly created and initialized instance."

	^super new initialize! !


!Core.Frame methodsFor: 'accessing'!

name

	^name!

name: anObject

	name := anObject! !

!Core.Frame methodsFor: 'testing'!

isAnonymous

	^self name isNil!

isParty

	^false! !

!Core.Frame methodsFor: 'printing'!

printOn: aStream

	self name isNil
		ifTrue: [super printOn: aStream]
		ifFalse: [aStream nextPutAll: self name].! !

!Core.Frame methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."

	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	name := nil.
	" *** And replace this comment with additional initialization code *** "
	^self! !


!Core.Market class methodsFor: 'instance creation'!

market26
	"self market26"
	
	^self named: 'Market:', ((Date newDay: 1 year: 2026) printFormat: #(1 2 3 $- 2 2)).!

market27
	"self market27"
	
	^self named: 'Market:', ((Date newDay: 1 year: 2027) printFormat: #(1 2 3 $- 2 2)).! !


!Core.Market methodsFor: 'derived'!

nameDate

	^Date readFrom: (self name copyFrom: 8 to: self name size) readStream! !

!Core.Market methodsFor: 'accessing'!

discountRate: aFloat

	discountRate := aFloat!

discountRate
	"multiply by 100 for percentage ie. 0.0371 is 3.71%"
	
	^discountRate!

date

	^date!

date: aDate

	date := aDate! !

!Core.Market methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."

	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	date := Date today.
	discountRate := 0.0371.
	^self! !


!Core.Product methodsFor: 'PV'!

presentValueForMarket: aMarket
	"Basic PV Formula
	The standard formula for calculating present value is:
	PV= C/((1+i) raisedTo: n)
	C: Future cash flow amount
	i: Interest rate per period (expressed as a decimal)
	n: Number of compounding periods until the cash flow is received"
	
	self subclassResponsibility! !


!Core.CashflowProduct class methodsFor: 'instance creation'!

example 
	"self example"
	
	| aCP |
	aCP := self named: 'Cashflow PV Test'.
	aCP amount: 1063.
	aCP paymentDate: (Date newDay: 1 year: 2027).
	^aCP! !


!Core.CashflowProduct methodsFor: 'accessing'!

amount

	^amount!

paymentDate: aDate

	paymentDate := aDate!

amount: anInteger

	amount := anInteger!

paymentDate

	^paymentDate! !

!Core.CashflowProduct methodsFor: 'PVAnnuities'!

presentValueForAnnuity
	"Present Value of Annuities
For a series of equal payments (an annuity), the present value can be calculated using the formula:

PV=C[ 1-(1+i) raisedTo: -n / i]

C: Payment amount per period
i: Interest rate per period
n: Total number of payments"! !

!Core.CashflowProduct methodsFor: 'PV'!

presentValueForMarket: aMarket
	"Basic PV Formula
	The standard formula for calculating present value is:
	PV= C/((1+i) raisedTo: n)
	C: Future cash flow amount
	i: Interest rate per period (expressed as a decimal)
	n: Number of compounding periods (assume yearly) until the cash flow is received"
	
	| n |
	aMarket date > self paymentDate ifTrue: [^0].
	aMarket date = self paymentDate ifTrue: [^self amount].
	n := (Date today subtractDate: aMarket nameDate) // 365.
	^self amount / ((1 + aMarket discountRate) raisedTo: n)! !

!Core.CashflowProduct methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."

	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	paymentDate := nil.
	amount := nil.
	" *** And replace this comment with additional initialization code *** "
	^self! !


!Core.Party methodsFor: 'accessing'!

books
	"owns books"

	^books!

books: aCollection

	books := aCollection! !

!Core.Party methodsFor: 'testing'!

isParty

	^true! !

!Core.Party methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."

	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	books := OrderedCollection new.
	^self! !


!Core.FrameTest methodsFor: 'testing'!

testParty

	self deny: Frame new isParty!

testAnonymous

	self assert: Frame new isAnonymous! !


!Core.BookTest methodsFor: 'testing'!

testPresentValueForMarket2

	| aMarket aBook aPV |
	aMarket:= Market market27.
	aBook := (Book named: 'Test') presentValueForMarket: aMarket.
	aPV := aBook portfolio presentValueForMarket: aMarket.
	self assert: aPV > 1102!

testPresentValueForMarket1

	| aMarket aBook aPV |
	aMarket:= Market market26.
	aBook := (Book named: 'Test') presentValueForMarket: aMarket.
	aPV := aBook portfolio presentValueForMarket: aMarket.
	self assert: aPV = 1063! !


!Core.MarketTest methodsFor: 'testing'!

testNameDate

	self assert: Market market26 nameDate year = 2026!

testDiscountRate

	self assert: Market market26 discountRate = 0.0371!

testNameDate2

	self assert: Market market27 nameDate year = 2027! !


!Core.PartyTest methodsFor: 'testing'!

testParty

	self assert: Party new isParty! !


!Core.PortfolioTest methodsFor: 'testing'!

testPortfolioChildisEmpty

	| aP2 |
	aP2 := Portfolio example portfolios detect: [:e | e  name = 'Portfolio Child'] ifNone: [].
	self assert: aP2 isEmpty.!

testBlocks

	Portfolio example allChildPortfoliosDo: 
		[:p | self deny: p isEmpty].	
	Portfolio example allPortfoliosDo: 
		[:p | self assert: p isEmpty].
	Portfolio example allTradesDo: 
		[:e | self deny: e isEmpty].!

testPresentValueForMarket

	self assert: (Portfolio example presentValueForMarket: Market market26) = 1063!

testEmpty

	self deny: Portfolio example isEmpty! !


!Core.ProductTest methodsFor: 'testing'!

testEmptyFails

	self should: [(Product named: 'Test') isEmpty] 
		raise: Error!

testPresentValueForMarketFails

	self should: [(Product named: 'Test') presentValueForMarket: Market market26] 
		raise: Exception! !


!Core.CashflowProductTest methodsFor: 'testing'!

testPresentValueMarket2DayLate
	"Basic PV Formula
	The standard formula for calculating present value is:
	PV= C/((1+i) raisedTo: n)
	C: Future cash flow amount
	i: Interest rate per period (expressed as a decimal)
	n: Number of compounding periods until the cash flow is received"
	
	| aCP |
	aCP := CashflowProduct example paymentDate: (Market market27 nameDate addDays: 1).
	self assert: (aCP presentValueForMarket: Market market27) > 1102!

testPresentValueMarket1
	"Basic PV Formula
	The standard formula for calculating present value is:
	PV= C/((1+i) raisedTo: n)
	C: Future cash flow amount
	i: Interest rate per period (expressed as a decimal)
	n: Number of compounding periods until the cash flow is received"

	self assert: (CashflowProduct example presentValueForMarket: Market market26) = 1063!

testPresentValueMarket2
	"Basic PV Formula
	The standard formula for calculating present value is:
	PV= C/((1+i) raisedTo: n)
	C: Future cash flow amount
	i: Interest rate per period (expressed as a decimal)
	n: Number of compounding periods until the cash flow is received"
	
	self assert: (CashflowProduct example presentValueForMarket: Market market27) > 1102! !


!Core.TradeTest methodsFor: 'testing'!

testEmpty

	self deny: Trade example isEmpty.
	self deny: Trade example products isEmpty.!

testPresentValueForMarket

	self assert: (Trade example presentValueForMarket: Market market26) = 1063! !


!Core.NamespaceTest methodsFor: 'testing'!

testNamespaceExample

	| aN aParty aBook aPortfolio |
	aN :=  Namespace example.
	self assert: aN notNil.
	self deny: aN isEmpty.
	self deny: aN allBooks isEmpty.
	self assert: (aN frameNamed: 'Test') isNil.
	self assert: ((aParty := aN frameNamed: 'The Bank') notNil and: [aParty isParty]).
	self assert: ((aBook := aN allBooks detect: [:e | e name = 'European Book'] ifNone:[]) notNil and: [(aPortfolio := aBook portfolio) name = 'European Portfolio' and: [(aPortfolio portfolios detect: [:e | e name = 'UK Portfolio'] ifNone:[]) notNil]]).! !


!Core.Namespace class methodsFor: 'instance creation'!

example
	"Arrange so that Party('The Bank') owns all these Books."
	
	| exampleNamespace aPortfolio aParty aParty2 aParty3 aMarket aMarket2 | 
	exampleNamespace := self new.
	
	aPortfolio := Portfolio named: 'European Portfolio'.
	aPortfolio addPortfolio: (Portfolio named: 'UK Portfolio').
	aPortfolio addPortfolio: (Portfolio named:'France Portfolio').
	aPortfolio addPortfolio: (Portfolio named:'Germany Portfolio').
	
	aParty := Party named: 'The Bank'.
	aParty books 
		add: (Book named: 'European Book' owner: aParty portfolio: aPortfolio);
		add: (Book named: 'Asian Book' owner: aParty portfolio: (Portfolio named: 'Asian Portfolio'));
		add: (Book named: 'American Book' owner: aParty portfolio: (Portfolio named: 'US Portfolio')).
	aParty2 := Party named: 'Government'.
	aParty3 := Party named: 'Tech firm'.
	
	aMarket := Market market26.
	aMarket2 := Market market27.
	
	exampleNamespace addAllFrames: (Array with: aParty with: aParty2 with: aParty3).
	exampleNamespace addAllFrames: (Array with: aMarket with: aMarket2).
	^exampleNamespace!

new
	"Answer a newly created and initialized instance."

	^super new initialize! !


!Core.Namespace methodsFor: 'accessing'!

allBooks

	^(self frames select: [:e | e isParty]) 
		inject: OrderedCollection new into: [:col :e | col addAll: e books. col]!

frames: aFrame

	frames := aFrame!

frameNamed: aString

	^self frames detect: [:e | e name = aString] ifNone: []!

frames

	^frames! !

!Core.Namespace methodsFor: 'testing'!

isEmpty

	^self frames isEmpty! !

!Core.Namespace methodsFor: 'frames'!

add: aFrame

	aFrame isAnonymous
		ifTrue: [^self error: 'Frame isAnonymous']
		ifFalse: [self frames add: aFrame]!

addAllFrames: aCollectionOfFrames

	aCollectionOfFrames do: [:e | self add: e]!

remove: aFrame

	(self frames includes: aFrame)
		ifTrue: [self frames remove: aFrame]! !

!Core.Namespace methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."
	
	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	frames := OrderedCollection new.
	^self! !


!Core.Book class methodsFor: 'instance creation'!

named: aString owner: aParty portfolio: aPortfolio

	| aBook |
	aBook := self named: aString.
	aBook owner: aParty; portfolio: aPortfolio.
	^aBook! !


!Core.Book methodsFor: 'accessing'!

portfolio

	^portfolio!

owner

	^owner!

owner: aParty

	owner := aParty!

portfolio: aPortfolio

	portfolio := aPortfolio! !

!Core.Book methodsFor: 'PV'!

presentValueForMarket: aMarket
	
	self portfolio: Portfolio example! !

!Core.Book methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."

	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	owner := nil.
	portfolio := nil.
	" *** And replace this comment with additional initialization code *** "
	^self! !


!Core.Portfolio class methodsFor: 'instance creation'!

example 
	"self example"
	
	| aP aP2 |
	aP := self named: 'Portfolio Parent'.
	aP2 := self named: 'Portfolio Child'.
	aP addPortfolio: aP2.
	aP addTrade: Trade example.
	^aP! !


!Core.Portfolio methodsFor: 'accessing'!

portfolios

	^portfolios!

portfolios: aCollectionOfPortfolios

	portfolios := aCollectionOfPortfolios!

trades

	^trades!

trades: aCollectionOfTrades

	trades := aCollectionOfTrades! !

!Core.Portfolio methodsFor: 'iterators'!

allPortfolios

	^self portfolios inject: OrderedCollection new into: [:col :e | 
		col add: e.
		e portfolios do: [:p | col add: p]. 
		col]!

allTradesDo: aBlock

	self trades do:[:e | aBlock value: e]!

allChildPortfolios
	"only consider the child portfolios if any"
	
	^self portfolios inject: OrderedCollection new into: [:sum :e | 
		sum addAll: e portfolios. 
		sum]!

allPortfoliosDo: aBlock

	self allPortfolios do:[:e | aBlock value: e]!

allChildPortfoliosDo: aBlock

	self allChildPortfolios do:[:e | aBlock value: e]! !

!Core.Portfolio methodsFor: 'testing'!

isEmpty

	^self trades isEmpty or: [self portfolios isEmpty]! !

!Core.Portfolio methodsFor: 'portfolios'!

removePortfolio: aPortfolio

	(self portfolios includes: aPortfolio)
		ifTrue: [self portfolios remove: aPortfolio]!

addPortfolio: aPortfolio

	(self portfolios includes: aPortfolio) not
		ifTrue: [self portfolios add: aPortfolio]! !

!Core.Portfolio methodsFor: 'PV'!

presentValueForMarket: aMarket

	^self trades
		inject: 0
		into:
			[:sum :e |
			sum + (e presentValueForMarket: aMarket)]! !

!Core.Portfolio methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."

	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	trades := OrderedCollection new.
	portfolios := OrderedCollection new.
	^self! !

!Core.Portfolio methodsFor: 'trades'!

addTrade: aTrade

	(self trades includes: aTrade) not
		ifTrue: [self trades add: aTrade]!

removeTrade: aTrade

	(self trades includes: aTrade)
		ifTrue: [self trades remove: aTrade]! !


!Core.Trade class methodsFor: 'instance creation'!

example 
	"self example"
	
	| aT |
	aT := self named: 'Trade Test'.
	aT products add: CashflowProduct example.
	^aT! !


!Core.Trade methodsFor: 'accessing'!

products

	^products!

products: aProduct

	products := aProduct! !

!Core.Trade methodsFor: 'testing'!

isEmpty

	^self products isEmpty! !

!Core.Trade methodsFor: 'PV'!

presentValueForMarket: aMarket
	
	self isEmpty 
		ifTrue: [^0].
	^self products
		inject: 0
		into:
			[:sum :e |
			sum + (e presentValueForMarket: aMarket)]! !

!Core.Trade methodsFor: 'initialize-release'!

initialize
	"Initialize a newly created instance. This method must answer the receiver."

	super initialize.
	" *** Edit the following to properly initialize instance variables ***"
	products := OrderedCollection new.
	^self! !

