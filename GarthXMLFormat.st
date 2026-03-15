<?xml version="1.0"?>

<st-source>
<time-stamp>From VisualWorks® Personal Use Edition, 8.3 of July 28, 2017 on March 14, 2026 at 8:54:46 PM</time-stamp>


<component-created>
<name>Garth</name> <type>package</type>
</component-created><!-- Package Garth* -->


<component-property>
<name>Garth</name> <type>package</type>
<property>comment</property> <value>'Smalltalk Technical Interview Exercises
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
Save your code as you go along, and export it when you are finished.'</value>
</component-property>

<class>
<name>CashflowProductTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.CashflowProductTest</class-id>
<body>CashflowProductTest is used by loaded Cincom SUnit package to test the Frame subclassUnobvious aspects of the implementation...none</body>
</comment>

<class>
<name>TradeTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.TradeTest</class-id>
<body>TradeTest is used by loaded Cincom SUnit package to test the Frame subclassUnobvious aspects of the implementation...none</body>
</comment>

<class>
<name>NamespaceTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<class>
<name>Frame</name>
<environment>Core</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>name </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Frame</class-id>
<body>Exercise 1: Class Layout1.1 Create 2 core classes first	Frame	NamespaceNamespaces contain Frames. The Namespace is the only class not related to Frame.1.2 Then create this class hierarchy below Frame	Party	Book	Portfolio	Trade	Market	Product		CashflowProductUnobvious aspects of the implementation...see 2.1 FrameFrames can have a name and are constructed with one if requiredA Frame without a name is anonymous, and can be useful for testingYou can ask Frames for their nameFrame itself is generally abstract but we don't care about this constraint. Sometimes it can be useful to create oneWe indicate later in this document, using in a non-Smalltalk syntax, making certain types of Frames with given names. You need to translate this to your specific implementation.Instance Variables:	name	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of name</body>
</comment>

<class>
<name>Namespace</name>
<environment>Core</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>frames </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Namespace</class-id>
<body>Exercise 1: Class Layout1.1 Create 2 core classes first	Frame	NamespaceNamespaces contain Frames. The Namespace is the only class not related to Frame.Unobvious aspects of the implementation are that Namespace is not a NameSpace instance.It could be changed to be one if required...see 2.2 NamespaceYou can add a Frame to a Namespace if it's not anonymous.You can ask a Namespace for a Frame, if you know its name.Have a way to create an example Namespace outside of any test classes. This namespace should be interestingly populated. Add to it example frames as you proceed through the exercises.A Namespace can be asked if it's empty.Instance Variables:	frames	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of frames</body>
</comment>

<class>
<name>FrameTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.FrameTest</class-id>
<body>FrameTest is used by loaded Cincom SUnit package to test the Abstract class FrameUnobvious aspects of the implementation...none</body>
</comment>

<class>
<name>Book</name>
<environment>Core</environment>
<super>Core.Frame</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>owner portfolio </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Book</class-id>
<body>2.3 BookAn example Book might be called 'European Book'A book contains one PortfolioA book has an owner which is a Party.Unobvious aspects of the implementation.Implement presentValueForMarket: aMarket, This is the present value of its PortfolioAdd an example Trade somewhere in the Book's portfolio structureInstance Variables:	owner	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of owner	portfolio	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of portfolio</body>
</comment>

<class>
<name>BookTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.BookTest</class-id>
<body>BookTest is used by loaded Cincom SUnit package to test the Frame subclassUnobvious aspects of the implementation...none</body>
</comment>

<class>
<name>Portfolio</name>
<environment>Core</environment>
<super>Core.Frame</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>trades portfolios </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Portfolio</class-id>
<body>2.7 PortfolioCan contain an ordered collection of TradesCan contain an ordered collection of PortfoliosCan be asked if it is emptyCan have a Trade addedCan have a Portfolio addedUpdate the example Namespace with a Portfolio structure (where indentation indicates child):Portfolio('European Portfolio')o	Portfolio('UK Portfolio')o	Portfolio('France Portfolio')o	Portfolio('Germany Portfolio')Update the example 'European Book' so that its Portfolio is 'European Portfolio' above2.8 Create these Portfolio iterators where each Portfolio in the iteration is passed to the block:	Portfolio&gt;&gt;allChildPortfoliosDo: aBlock	Portfolio&gt;&gt;allPortfoliosDo: aBlockThe first only considers the children, the second evaluates the receiver first then proceeds as beforeUsing these iterators, create convenient methods that return the result of the iteration in an OrderedCollection.	Portfolio&gt;&gt;allChildPortfolios	Portfolio&gt;&gt;allPortfolios3.5 PortfolioAdd this iterator allTradesDo: aBlock, that recursively iterates through all trades in the Portfolio's structure.Implement presentValueForMarket: aMarket. The present value of the Portfolio is the present value of all the recursively contained TradesAdd an example Trade to an example PortfolioUnobvious aspects of the implementation.Instance Variables:	portfolios	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of portfolios	trades	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of trades</body>
</comment>

<class>
<name>Trade</name>
<environment>Core</environment>
<super>Core.Frame</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>products </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Trade</class-id>
<body>3.4 TradeCan contain an ordered collection of ProductsKnow if they are emptyHave a present value which is the sum of the present value of ProductsHave 0 value if they are emptyConstruct a Trade with the example CashflowProduct aboveUnobvious aspects of the implementation.Instance Variables:	products	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of products</body>
</comment>

<class>
<name>MarketTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.MarketTest</class-id>
<body>MarketTest is used by loaded Cincom SUnit package to test the Frame subclassUnobvious aspects of the implementation...none</body>
</comment>

<class>
<name>PartyTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.PartyTest</class-id>
<body>PartyTest is used by loaded Cincom SUnit package to test the Frame subclassUnobvious aspects of the implementation...none</body>
</comment>

<class>
<name>Market</name>
<environment>Core</environment>
<super>Core.Frame</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>date discountRate </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Market</class-id>
<body>Exercise 3: Financial modelling3.1 MarketContains a DateContains a discount rate, default to 3.71% as a floating point numberCreate 2 Markets in the example Namespace with the same default rate but these dateso	2026-01-01o	2027-01-01Name them where the date is encoded in the name in some simple mannerUnobvious aspects of the implementation.Instance Variables:	date	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of date	discountRate	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of discountRate</body>
</comment>

<class>
<name>PortfolioTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.PortfolioTest</class-id>
<body>PortfolioTest is used by loaded Cincom SUnit package to test the Frame subclassUnobvious aspects of the implementation...none</body>
</comment>

<class>
<name>Product</name>
<environment>Core</environment>
<super>Core.Frame</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Product</class-id>
<body>3.2 ProductIs abstract, but we don't care about this constraintImplement an empty or abstract method presentValueForMarket: aMarketSubclasses will implement this generating their present value (PV) at the date of the given Market, using a standard discounting calculation3.3 CashflowProduct A concrete ProductHas a payment DateHas an amount, an IntegerAfter the payment Date, the present value of the product is 0, because the payment is assumed already madeOn the payment Date, the present value is just the amountBefore the payment Date, the present value is discounted to the date of the given Market using its discount rate Get a standard PV formula onlineHave a test that checks a CashflowProduct for present value for these propertieso	amount=1063o	payment date is the date of the second Market aboveAnd these conditionso	the first marketo	the second marketo	the day after the second marketUnobvious aspects of the implementation...has a name</body>
</comment>

<class>
<name>CashflowProduct</name>
<environment>Core</environment>
<super>Core.Product</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>paymentDate amount </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.CashflowProduct</class-id>
<body>3.3 CashflowProduct A concrete ProductHas a payment DateHas an amount, an IntegerAfter the payment Date, the present value of the product is 0, because the payment is assumed already madeOn the payment Date, the present value is just the amountBefore the payment Date, the present value is discounted to the date of the given Market using its discount rate Get a standard PV formula online...Basic PV Formula	The standard formula for calculating present value is:	PV= C/((1+i) raisedTo: n)	C: Future cash flow amount	i: Interest rate per period (expressed as a decimal)	n: Number of compounding periods until the cash flow is receivedHave a test that checks a CashflowProduct for present value for these propertieso	amount=1063o	payment date is the date of the second Market aboveAnd these conditionso	the first marketo	the second marketo	the day after the second marketUnobvious aspects of the implementation...has a nameInstance Variables:	amount	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of amount	paymentDate	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of paymentDate</body>
</comment>

<class>
<name>Party</name>
<environment>Core</environment>
<super>Core.Frame</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>books </inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.Party</class-id>
<body>2.4 PartyParty is just a subclass of Frame and reuses the superclass structure and implementation.Parties are interesting in the real world, because they represent the ownership structure of the financial products. Unobvious aspects of the implementation...We don't need any more code at this stage.Instance Variables:	books	&lt;MessageForwarder | Object | ProtoObject | ProtoObject&gt;	description of books</body>
</comment>

<class>
<name>ProductTest</name>
<environment>Core</environment>
<super>SUnit.TestCase</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category></category>
<attributes>
<package>Garth</package>
</attributes>
</class>

<comment>
<class-id>Core.ProductTest</class-id>
<body>ProductTest is used by loaded Cincom SUnit package to test the Frame subclassUnobvious aspects of the implementation...none</body>
</comment>

<methods>
<class-id>Core.Frame class</class-id> <category>instance creation</category>

<body package="Garth" selector="named:">named: aString	"Answer a newly created and initialized instance named aString."	^self new name: aString</body>

<body package="Garth" selector="new">new	"Answer a newly created and initialized instance."	^super new initialize</body>
</methods>


<methods>
<class-id>Core.Frame</class-id> <category>accessing</category>

<body package="Garth" selector="name">name	^name</body>

<body package="Garth" selector="name:">name: anObject	name := anObject</body>
</methods>

<methods>
<class-id>Core.Frame</class-id> <category>testing</category>

<body package="Garth" selector="isAnonymous">isAnonymous	^self name isNil</body>

<body package="Garth" selector="isParty">isParty	^false</body>
</methods>

<methods>
<class-id>Core.Frame</class-id> <category>printing</category>

<body package="Garth" selector="printOn:">printOn: aStream	self name isNil		ifTrue: [super printOn: aStream]		ifFalse: [aStream nextPutAll: self name].</body>
</methods>

<methods>
<class-id>Core.Frame</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."	super initialize.	" *** Edit the following to properly initialize instance variables ***"	name := nil.	" *** And replace this comment with additional initialization code *** "	^self</body>
</methods>


<methods>
<class-id>Core.Market class</class-id> <category>instance creation</category>

<body package="Garth" selector="market26">market26	"self market26"		^self named: 'Market:', ((Date newDay: 1 year: 2026) printFormat: #(1 2 3 $- 2 2)).</body>

<body package="Garth" selector="market27">market27	"self market27"		^self named: 'Market:', ((Date newDay: 1 year: 2027) printFormat: #(1 2 3 $- 2 2)).</body>
</methods>


<methods>
<class-id>Core.Market</class-id> <category>derived</category>

<body package="Garth" selector="nameDate">nameDate	^Date readFrom: (self name copyFrom: 8 to: self name size) readStream</body>
</methods>

<methods>
<class-id>Core.Market</class-id> <category>accessing</category>

<body package="Garth" selector="discountRate:">discountRate: aFloat	discountRate := aFloat</body>

<body package="Garth" selector="discountRate">discountRate	"multiply by 100 for percentage ie. 0.0371 is 3.71%"		^discountRate</body>

<body package="Garth" selector="date">date	^date</body>

<body package="Garth" selector="date:">date: aDate	date := aDate</body>
</methods>

<methods>
<class-id>Core.Market</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."	super initialize.	" *** Edit the following to properly initialize instance variables ***"	date := Date today.	discountRate := 0.0371.	^self</body>
</methods>


<methods>
<class-id>Core.Product</class-id> <category>PV</category>

<body package="Garth" selector="presentValueForMarket:">presentValueForMarket: aMarket	"Basic PV Formula	The standard formula for calculating present value is:	PV= C/((1+i) raisedTo: n)	C: Future cash flow amount	i: Interest rate per period (expressed as a decimal)	n: Number of compounding periods until the cash flow is received"		self subclassResponsibility</body>
</methods>


<methods>
<class-id>Core.CashflowProduct class</class-id> <category>instance creation</category>

<body package="Garth" selector="example">example 	"self example"		| aCP |	aCP := self named: 'Cashflow PV Test'.	aCP amount: 1063.	aCP paymentDate: (Date newDay: 1 year: 2027).	^aCP</body>
</methods>


<methods>
<class-id>Core.CashflowProduct</class-id> <category>accessing</category>

<body package="Garth" selector="amount">amount	^amount</body>

<body package="Garth" selector="paymentDate:">paymentDate: aDate	paymentDate := aDate</body>

<body package="Garth" selector="amount:">amount: anInteger	amount := anInteger</body>

<body package="Garth" selector="paymentDate">paymentDate	^paymentDate</body>
</methods>

<methods>
<class-id>Core.CashflowProduct</class-id> <category>PVAnnuities</category>

<body package="Garth" selector="presentValueForAnnuity">presentValueForAnnuity	"Present Value of AnnuitiesFor a series of equal payments (an annuity), the present value can be calculated using the formula:PV=C[ 1-(1+i) raisedTo: -n / i]C: Payment amount per periodi: Interest rate per periodn: Total number of payments"</body>
</methods>

<methods>
<class-id>Core.CashflowProduct</class-id> <category>PV</category>

<body package="Garth" selector="presentValueForMarket:">presentValueForMarket: aMarket	"Basic PV Formula	The standard formula for calculating present value is:	PV= C/((1+i) raisedTo: n)	C: Future cash flow amount	i: Interest rate per period (expressed as a decimal)	n: Number of compounding periods (assume yearly) until the cash flow is received"		| n |	aMarket date &gt; self paymentDate ifTrue: [^0].	aMarket date = self paymentDate ifTrue: [^self amount].	n := (Date today subtractDate: aMarket nameDate) // 365.	^self amount / ((1 + aMarket discountRate) raisedTo: n)</body>
</methods>

<methods>
<class-id>Core.CashflowProduct</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."	super initialize.	" *** Edit the following to properly initialize instance variables ***"	paymentDate := nil.	amount := nil.	" *** And replace this comment with additional initialization code *** "	^self</body>
</methods>


<methods>
<class-id>Core.Party</class-id> <category>accessing</category>

<body package="Garth" selector="books">books	"owns books"	^books</body>

<body package="Garth" selector="books:">books: aCollection	books := aCollection</body>
</methods>

<methods>
<class-id>Core.Party</class-id> <category>testing</category>

<body package="Garth" selector="isParty">isParty	^true</body>
</methods>

<methods>
<class-id>Core.Party</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."	super initialize.	" *** Edit the following to properly initialize instance variables ***"	books := OrderedCollection new.	^self</body>
</methods>


<methods>
<class-id>Core.FrameTest</class-id> <category>testing</category>

<body package="Garth" selector="testParty">testParty	self deny: Frame new isParty</body>

<body package="Garth" selector="testAnonymous">testAnonymous	self assert: Frame new isAnonymous</body>
</methods>


<methods>
<class-id>Core.BookTest</class-id> <category>testing</category>

<body package="Garth" selector="testPresentValueForMarket2">testPresentValueForMarket2	| aMarket aBook aPV |	aMarket:= Market market27.	aBook := (Book named: 'Test') presentValueForMarket: aMarket.	aPV := aBook portfolio presentValueForMarket: aMarket.	self assert: aPV &gt; 1102</body>

<body package="Garth" selector="testPresentValueForMarket1">testPresentValueForMarket1	| aMarket aBook aPV |	aMarket:= Market market26.	aBook := (Book named: 'Test') presentValueForMarket: aMarket.	aPV := aBook portfolio presentValueForMarket: aMarket.	self assert: aPV = 1063</body>
</methods>


<methods>
<class-id>Core.MarketTest</class-id> <category>testing</category>

<body package="Garth" selector="testNameDate">testNameDate	self assert: Market market26 nameDate year = 2026</body>

<body package="Garth" selector="testDiscountRate">testDiscountRate	self assert: Market market26 discountRate = 0.0371</body>

<body package="Garth" selector="testNameDate2">testNameDate2	self assert: Market market27 nameDate year = 2027</body>
</methods>


<methods>
<class-id>Core.PartyTest</class-id> <category>testing</category>

<body package="Garth" selector="testParty">testParty	self assert: Party new isParty</body>
</methods>


<methods>
<class-id>Core.PortfolioTest</class-id> <category>testing</category>

<body package="Garth" selector="testPortfolioChildisEmpty">testPortfolioChildisEmpty	| aP2 |	aP2 := Portfolio example portfolios detect: [:e | e  name = 'Portfolio Child'] ifNone: [].	self assert: aP2 isEmpty.</body>

<body package="Garth" selector="testBlocks">testBlocks	Portfolio example allChildPortfoliosDo: 		[:p | self deny: p isEmpty].		Portfolio example allPortfoliosDo: 		[:p | self assert: p isEmpty].	Portfolio example allTradesDo: 		[:e | self deny: e isEmpty].</body>

<body package="Garth" selector="testPresentValueForMarket">testPresentValueForMarket	self assert: (Portfolio example presentValueForMarket: Market market26) = 1063</body>

<body package="Garth" selector="testEmpty">testEmpty	self deny: Portfolio example isEmpty</body>
</methods>


<methods>
<class-id>Core.ProductTest</class-id> <category>testing</category>

<body package="Garth" selector="testEmptyFails">testEmptyFails	self should: [(Product named: 'Test') isEmpty] 		raise: Error</body>

<body package="Garth" selector="testPresentValueForMarketFails">testPresentValueForMarketFails	self should: [(Product named: 'Test') presentValueForMarket: Market market26] 		raise: Exception</body>
</methods>


<methods>
<class-id>Core.CashflowProductTest</class-id> <category>testing</category>

<body package="Garth" selector="testPresentValueMarket2DayLate">testPresentValueMarket2DayLate	"Basic PV Formula	The standard formula for calculating present value is:	PV= C/((1+i) raisedTo: n)	C: Future cash flow amount	i: Interest rate per period (expressed as a decimal)	n: Number of compounding periods until the cash flow is received"		| aCP |	aCP := CashflowProduct example paymentDate: (Market market27 nameDate addDays: 1).	self assert: (aCP presentValueForMarket: Market market27) &gt; 1102</body>

<body package="Garth" selector="testPresentValueMarket1">testPresentValueMarket1	"Basic PV Formula	The standard formula for calculating present value is:	PV= C/((1+i) raisedTo: n)	C: Future cash flow amount	i: Interest rate per period (expressed as a decimal)	n: Number of compounding periods until the cash flow is received"	self assert: (CashflowProduct example presentValueForMarket: Market market26) = 1063</body>

<body package="Garth" selector="testPresentValueMarket2">testPresentValueMarket2	"Basic PV Formula	The standard formula for calculating present value is:	PV= C/((1+i) raisedTo: n)	C: Future cash flow amount	i: Interest rate per period (expressed as a decimal)	n: Number of compounding periods until the cash flow is received"		self assert: (CashflowProduct example presentValueForMarket: Market market27) &gt; 1102</body>
</methods>


<methods>
<class-id>Core.TradeTest</class-id> <category>testing</category>

<body package="Garth" selector="testEmpty">testEmpty	self deny: Trade example isEmpty.	self deny: Trade example products isEmpty.</body>

<body package="Garth" selector="testPresentValueForMarket">testPresentValueForMarket	self assert: (Trade example presentValueForMarket: Market market26) = 1063</body>
</methods>


<methods>
<class-id>Core.NamespaceTest</class-id> <category>testing</category>

<body package="Garth" selector="testNamespaceExample">testNamespaceExample	| aN aParty aBook aPortfolio |	aN :=  Namespace example.	self assert: aN notNil.	self deny: aN isEmpty.	self deny: aN allBooks isEmpty.	self assert: (aN frameNamed: 'Test') isNil.	self assert: ((aParty := aN frameNamed: 'The Bank') notNil and: [aParty isParty]).	self assert: ((aBook := aN allBooks detect: [:e | e name = 'European Book'] ifNone:[]) notNil and: [(aPortfolio := aBook portfolio) name = 'European Portfolio' and: [(aPortfolio portfolios detect: [:e | e name = 'UK Portfolio'] ifNone:[]) notNil]]).</body>
</methods>


<methods>
<class-id>Core.Namespace class</class-id> <category>instance creation</category>

<body package="Garth" selector="example">example	"Arrange so that Party('The Bank') owns all these Books."		| exampleNamespace aPortfolio aParty aParty2 aParty3 aMarket aMarket2 | 	exampleNamespace := self new.		aPortfolio := Portfolio named: 'European Portfolio'.	aPortfolio addPortfolio: (Portfolio named: 'UK Portfolio').	aPortfolio addPortfolio: (Portfolio named:'France Portfolio').	aPortfolio addPortfolio: (Portfolio named:'Germany Portfolio').		aParty := Party named: 'The Bank'.	aParty books 		add: (Book named: 'European Book' owner: aParty portfolio: aPortfolio);		add: (Book named: 'Asian Book' owner: aParty portfolio: (Portfolio named: 'Asian Portfolio'));		add: (Book named: 'American Book' owner: aParty portfolio: (Portfolio named: 'US Portfolio')).	aParty2 := Party named: 'Government'.	aParty3 := Party named: 'Tech firm'.		aMarket := Market market26.	aMarket2 := Market market27.		exampleNamespace addAllFrames: (Array with: aParty with: aParty2 with: aParty3).	exampleNamespace addAllFrames: (Array with: aMarket with: aMarket2).	^exampleNamespace</body>

<body package="Garth" selector="new">new	"Answer a newly created and initialized instance."	^super new initialize</body>
</methods>


<methods>
<class-id>Core.Namespace</class-id> <category>accessing</category>

<body package="Garth" selector="allBooks">allBooks	^(self frames select: [:e | e isParty]) 		inject: OrderedCollection new into: [:col :e | col addAll: e books. col]</body>

<body package="Garth" selector="frames:">frames: aFrame	frames := aFrame</body>

<body package="Garth" selector="frameNamed:">frameNamed: aString	^self frames detect: [:e | e name = aString] ifNone: []</body>

<body package="Garth" selector="frames">frames	^frames</body>
</methods>

<methods>
<class-id>Core.Namespace</class-id> <category>testing</category>

<body package="Garth" selector="isEmpty">isEmpty	^self frames isEmpty</body>
</methods>

<methods>
<class-id>Core.Namespace</class-id> <category>frames</category>

<body package="Garth" selector="add:">add: aFrame	aFrame isAnonymous		ifTrue: [^self error: 'Frame isAnonymous']		ifFalse: [self frames add: aFrame]</body>

<body package="Garth" selector="addAllFrames:">addAllFrames: aCollectionOfFrames	aCollectionOfFrames do: [:e | self add: e]</body>

<body package="Garth" selector="remove:">remove: aFrame	(self frames includes: aFrame)		ifTrue: [self frames remove: aFrame]</body>
</methods>

<methods>
<class-id>Core.Namespace</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."		super initialize.	" *** Edit the following to properly initialize instance variables ***"	frames := OrderedCollection new.	^self</body>
</methods>


<methods>
<class-id>Core.Book class</class-id> <category>instance creation</category>

<body package="Garth" selector="named:owner:portfolio:">named: aString owner: aParty portfolio: aPortfolio	| aBook |	aBook := self named: aString.	aBook owner: aParty; portfolio: aPortfolio.	^aBook</body>
</methods>


<methods>
<class-id>Core.Book</class-id> <category>accessing</category>

<body package="Garth" selector="portfolio">portfolio	^portfolio</body>

<body package="Garth" selector="owner">owner	^owner</body>

<body package="Garth" selector="owner:">owner: aParty	owner := aParty</body>

<body package="Garth" selector="portfolio:">portfolio: aPortfolio	portfolio := aPortfolio</body>
</methods>

<methods>
<class-id>Core.Book</class-id> <category>PV</category>

<body package="Garth" selector="presentValueForMarket:">presentValueForMarket: aMarket		self portfolio: Portfolio example</body>
</methods>

<methods>
<class-id>Core.Book</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."	super initialize.	" *** Edit the following to properly initialize instance variables ***"	owner := nil.	portfolio := nil.	" *** And replace this comment with additional initialization code *** "	^self</body>
</methods>


<methods>
<class-id>Core.Portfolio class</class-id> <category>instance creation</category>

<body package="Garth" selector="example">example 	"self example"		| aP aP2 |	aP := self named: 'Portfolio Parent'.	aP2 := self named: 'Portfolio Child'.	aP addPortfolio: aP2.	aP addTrade: Trade example.	^aP</body>
</methods>


<methods>
<class-id>Core.Portfolio</class-id> <category>accessing</category>

<body package="Garth" selector="portfolios">portfolios	^portfolios</body>

<body package="Garth" selector="portfolios:">portfolios: aCollectionOfPortfolios	portfolios := aCollectionOfPortfolios</body>

<body package="Garth" selector="trades">trades	^trades</body>

<body package="Garth" selector="trades:">trades: aCollectionOfTrades	trades := aCollectionOfTrades</body>
</methods>

<methods>
<class-id>Core.Portfolio</class-id> <category>iterators</category>

<body package="Garth" selector="allPortfolios">allPortfolios	^self portfolios inject: OrderedCollection new into: [:col :e | 		col add: e.		e portfolios do: [:p | col add: p]. 		col]</body>

<body package="Garth" selector="allTradesDo:">allTradesDo: aBlock	self trades do:[:e | aBlock value: e]</body>

<body package="Garth" selector="allChildPortfolios">allChildPortfolios	"only consider the child portfolios if any"		^self portfolios inject: OrderedCollection new into: [:sum :e | 		sum addAll: e portfolios. 		sum]</body>

<body package="Garth" selector="allPortfoliosDo:">allPortfoliosDo: aBlock	self allPortfolios do:[:e | aBlock value: e]</body>

<body package="Garth" selector="allChildPortfoliosDo:">allChildPortfoliosDo: aBlock	self allChildPortfolios do:[:e | aBlock value: e]</body>
</methods>

<methods>
<class-id>Core.Portfolio</class-id> <category>testing</category>

<body package="Garth" selector="isEmpty">isEmpty	^self trades isEmpty or: [self portfolios isEmpty]</body>
</methods>

<methods>
<class-id>Core.Portfolio</class-id> <category>portfolios</category>

<body package="Garth" selector="removePortfolio:">removePortfolio: aPortfolio	(self portfolios includes: aPortfolio)		ifTrue: [self portfolios remove: aPortfolio]</body>

<body package="Garth" selector="addPortfolio:">addPortfolio: aPortfolio	(self portfolios includes: aPortfolio) not		ifTrue: [self portfolios add: aPortfolio]</body>
</methods>

<methods>
<class-id>Core.Portfolio</class-id> <category>PV</category>

<body package="Garth" selector="presentValueForMarket:">presentValueForMarket: aMarket		^self trades inject: 0 into: [:sum :e | sum + (e presentValueForMarket: aMarket)]</body>
</methods>

<methods>
<class-id>Core.Portfolio</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."	super initialize.	" *** Edit the following to properly initialize instance variables ***"	trades := OrderedCollection new.	portfolios := OrderedCollection new.	^self</body>
</methods>

<methods>
<class-id>Core.Portfolio</class-id> <category>trades</category>

<body package="Garth" selector="addTrade:">addTrade: aTrade	(self trades includes: aTrade) not		ifTrue: [self trades add: aTrade]</body>

<body package="Garth" selector="removeTrade:">removeTrade: aTrade	(self trades includes: aTrade)		ifTrue: [self trades remove: aTrade]</body>
</methods>


<methods>
<class-id>Core.Trade class</class-id> <category>instance creation</category>

<body package="Garth" selector="example">example 	"self example"		| aT |	aT := self named: 'Trade Test'.	aT products add: CashflowProduct example.	^aT</body>
</methods>


<methods>
<class-id>Core.Trade</class-id> <category>accessing</category>

<body package="Garth" selector="products">products	^products</body>

<body package="Garth" selector="products:">products: aProduct	products := aProduct</body>
</methods>

<methods>
<class-id>Core.Trade</class-id> <category>testing</category>

<body package="Garth" selector="isEmpty">isEmpty	^self products isEmpty</body>
</methods>

<methods>
<class-id>Core.Trade</class-id> <category>PV</category>

<body package="Garth" selector="presentValueForMarket:">presentValueForMarket: aMarket		self isEmpty ifTrue: [^0].	^self products inject: 0 into: [:sum :e | sum + (e presentValueForMarket: aMarket)]</body>
</methods>

<methods>
<class-id>Core.Trade</class-id> <category>initialize-release</category>

<body package="Garth" selector="initialize">initialize	"Initialize a newly created instance. This method must answer the receiver."	super initialize.	" *** Edit the following to properly initialize instance variables ***"	products := OrderedCollection new.	^self</body>
</methods>



</st-source>
