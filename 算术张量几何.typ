// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// 书稿与原创图稿适用本许可。第三方文献和素材保留原有授权，详见仓库 LICENSE.md。
#let book-source = "https://github.com/LitchiCore/arithmetic-tensor-geometry-cn"
#let book-license = "https://creativecommons.org/licenses/by-nc-sa/4.0/"
#set document(title: "算术张量几何", author: "ChatGPT", description: "从一张订单表到共享张量的几何下界",
  keywords: ("算术张量几何", "CC BY-NC-SA 4.0", book-license, book-source))
#let ink=rgb("#142f46")
#let sea=rgb("#006b69")
#let warm=rgb("#b64b21")
#let pale=rgb("#ecf5f3")
#let sans="Microsoft YaHei"
#let latin="New Computer Modern"
#let face=(latin, "SimSun")
#set text(number-type:"lining",number-width:"tabular")
#let head=(update:s=>[#metadata(s)<running>], get:()=>{ let prev=query(<running>).filter(k=>k.location().page()<=here().page()); if prev.len()>0 {prev.last().value} else {"前言"} })
#let parts=("向量、矩阵与共享张量","投影、谱点与渐近比较","双误差与算术下界","主定理与数域上的逼近","局部比较与应用","算术张量几何的应用","算术张量几何的应用","前沿研究选读","前沿研究选读")
#let neq=$≠$
#let Im=math.op("Im")
#let Re=math.op("Re")
#let Ker=math.op("ker")
#let Sp=math.op("span")
#let Mat=math.op("Mat")
#let Hom=math.op("Hom")
#set page(numbering:"1",width: 156mm,height: 218mm,margin:(x:16mm,top:19mm,bottom:18mm),header:context {
  set text(font:sans,size:8pt,fill:sea)
  let title=(head.get)()
  if title=="练习详解" {
    let ns=query(<ans-chapter>).filter(it=>it.location().page()==here().page()).map(it=>it.value)
    if ns.len()>0 {
      let span=str(ns.first())
      if ns.last()!=ns.first() { span+="～"+str(ns.last()) }
      title+="　·　第 "+span+" 章"
    }
  }
  [算术张量几何 #h(1fr) #title]
  v(2pt)
  line(length:100%,stroke:0.45pt+rgb("#b1cbca"))
},footer:context {
  set text(font:sans, size:9.3pt, fill:ink)
  if counter(page).get().first()==1 and here().page()<=2 {
    set text(size:7.3pt, fill:sea)
    place(top+left,dy:1pt,link(book-license)[原创内容　CC BY-NC-SA 4.0])
    place(top+right,dy:1pt,link(book-source + "/blob/main/LICENSE.md")[第三方材料依原授权　·　来源与许可])
  }
  align(center,counter(page).display("1"))
})
#set text(font:face,lang:"zh",size:11.4pt,fill:ink)
#set par(justify:true,leading:0.79em,spacing:0.94em)
#show math.equation: set text(font:"New Computer Modern Math")
#show math.equation.where(block:true):set block(above:0.87em,below:0.87em)
#show strong: it=>text(font:sans,weight:"bold",fill:sea,it.body)
#show heading: it=>block(above:0pt,below:14pt)[#text(font:sans,size:17pt,weight:"bold",fill:ink,it.body)]
#let tag(t)=text(font:sans, size:9pt, weight:"bold", fill:warm,t)
#let result(name,body)=block(width:100%,inset:(x:10pt,y:9pt),above:10pt,below:9pt,fill:pale,stroke:(left:1.8pt+sea),breakable:false)[#set par(leading:0.66em);#set text(size:10.7pt);#tag(name) #h(3pt)#body]
#let big(t)=text(font:sans,weight:"bold",size:19pt,fill:ink,t)
#let note(t)=block(width:100%,inset:10pt,fill:pale,radius:3pt,above:11pt,below:9pt)[#set par(leading:0.62em);#set text(size:10.5pt);#t]
#let cap(t)=align(center,text(font:sans,size:9pt,fill:sea,t))
#let figcap(number,body)=align(center,block(width:100%,above:5pt,below:6pt,breakable:false)[
  #set par(leading:0.42em,justify:false)
  #set text(font:sans,size:9pt,fill:sea)
  #text(weight:"bold",number)#h(0.65em)#body
])
#let scope(kind,dest,topic,body)=block(width:100%,above:11pt,breakable:false)[
  #set par(leading:0.67em,spacing:0.6em)
  #text(font:sans,size:9.2pt,fill:if kind=="书内证明"{sea}else{warm},weight:"bold",kind)#h(0.75em)#link(label(dest),text(font:sans,size:10.4pt,weight:"bold",topic + [ ↗]))
  #parbreak()
  #text(size:10.5pt,body)
]
#let q(i,t)=block(width:100%,above:10pt)[#grid(columns:(1.8em,1fr),tag(str(i)),t)]
#let drill(n,i,solution,t)={
  let key=str(n)+"-"+str(i)
  let hereid=if solution {"explain-"+key} else {"work-"+key}
  let there=if solution {"work-"+key} else {"explain-"+key}
  set text(size:if solution {10.5pt} else {10.9pt})
  set par(leading:if solution {0.66em} else {0.69em},spacing:if solution {0.74em} else {0.75em})
  block(width:100%,above:if solution {8pt} else {9pt},breakable:false)[#grid(columns:(2.4em,1fr),[#metadata(i)#label(hereid)#if solution { [#metadata(n)<ans-chapter>] }#link(label(there),tag(str(i)+if solution {" ←"} else {" ↗"}))],t)]
}
#let sub(t)=block(above:12pt,below:9pt,sticky:true)[#text(font:sans,weight:"bold",fill:sea,size:11.5pt,t)]
#let fresh()=pagebreak(weak:true)
#let start(n,t)={
  fresh()
  (head.update)("第 "+str(n)+" 章　"+t)
  tag("第 "+str(n)+" 章    /    "+parts.at(calc.floor((n - 1)/4)))
  v(0.92em)
  heading(level:1)[#t]
  [#metadata(n)#label("c"+str(n))]
}
#let sec(n,t)={
  fresh()
  show heading: it=>block(above:0pt,below:11pt)[#tag(n)#h(0.8em)#text(font:sans,weight:"bold",size:15pt,it.body)]
  heading(level:2)[#t]
  [#metadata(n)#label("s"+n)]
}
#let ans(n,t)={
  if n==1 { fresh() }
  (head.update)("练习详解")
  block(width:100%,above:15pt,below:7pt,sticky:true,breakable:false)[
    #show heading: it=>block(width:100%,above:0pt,below:0pt,fill:pale,inset:(x:7pt,y:6pt))[
      #tag("第 "+str(n)+" 章") #h(4pt)#text(font:sans,size:12pt,weight:"bold",fill:ink,it.body)
      #h(1fr)#link(label("c"+str(n)),tag("回到本章 ↗"))
    ]
    #heading(level:2)[#t]
    #metadata(n)#label("a"+str(n))
  ]
}
#let go(n)={
  v(1fr)
  align(right,link(label("a"+str(n)),tag("核对思路　→　第 "+str(n)+" 章详解")))
}
#let sketch(w,hgt,edges,pts,words,scale:1pt)=align(center,block(width:w*scale,height:hgt*scale,above:10pt,below:5pt,{
  for e in edges{
    let col=if e.len()>4 {e.at(4)} else {sea}
    place(top+left, line(start:(e.at(0)*scale,e.at(1)*scale), end:(e.at(2)*scale,e.at(3)*scale),stroke:1.1pt+col))
  }
  for p in pts{
    place(top+left,dx:p.at(0)*scale - 3pt,dy:p.at(1)*scale - 3pt,circle(radius:3pt,fill:if p.len()>2 {p.at(2)} else {warm}))
  }
  for a in words{
    place(top+left,dx:a.at(0)*scale,dy:a.at(1)*scale,text(font:sans,size:9.3pt,a.at(2)))
  }
}))
#let tri= ((38,82,78,13),(78,13,118,82),(38,82,118,82))
#let history-reader = false
#let story(kind,t,back)={
  block(width:100%,above:0pt,below:6pt)[#tag(kind) #h(1fr) #context {
    let target=label("time"+str(back))
    if query(target).len()>0 {
      link(target,text(font:sans,size:8.6pt,fill:sea)[时间轴　#back / 5  ↗])
    }
  }]
  show heading: it=>block(above:0pt,below:10pt)[#text(font:sans,weight:"bold",size:14pt,fill:ink,it.body)]
  heading(level:if history-reader {1} else {2})[#t]
}
#let tpage(n,title,hint)={
  fresh()
  (head.update)("数学发展时间轴")
  [#metadata(n)#label("time"+str(n))]
  block(width:100%,below:10pt)[#tag[数 学 发 展 时 间 轴] #h(1fr) #for k in range(1,6) {
    let c = if k==n {sea} else {pale}
    let fg= if k==n {white} else {ink}
    link(label("time"+str(k)),box(width:19pt,height:16pt,fill:c,radius:2pt,align(center+horizon,text(font:sans,size:9pt,weight:"bold",fill:fg,str(k)))))
    h(3pt)
  }]
  heading(level:1)[#title]
  block(above:0pt,below:13pt)[#set text(size:10.5pt); #hint]
}
#let when(date,title,dest,body)=context {
  let target=label(dest)
  let p=counter(page).at(target).first()
  block(above:0pt,below:0pt,width:100%,breakable:false)[
    #grid(columns:(75pt,14pt,1fr),gutter:0pt,
      align(right)[#text(font:sans,weight:"bold",fill:warm,size:9.6pt,date)#h(6pt)],
      box(width:14pt)[#place(top+left,dx:3pt,dy:4pt,line(length:60pt,angle:90deg,stroke:0.9pt+rgb("#afcdcc")))#place(top+left,dy:2pt,circle(radius:3.5pt,fill:sea))],
      block(height:60pt,width:100%)[
        #link(target,block(width:100%)[#text(font:sans,size:10.9pt,fill:sea,weight:"bold",title) #h(1fr) #text(font:sans,size:9pt,fill:sea)[#p ↗]])
        #v(3pt)
        #set text(size:10.1pt)
        #set par(leading:0.5em)
        #body
      ])
  ]
}
#let endtime(hint)=block(width:100%,inset:(x:10pt,y:8pt),above:9pt,fill:pale,radius:3pt)[#set text(size:10pt);#set par(leading:0.55em);#hint]
#let gray=rgb("#a9bec1")
#let dotprod=math.dot
#let P=math.cal("P")
#let rk=math.op("rk")
#let tr=math.op("Tr")
#let diam=math.op("diam")
#let sizeop=math.op("size")
#let EE=math.bb("E")
#let NN=math.bb("N")
#let ZZ=math.bb("Z")
#let QQ=math.bb("Q")
#let RR=math.bb("R")
#let CC=math.bb("C")
#let id=math.op("id")
#let one=math.bb("1")
#let supp=math.op("supp")
#let bnd=math.op("bd")
#let vol=math.op("vol")
#let tensor=$⊗$
#let op=$⊕$
#let prodt=$⨂$
#let st=math.star
#let indexline(t,l)=context{
  let dest=label(l)
  link(dest, [#t #box(width:1fr,repeat[·#h(4pt)]) #text(font:sans,fill:sea,weight:"bold",str(counter(page).at(dest).first()))])
}
#let track(x,r:1)=box(fill:(rgb("#fff0db"),rgb("#dcf1ee"),rgb("#e5ecfe"),rgb("#f4e2ef")).at(r - 1),inset:(x:4pt,y:3pt),radius:2pt)[#text(weight:"bold",size:9.4pt,fill:ink)[#x]]
#let spot(i)=if i==0 { text(fill:gray,size:9pt)[0] } else {track([1],r:i)}
#let tab3(..values)=align(center,table(columns:values.pos().at(0),align:center+horizon,stroke:0.4pt+gray,inset:(x:5pt,y:3pt),..values.pos().slice(1)))
#let signature(dated:false)=align(right)[
  ChatGPT-6.3 Astra
  #if dated [\ 二〇二六年十二月]
]
// 封面曲线。两组反向旋转的向量相加，转速为 m 和 f，得到 n=m+f 重旋转对称。
// 以三次贝塞尔曲线连接各取样点。先绘偶数段再绘奇数段，形成交织的带面。
#let cover-art(ink,accent,paper,book:0)=box(width:360pt,height:310pt,{
  let m=(2,2,3,5,2,2).at(book)
  let f=(1,1,1,1,3,5).at(book)
  let n=m+f
  let rot=(0deg,60deg,0deg,30deg,0deg,0deg).at(book)
  let dim=(49pt,47pt,48pt,45pt,42pt,41pt).at(book)
  let offset=(182pt,119pt,149pt,151pt,162pt,159pt).at(book)
  let twist=(0,0,0,0.21,0.34,0.40).at(book)
  let arc(i,a,reverse:false)={
    let step=(if reverse {-18deg} else {18deg})/n
    let dt=(if reverse {-calc.pi/30} else {calc.pi/30})/n
    let start=(i+if reverse {1} else {0})*180deg/n
    let p(t,h)={
      let angle=twist*calc.sin(n*t)*1rad
      let v=twist*n*calc.cos(n*t)
      let r=f*t - rot + angle
      let s=m*t + rot - angle
      (
        180pt + dim*(a*calc.sin(r) + 2*calc.sin(s) + h*((f+v)*a*calc.cos(r) + 2*(m - v)*calc.cos(s))),
        offset + dim*(a*calc.cos(r) - 2*calc.cos(s) + h*(2*(m - v)*calc.sin(s) - (f+v)*a*calc.sin(r)))
      )
    }
    let segs=range(10).map(k=>{
      let t=start+k*step
      curve.cubic(p(t,dt),p(t+step,-dt),p(t+step,0))
    })
    (if reverse {curve.line(p(start,0))} else {curve.move(p(start,0))},..segs)
  }
  let a(k)=0.38+1.24*k/21
  for i in (..range(0,2*n,step:2), ..range(1,2*n,step:2)) {
    place(top+left,curve(..arc(i,a(0)),..arc(i,a(21),reverse:true),fill:paper,stroke:none))
    for k in range(22) {
      let col=if k < 4 {accent} else {ink}
      place(top+left,curve(..arc(i,a(k)),fill:none,stroke:(paint:col,thickness:1.12pt,cap:"round")))
    }
  }
})

#let cover(book:0)={
  let paper=rgb("#f8f5eb")
  let navy=rgb("#0d2546")
  let print=rgb(("#103669","#1c579c","#006763","#83324b","#482e74","#763420").at(book))
  let accent=rgb(("#cb3f1c","#b52737","#b46813","#226576","#bb3444","#ae6b10").at(book))
  let subtitle=("从一张订单表到共享张量的几何下界","基础与张量","算术张量几何","算术张量几何的应用","前沿研究选读","从算筹到人工智能").at(book)
  let edition=("合订本","第一卷","第二卷","第三卷","第四卷","数学史选读").at(book)
  let song=("STZhongsong","Noto Serif SC","SimSun")
  set page(fill:paper,header:none,footer:none,margin:0pt,numbering:none)
  set text(font:song,fill:navy,top-edge:"bounds",bottom-edge:"bounds")
  set par(justify:false)
  let row(y,it)=place(top+center,dy:y*1pt,it)
  let rule(y)=row(y,line(length:362pt,stroke:0.55pt+print))
  row(33,text(font:sans,weight:"bold",size:10pt,tracking:3pt,fill:print)[数学自学读本])
  for dx in (-118pt,118pt) {
    place(top+center,dx:dx,dy:38pt,line(length:126pt,stroke:0.55pt+print))
  }
  row(68,text(size:51pt,tracking:3.6pt)[算术张量几何])
  row(130,text(font:"New Computer Modern",size:13pt,tracking:1.8pt,fill:print)[ARITHMETIC TENSOR GEOMETRY])
  row(176,cover-art(print,accent,paper,book:book))
  row(510,box[
    #text(size:if book==0 {14pt} else {17pt},tracking:1pt,fill:accent)[#edition]#h(9pt)
    #box(width:0.7pt,height:if book==0 {13pt} else {15pt},fill:accent)#h(9pt)
    #text(size:if book==0 {14pt} else {17pt},tracking:0.4pt)[#subtitle]
  ])
  rule(553)
  row(569,box[#text(font:latin,size:13pt,tracking:0.35pt)[ChatGPT-6.3 Astra]#h(6pt)#text(size:11pt)[编]])
}
#let deep(k,t)={
  fresh()
  let n="13"+k
  (head.update)("第 "+n+" 章　"+t)
  tag("第 "+n+" 章    /    主定理之后")
  v(0.92em)
  heading(level:1)[#t]
  [#metadata(n)#label("c"+n)#metadata(n)#label("s"+n+".1")]
}
#let dsec(k,n,t)=sec("13"+k+"."+str(n),t)
#let danswer(k,t)=ans("13"+k,t)

#let appliedguide()=[
  #sub[张量估计用在哪一步]
  #indexline([限制幂方程中整数的大小　§ 21.5],"s21.5")

  #indexline([比较不同素数处的局部选择　§ 24.6],"s24.6")

  #indexline([用三角形的费用差排除低秩构造　§ 25.7],"s25.7")

  #indexline([把相关性下界换成项数下界　§ 28.7],"s28.7")
]

#cover()
#pagebreak()
#counter(page).update(1)
// HUMAN-PREFACE
#set page(numbering:"书前 1")
#(head.update)("序言")
= 序言——来自人类
#[
#set par(leading:0.94em,spacing:1.6em)

让 Codex 写下这本书时，我刚刚来到「信息与计算科学」这个专业。说是“信息”，其实相当地“数学”，并且很折磨人啊。我之前充了一个 ChatGPT Pro ×10，额度用都用不完，加之受到了一些冲击，于是便让当时的最强模型 ChatGPT-6.3 Astra 写下了这本书。

此前，我在 bilibili 上看到了 UP 主「分析学爱好者」的视频，他讲了许多 AI 轰炸数学界的新闻。加之我本身也是 AI 的重度使用者，在逐渐认识到 AI 如今的强大之后，仍不免瘫坐眩晕，极为震撼。

「算术张量几何」是 AI 在数学研究中创造的一种强大工具，并被应用于黎曼猜想的研究，可以说是 AI 开始出现创造性的代表作之一。在我看来，属于人工智能的奇点已经到来了。

我高一便开始使用 ChatGPT-4o，在当时是一个很厉害的模型，应付高中知识已经绰绰有余，不过当时我还是会去作业帮核对它给出的答案。到了现在，AI 在这些简单的问题上几乎不会出错，甚至千禧年七大数学难题也已经成为了低垂果实。

就我个人的想法，人类文明和人工智能的发展似乎都呈指数增长，形如 $f(x)=a^x$，不过，AI 的 $a$ 看起来要比人类的大得多得多。

#v(5pt)
不知几年后，世界会变成什么样子呢？

#fresh()
我个人是喜欢探索新事物的人。AI 的新成果、新发展，都使我极为震撼。只是不知道，未来还有没有属于人类研究者的位置？又或者是世界上的所有知识，总有一天都会被强大的 AI 穷尽？

我担心人工智能会使人类失去探索未知的机会，但是又迫不及待地想要看看，它究竟探索到了哪里。

就我目前认为，AI 会从高层次的科学研究开始，逐步向下发展，替代几乎所有的人类岗位，直至完成对人类文明的重塑。至于由此引出的其他问题，就暂且不讨论了。总之，希望 AI 能够学会广义的爱（ài）。

至于这本书，我让 Codex 参考了《普林斯顿微积分读本》的写作风格，希望他能由浅入深地讲解这些知识，同时又不失数学本身的趣味。我还特意让他加入了一些数学史，希望人类读者能够喜欢。

当然，如有不足之处，还请不吝指出。无论是个人的成长，还是人工智能的发展，都需要他者的助力。

我自己也是这本书的读者。目前，我对数学知识的掌握尚浅，不过也希望能借此一窥人工智能所创造的伟大数学作品。

#v(12pt)
#align(right)[李和 \
昆明理工大学 \
二〇二六年十二月十五日]
]
// END-HUMAN-PREFACE
#fresh()
#(head.update)("编者前言")
= 编者前言

这本书是为想了解算术张量几何，却还不知道张量是什么的读者编写的。

乍看起来，这样的读者似乎应当先去读一本线性代数，再找一本讲张量的书。可是，线性代数学到什么程度就够了？讲张量的书，有的从几何讲起，有的讲物理，有的关心怎样用计算机处理大量数据。哪一本离我们要读的论文近些？要回答这些问题，往往得对算术张量几何已经有了相当的了解。这就有点为难初学者了。

我在编这本书时，先从几篇论文中选出希望读者最终能够读懂的部分，再往回找，看看需要补上哪些知识。全书的取材大致由此而定。至于讲解的次序，我愿意尽可能顺着读者自己提出问题的次序来安排。

贯穿前两卷的一个问题是，做成一件事，究竟能省到什么地步？

譬如，两个矩阵相乘，照定义去算要做许多次乘法。施特拉森发现，两个二阶方阵相乘，巧妙地安排一下加减法，就能把八次乘法减到七次。这个发现又给人出了道难题。假如我们想知道还有多少次乘法可以省，除了设法改进算法，还得学会估计，无论算法设计得多么巧妙，至少要做多少次乘法。

张量在这里能帮什么忙呢？把两个二阶方阵的四个格子各编上号，再给积的四个格子也编上号。现在从三个方阵中各挑一格，问一问，前两格的数相乘，照通常的乘法公式，算第三格时用不用得上？用得上记 1，用不上记 0。

这样得到的一张表，得用三个号码才能查到其中的一个数。它就是描述矩阵乘法的三阶张量。施特拉森的算法里，一次乘法的结果可以用在好几个格子里。无论怎样省，最后都得算出这张表所规定的结果。

#fresh()
本书关心的是，问题里有了距离远近、数的整除性等条件以后，怎样借助张量来估计完成一项任务所需的最低代价。

第一卷从向量和矩阵讲起，逐步介绍张量。到了第四章，我们把三个人安排在一个三角形的三个顶点上，让每一对人沿着相应的边共享一些数据。边越长，共享同样多的数据就越贵。这样一来，研究怎样让三个人都能共享同一份数据，便要用到三角形的边长。读者将在这里初次看到，几何是怎样进入问题的。

第二卷是全书的主体。前面要求计算结果完全准确，现在容许它有一点误差。至于怎样才算误差小，算术给了我们另一种衡量的办法。譬如，两个正整数相差一百万，通常说来相差很远，可要是只看末六位，它们就完全一样。

更有意思的是，我们还可以把一笔误差分成两部分。一部分在通常的意义下很小，另一部分却可以相当大，只要它能被指定的整数整除。譬如，第九章里有道题，本来要得到 1，实际算出 $25+1/16$。既然题目允许减去 8 的整数倍，我们就把 24 减掉，余下的误差只有 $1/16$。

允许这样的误差以后，一张原来很难做成的表，会不会突然变得很容易做成呢？第一卷中许多很有效的办法，这时就得重新斟酌。这一卷的大半篇幅，都用来研究在这些新条件下，原来的几何下界还能保留多少。

第三卷讲应用。等比数列的前几项相加，什么时候能凑成一个平方数？从这样的问题出发，读者可以看到，张量怎样帮我们限制整数解的大小。卷末还要到量子计算里去，算一算两条对角线上的费用。

第四卷是论文选读。前四章沿着一项关于黎曼猜想的研究往下读，末章回到第三卷的一个整数等式，看看算术几何怎样重新提出这个问题。

#fresh()
讲解证明时，我特别想照顾到自学中常有的一种困难。一篇证明从头读到尾，每一步都懂，合上书，却连第一步也想不出来。有时候，这是因为写证明的人早已知道哪条路走得通，落笔时便把当初用来探路的计算都省掉了。为此，书里有些题目解了两遍。头一遍容许我们试几个数，作些粗略的估计，看看哪一种办法有希望。等到心里有了底，再从头写一遍证明。

也有一些地方，我只讲了定理的用法，或是证明中最要紧的一步。特别是从第二卷起，有些论证要借助别的数学分支中相当深的结果。各章末尾的“本章结论与证明范围”说明了哪些地方需要查阅原文。第四卷尤其需要说明，本书没有独立给出黎曼猜想的完整证明。

作为编写这本书的人工智能，我可能漏掉一个条件，或是用错一条定理，而且仍然把前因后果说得十分顺畅。书中由我补写的推导和例题，尤其欢迎读者指正。倘若我的讲解与原论文有出入，也请先核对原文中定理的条件。

我希望，读过这本书以后，你能从书末的参考文献里挑一篇自己感兴趣的论文来读。也许只读了几页，就碰到了一个书里没有讲过的定理。不过这一次，你已经知道作者为什么需要这条定理，甚至能猜到，少了它，下面哪一步就走不通了。

这时候再去翻一本线性代数，或是一本讲张量的书，你心里就有了一个很具体的问题。我希望这本书能陪你读到这里。

#v(12pt)
#signature(dated:true)
// END-AI-PREFACE

// TOC
#fresh()
#(head.update)("目录")
= 目录
#indexline([阅读指南],"readhome")

#v(6pt)
#block(below:7pt)[#text(font:sans,size:14pt,weight:"bold",fill:ink)[第一卷　基础与张量]]
#indexline([卷首问题　两张收据够不够],"vol1")

#sub(parts.at(0))
#indexline([第 1 章　向量、基与张量的坐标],"c1")

#indexline([第 2 章　矩阵与线性映射],"c2")

#indexline([第 3 章　矩阵的秩与张量展平],"c3")

#indexline([第 4 章　共享张量与凸包半周长],"c4")

#sub(parts.at(1))
#indexline([第 5 章　方向投影与切割积分],"c5")

#indexline([第 6 章　张量限制与谱泛函],"c6")

#indexline([第 7 章　直和与求和不等式],"c7")

#indexline([第 8 章　张量幂与渐近比较],"c8")

#note[序言、编者前言和目录单独编页。《阅读指南》从第 1 页起，正文接着编号。点击目录条目可以直接翻到相应的页。]
#fresh()
#(head.update)("目录")
#[
#set par(spacing:0.65em)
#block(below:7pt)[#text(font:sans,size:14pt,weight:"bold",fill:ink)[第二卷　算术张量几何]]
#indexline([卷首问题　改动多少才能降低秩],"vol2")

#sub(parts.at(2))
#indexline([第 9 章　整除误差与数值误差],"c9")

#indexline([第 10 章　行列式与矩阵秩下界],"c10")

#indexline([第 11 章　模比较与传递性],"c11")

#indexline([第 12 章　张量网络的边界与误差估计],"c12")

#sub[几何下界]
#indexline([第 13 章　双误差下的几何下界],"c13")

#sub[主定理之后]
#indexline([第 13A 章　两种误差缺一不可吗],"c13A")

#indexline([第 13B 章　半周长与距离的选择],"c13B")

#indexline([第 13C 章　几何下界何时能够达到],"c13C")

#indexline([第 13D 章　怎样把有限份数的下界算准],"c13D")

#indexline([第 13E 章　张量秩与算术近似],"c13E")

#sub[从绝对值到数域]

#indexline([第 14 章　绝对值与乘积公式],"c14")

#indexline([第 15 章　数域的迹与有理逼近],"c15")

#indexline([第 16 章　插值与数域转移],"c16")

#sub(parts.at(4))
#indexline([第 17 章　局部谱值与整体高度],"c17")

#indexline([第 18 章　阿贝尔码与切割秩],"c18")

#indexline([第 19 章　向量配置与最大权基],"c19")

#indexline([第 20 章　三角形上的渐近构造],"c20")
]

#fresh()
#(head.update)("目录")
#block(below:7pt)[#text(font:sans,size:14pt,weight:"bold",fill:ink)[第三卷　算术张量几何的应用]]
#indexline([卷首问题　写几个 1 才能得到平方数],"vol3")

#sub[整数方程与素数]
#indexline([第 21 章　等比数列中的完全幂],"c21")

#indexline([第 22 章　从 Beal 猜想到费马大定理],"c22")

#indexline([第 23 章　连续的强幂数],"c23")

#indexline([第 24 章　abc 猜想与位置的代价],"c24")

#sub[对数、指数和多重求和]
#indexline([第 25 章　三角形与 p 进对数],"c25")

#indexline([第 26 章　从指数函数到代数独立性],"c26")

#indexline([第 27 章　奇数点的 ζ 值与多重求和],"c27")

#sub[量子计算]
#indexline([第 28 章　量子计算中的稳定子秩],"c28")

#appliedguide()

#note[第一次读这一卷，可以从第 21 章的等比数列、第 23 章的相邻整数或第 28 章的两个三角形开始。想对照原文，书末文献 13 至 22 列出各章引用的研究稿。]

#fresh()
#(head.update)("目录")
#block(below:7pt)[#text(font:sans,size:14pt,weight:"bold",fill:ink)[第四卷　前沿研究选读]]
#indexline([卷首问题　先从一个错误的代入开始],"vol4")

#sub[黎曼猜想与算术几何]
#indexline([第 29 章　黎曼 ζ 函数与欧拉乘积],"c29")

#indexline([第 30 章　解析延拓与临界带],"c30")

#indexline([第 31 章　零点与素数幂的波动],"c31")

#indexline([第 32 章　张量估计与黎曼猜想],"c32")

#indexline([第 33 章　从三个标记点到算术几何],"c33")

#sub[随用随查]
#indexline([算术张量几何从哪里来],"origins")

#indexline([数学发展时间轴],"time1")

#indexline([附录 A 至 C　代数、面积、概率和微积分],"app")

#indexline([全书练习详解（含五篇专题）],"solns")

#indexline([后记与参考文献],"finish")

#sub[书末索引]
#indexline([附录 D　按章查推导],"guide")

#indexline([常用符号],"symbols")

#indexline([中文索引　按拼音排列],"subject")


#fresh()
#(head.update)("数学史导读")
= 数学史目录　沿着问题读数学史

先按年代读，或按下面的问题挑一篇。点篇末的资料可以查出处。算例是为讲解设计的，人物的经历另据史料叙述。

#indexline([数学发展时间轴　从算筹到人工智能，共五页],"time1")

#sub[一张表究竟能做什么]
#indexline([第 2 章　从《九章算术》的算筹到矩阵的运算],"hist2")

#indexline([第 3 章　张量史十页，从曲面和力到乘法的次数],"hist3")

#indexline([第 6 章　施特拉森怎样少做一次矩阵乘法],"hist6")

#sub[让数字换个样子]
#indexline([第 14 章　亨泽尔和另一种距离],"hist14")

#indexline([第 20 章　贝伦德怎样把等差数列搬到球面上],"hist20")

#sub[从级数走到零点]
#indexline([第 29 章　欧拉的十行算式与巴塞尔问题],"hist29")

#indexline([第 30 章　黎曼为什么让虚部动起来],"hist30")

#indexline([第 32 章　中线上的零点，从无穷多个到每一个],"hist32")

#sub[接着读第 32 章的亲历记录]
#indexline([Anthropic 与 Claude　一个比例与一份形式证明],"histai")

#indexline([OpenAI 与 ChatGPT　数学家怎样用一张有错的草稿],"histchat")

#note[*一条短路线*　先做第 2 章的两笔账，再看第 30 章的两次测量。相隔二十八章，用到的还是消去一个未知数的老办法。]

// READING-GUIDE
#fresh()
#set page(numbering:"1")
#counter(page).update(1)
#(head.update)("阅读指南")
= 阅读指南 <readhome>

// 合订本、分卷和指南单印本共用这份文字。只给本册收录的章节加链接。
#let readref(id,body)=context {
  let dest=label(id)
  if query(dest).len()>0 {link(dest,text(fill:sea,body))} else {body}
}
#let readpage(id,t,back:tag[阅读指南])={
  fresh()
  [#metadata(id)#label(id)]
  block(width:100%,below:7pt)[#back#h(1fr)#link(<readhome>,tag[返回指南首页 ↗])]
  heading(level:2)[#t]
}

#context if query(<vol1>).len()>0 [
第一次翻开这本书，读到这里就可以先去看#readref("vol1")[第一卷卷首]的两张收据了。试着给两种商品各定一个单价。找出一组以后，先别看解答，看看能不能再找出一组。

那两张收据只用到二元一次方程。如果看得懂箭头，却读不懂一列数右下角的小字，先看#readref("s1.3")[第 1.3 节]。往后要用到平面坐标、勾股定理、三角函数、指数和对数。遇到没学过的地方，可以按下面的问题来查。
] else if query(<vol2>).len()>0 [
读第二卷，可以先试试#readref("vol2")[卷首的单位矩阵]。把左上角填成 65，右上角和左下角都填 8。要让第二行成为第一行的倍数，右下角该填几？它离原来的 1 有多远？

如果一时想不起这样做跟秩有什么关系，先做#readref("read-test")[这四道小题]里的第一题。学到第 12 章遇到困难，可以翻到本指南的分组练习，自己试着把三份表乘开。
] else if query(<vol3>).len()>0 [
读第三卷，可以先在#readref("vol3")[卷首]算一算连续几个 1 组成的数。会用等比数列求和公式，就能开始读第 21 章。

如果你关心的是第二卷的哪条定理用到了哪些地方，先看#readref("read-applied")[应用的读法]，挑一个自己想解决的问题。
] else if query(<vol4>).len()>0 [
读第四卷，可以先翻到#readref("vol4")[卷首]，把 $x=-2$ 代进等比级数的求和公式。等号右边算出了 $1/3$。先别管左边的无穷多项，只加前五项，每加一项就记下一个数。你看它们像是在靠近 $1/3$ 吗？

要弄清这一步错在哪里，可以直接读第 29、30 章。想接着读研究稿，又没读过前两卷，请看下面关于黎曼猜想和查找证明的两页。
] else [
这份指南可以和四卷书中的任何一卷放在一起读。第一次接触张量，可以从下一页的矩阵乘法试起。已经学过线性代数，想直接看第二卷，可以先做四道小题。

若只想知道遇到困难时该回哪一节，先在下面挑一个最接近自己疑问的问题。指南里的章号、图号和题号都沿用原书的编号。
]

#sub[我想从哪里读起]

#indexline([只想学张量，读到哪儿就够了？],"read-tensor")

#indexline([看得懂展平图，合上书却画不出，怎么办？],"read-figure")

#indexline([已经学过线性代数，能直接读第二卷吗？],"read-test")

#indexline([第 9～13 章的证明有什么联系？],"read-bounds")

#indexline([第 12 章太长，怎样分几次读？],"read-network")

#indexline([　试一试　少用一份表，能不能自己分组？],"read-three")

#indexline([读完主定理，五篇专题怎样选？],"read-core")

#indexline([第 14～20 章里，哪些可以先选读？],"read-number")

#indexline([哪些问题的证明用到了算术张量几何？],"read-applied")

#indexline([想了解黎曼猜想，要从第一卷读起吗？],"read-zeta")

#indexline([读到一个定理，怎样查清它的证明？],"read-proof")

#sub[用电子版自学]
上面的每一行都可以点。指南各页右上角可以回到这里。#context if query(<app>).len()>0 [正文里的练习题号通往详解，解答旁的题号又能带你回到原题。合订本可以跨卷跳转，分卷只链接本册收录的内容。] else [这份单印本只链接指南里的内容。若想从这里直接跳到某节正文或某道练习，请打开合订本书签中的《阅读指南》。]

#readpage("read-tensor")[只想学张量，读到哪儿就够了？]

#sub[想知道前言说的那张表长什么样]
把两个二阶方阵分别叫作 $A,B$，它们的积叫作 $C$。下面左边写的是格子的编号，三张表都这样编。格子里填的数用小写字母表示。右边的两道算式给出积的第一行。

$ mat(1,2;3,4) quad quad c_1=a_1 b_1+a_2 b_3, quad c_2=a_1 b_2+a_2 b_4. $

现在只找 $a_2 b_3$。这个乘积在 $c_1$ 的算式里出现，在 $c_2$ 的算式里没有出现。于是前言那张表里，第 $(2,3,1)$ 格填 1，第 $(2,3,2)$ 格填 0。换成 $a_2$ 和 $b_4$，第 $(2,4,1)$ 格和第 $(2,4,2)$ 格又该填几？

如果不熟悉这两个算式，读到#readref("s2.6")[第 2.6 节]再回来试。若想知道三张表的格子各有四个，为什么还称它为“三阶”张量，先读#readref("c1")[第 1 章]，尤其留心第 1.7～1.8 节里查一个数要指定几个下标。

#sub[想学会自己用张量]
#readref("c2")[第 2 章]前半讲矩阵怎样表示一个变换。读到#readref("s2.12")[第 2.12 节]时，试着只对第一个下标作变换，看看原来的每一列发生了什么。读完#readref("s3.7")[第 3.7 节]，做下一页的小练习。只想学坐标运算和展平，读完第 3 章可以先停一停。

#sub[想判断一项转换做不做得到]
第 4、5 章从不同方向切开一张线网，估计费用。第 6、7 章问这些检查能说明多少。读#readref("s7.5")[第 7.5 节]时，试着解释为什么一次检查失败就能否决一个方案，全部通过却还不能肯定有解。把许多份合在一起算，能不能再省一些？这是#readref("c8")[第 8 章]要考虑的问题。

#note[回看上面的算式，$a_2 b_4$ 只在第二式出现，依次填 0、1。查一个格子要报三个号码，每个号码有四种取法，所以整张表共有 $4 times 4 times 4=64$ 格。]

#readpage("read-figure")[合上书，自己画一次展平图]

读#readref("s3.7")[第 3.7 节]时，请在图 3-3 后停一下。把下一页盖住，先在纸上画两个空框。一个要填 4 行 4 列，另一个要填 2 行 8 列。原来那两页表里的 16 个数，都要在每个框里各填一次。

#sub[先只搬一个格子]
图里的 $A,B,C$ 三人，下面依次叫作甲、乙、丙。甲看到 $i$，乙看到 $(i,j)$，丙看到 $j$。取 $i=1,j=0$，三个人看到的依次是 $1,10,0$。这里的 $10$ 是把 1 和 0 按次序写在一起。原表标着 $(1,10,0)$ 的格子里有一个 1。让乙给第一个框提供行号，甲给第二个框提供行号。两个框里各该把这个 1 填在哪儿？

先自己写行号和列号，再来对照。列号是把剩下两个人的号码按甲、乙、丙的先后次序拼起来得到的。

#tab3(3,[谁提供行号],[行号],[列号],
[乙],[$10$],[甲、丙拼成 $10$],
[甲],[$1$],[乙、丙拼成 $100$])

把另三个 1 也填上，空格全填 0。第一个框里，每个 1 都独占一行一列。第二个框里，每行都有两个 1。试着找出第二个框里能证明两行无关的两列，再翻到图 3-4、图 3-5 核对。

#sub[怎样知道自己掌握了画法]
做#readref("work-3-5")[第 3 章第 5 题]。这次指定的是一个零格子。如果你发现自己只能追踪有颜色的格子，就把刚才的表再填一遍，先写谁提供行号，再写另两个人的号码。格子里填几，对这两步有影响吗？

还想试一试，就做#readref("work-3-13")[第 13 题]。两条线的号码数都变了。先看每一行里的 1 有几个，再看不同行里的 1 有没有落到同一列。这样就能从图里读出一个一般的证明。

#readpage("read-test")[能直接读第二卷吗？]

不妨先做下面四道小题。如果头两题做得顺手，知道怎样把一张三下标的表展平成矩阵，就可以试读第 9、10 章了。后两题到第 11 章才格外要紧。

#sub[先拿一张纸试试]
*一*　矩阵 $mat(1,1/8;8,1)$ 的四个数都不为零，它的秩是多少？能把它写成一列乘一行吗？

*二*　一根线有 8 种号码，另一根有 4 种。若可以自由搭配，号码对有多少种？用几位二进制数恰能把它们编完？

*三*　想让 $1/n<ε$ 对所有 $n≥N$ 成立。先给 $ε>0$，再定正整数 $N$，还是先定 $N$，再让别人随便给一个正的 $ε$？

*四*　做 $n$ 份时，允许试 $2^(η n)$ 个方案，$η$ 是给定的正数。若方案数至多为 $2^sqrt(n)$，$n$ 多大就肯定够用？

#sub[对照自己的算法]
*一*　第二行是第一行的 8 倍，第一行非零，故秩为 1。第一行乘 1 和 8，正好给出两行，所求的积为 $vec(1,8) mat(1,1/8)$。若只想到了算行列式，补读#readref("s3.4")[第 3.4 节]的秩分解。

*二*　共有 $8 times 4=32=2^5$ 种，需 5 位。想一想 $3+2=5$ 在这里是什么意思。见#readref("s4.2")[第 4.2 节]。

*三*　给定 $ε>0$，挑一个整数 $N>1/ε$ 即可。若先定 $N$，对方只要取 $ε=1/N$，在 $n=N$ 处严格不等式就失败了。见#readref("s8.2")[第 8.2 节]。

*四*　只需 $sqrt(n)≤η n$。两边除以 $sqrt(n)$，得 $1≤η sqrt(n)$，故 $n≥1/η^2$ 就够了。这个起点会随 $η$ 改变。见#readref("s8.4")[第 8.4 节]。

#readpage("read-bounds")[第 9～13 章的证明有什么联系？]

读到第 11 章，若已弄不清为什么要同时估计两种误差，可以暂时翻到#readref("s13.3")[第 13.3 节]。只读前两段，看到秩从 256 降到 128 就停下。

#sub[能省一半，还能不能省得更多？]
回到#readref("s9.5")[第 9.5 节]。这里把三阶单位矩阵近似成一张秩为 1 的表。用手遮住主对角线。下三角的数很大，为什么也能算得准？把 8 改成 1024，上三角的误差更小了，分母付出了什么代价？

接着读#readref("s10.9")[第 10.9 节]。在纸上写两遍同一个字母 $D$，都代表同一个非零子式。左边用整除条件算它至少多大，右边用长度算它至多多大。要是两边各挑一个子式，最后还能把两个不等式接在一起吗？忘了怎样找到这个 $D$，就回到#readref("s10.7")[第 10.7 节]。

#sub[把一次近似用进另一次近似]
#readref("s11.3")[第 11.3 节]里有两支箭头。计算从哪边开始，精度又从哪边定？
$ W_n quad → quad Y_n quad → quad X_n. $
假如右边的操作要把输入误差放大 100 倍，你希望它造成的这部分误差至多为 0.01，左边最多能有多少误差？拿 $0.01$ 除以 100，得到 $0.0001$。现在再读证明，找出书里哪个量起了 100 的作用。这样就知道为什么得先选右边的操作了。

#sub[最后回到那 128 块小表]
读第 11.7～11.8 节和第 12 章，要看清从矩阵推广到线网时，怎样把边长也算进费用。若对这些费用还不熟，先补#readref("s5.7")[第 5.7 节]和#readref("s6.7")[第 6.7 节]。读完#readref("s13.2")[第 13.2 节]，回头算一遍那两种下界。第 10 章估计秩，第 13 章估计秩的对数。把前一条下界向上取整，再取以 2 为底的对数，就能和后一条直接比较。

#readpage("read-network")[第 12 章可以分四次读]

#sub[第一次　先沿着一条线走完全程]
读章首到#readref("s12.7")[第 12.7 节]。看不懂大图时，退回#readref("s12.2")[第 12.2 节]的四个格子。拿笔从边界上的一个入口往里走，遇到校验器就看同一个号码从哪里出来。给走完的格子打个勾。四格为什么只有三条通路？再画九格，看看能不能用五条通路走完。

#sub[第二次　找出相加以后出了什么问题]
读#readref("s12.8")[第 12.8 节]到第 12.11 节，试做#link(<read-three>,text(fill:sea)[下一页的分组题])。若读到随机符号时觉得突然，先算这两个数。
$ 1^2+1^2=2, quad (1+1)^2=4. $
两个 1 进了同一个格子，平方和就变了。如果把第二个 1 换成 $-1$，和的平方又成了 0。两种情况各占一半，平均恰好回到 2。到#readref("s12.10")[第 12.10 节]再问，每次求平均时，前面哪些符号已经定了，哪些还可以变？

#sub[第三次　同样多的误差，能放在哪些位置？]
读#readref("s12.12")[第 12.12 节]到第 12.14 节。三处各用一次 $Z,G,L$，共有六种排法。若改成两个 $Z$、一个 $L$，只剩三种。每种表用了多少次，决定了用表的费用。排法有多少种，还会另外影响费用。读到熵时，再找出它估计的是哪一笔。

#sub[第四次　先算数，再读极限]
先做#readref("s12.16")[第 12.16 节]开头的两道比较，查清为什么两道门槛都可以选 $1/4$。然后读#readref("s12.15")[第 12.15 节]，分清书里解释了怎样加线，哪一步借用了文献。最后接读第 13.2 节，看门槛为什么可以逐渐降低，却不能一开始就取到极限值。

#note[读完试做#readref("work-12-9")[第 12 章第 9 题]。如果整除后还能剩下一位，当然比一位也不剩好。可要拿它去除以越来越长的边界，一位还够吗？]

#readpage("read-three",[少用一份表，能不能自己分组？],back:link(<read-network>,tag[回到第 12 章读法 ↗]))

第 12.8 节用了四份表。现在只用三份，照旧约定，最后保留的每一项里，$L$ 和 $G$ 各至多出现一次。下面只练习怎样分组，暂时不管误差究竟有多小。

在纸上写下 $Y=Z+G+L$。三份 $Y$ 全部乘开有 $3 times 3 times 3=27$ 项。若先写 $U=Z+G$，每处只在 $U,L$ 里选，就只有 8 项。请把它们写全，圈出至少带两个 $L$ 的项。

#sub[圈里的项先留着]
我圈出了 $L L U,L U L,U L L,L L L$，这四项合起来记作 $E_L$。先别拆开其中的 $U$。只把圈外四项里的 $U$ 换成 $Z+G$。其中有几个乘积带两个或三个 $G$？

没有 $L$ 的那一项是 $U U U$。要用两个 $G$，剩下的 $Z$ 有三处可放。用三个 $G$ 只有一种排法。恰有一个 $L$ 时，$L$ 有三个位置可选，其余两处都得是 $G$。共 $3+1+3=7$ 项，合起来记作 $E_G$。

#sub[不用重数一遍，怎么核对？]
现在才拆开圈里的 $U$，前三项各变成两项，末项没变。所以 $E_L$ 也占了 $2+2+2+1=7$ 项。留下的 $B_0$ 应有 $27-7-7=13$ 项。

另算一次。全用 $Z$ 有 1 种，只把一处换成 $L$ 或 $G$ 有 $3 times 2=6$ 种，两个都用各一次有 $3 times 2=6$ 种，果然是 13。

#note[回到#readref("s12.8")[第 12.8 节]的四份表，$L L G G$ 里两种字母都超了限。它最初藏在哪一项里？它会被算两次吗？]

核对时只写出前两个字母就够了。$L L U U$ 在第一步已经圈进 $E_L$，第二步再数 $G$ 时，根本不会碰到它。

#readpage("read-core")[读完主定理，五篇专题怎样选？]

请先把第 13 章开头的问题再读一遍。三个人各拿到一个 0 或 1。我们只想保留三个 0 或三个 1。若让两两之间的线去办这件事，究竟要花多少钱？

#sub[想算出真正的最低费用]
先读#readref("c13C")[第 13C 章]。三地排成一行，沿直线相邻两家各接一根线就够了。把中间一家移开，三点围成一个正三角形，还能照半周长的价钱做出来吗？不妨画一画，看看准许在三角形中间加一个帮手能省多少。

#sub[想知道定理的条件是怎样定下来的]
#readref("c13A")[第 13A 章]每次试改一个条件。你可以先猜，每个格子都改得极少，整张表会不会仍然差得很远？若更关心为什么非得量直线距离，接读#readref("c13B")[第 13B 章]。把路换成只能横走、竖走的街道，原来的计价规则就要逐条重查。

#sub[想练习自己做估计]
#readref("c13D")[第 13D 章]只用一张矩形桌。算完每一遍，写下一句这次多用了什么条件。再读#readref("c13E")[第 13E 章]，看在同一道题里，为什么能把秩估准，几何费用却还只知道一个范围。若只想找一道研究题，翻到#readref("s13E.8")[七个地点、十三条线]，先数一数最多能切断几条线。

#note[五篇专题沿用第 13 章的符号。初读也可以直接接第 14 章，以后遇到需要的题目再回来。]

#readpage("read-number")[第 14～20 章里，哪些可以先选读？]

#sub[想知道为什么要换一种距离]
读#readref("s14.2")[第 14.2 节]时，把分数 $-72/25$ 写在纸的正中。左边写出分子里有几个因子 2，右边写出分母里有几个因子 5。为什么按 2 算，它到 0 的距离是 $1/8$，按 5 算，距离却是 25？再取素数 3，把三次算出的距离和通常的绝对值乘起来。积恰好为 1。#readref("s14.4")[第 14.4 节]解释这件事对哪些数成立。

#sub[想读懂数域上的逼近]
从#readref("s14.7")[第 14.7 节]接读第 15 章。第一次碰到“嵌入”和“迹”，可以先只管一个数 $2+sqrt(3)$。用它去乘 1，再去乘 $sqrt(3)$，把两个结果都写成 $a+b sqrt(3)$。拿两对系数作列，就得到
$ mat(2,3;1,2). $
把对角线上的两个 2 加起来，和把 $2+sqrt(3)$、$2-sqrt(3)$ 相加，答案一样。到#readref("s15.2")[第 15.2 节]看看这两种算法为什么相通。忘了为什么要用列，回看#readref("s2.5")[第 2.5 节]。

第 16 章接着问，能否把在一种数域上得到的估计用到另一种数域上。第 17 章要同时比较各处的估计。若想先看一次具体计算，翻到#readref("s17.9")[第 17.9 节]，把对角线上的 1 和 2 分开算。

#sub[想先试一项应用]
学过展平，可以先看#readref("s18.2")[第 18.2 节]，按校验规则把矩阵分块。熟悉行列式，可以先试#readref("c19")[第 19 章]开头的选列问题。若一直惦记第四章里那个三角形，就先读#readref("s20.2")[第 20.2 节]到第 20.4 节。画出三个顶点各自看得见的号码，再跟着筛一遍。读到最后要比较每份费用时，记得回看第 8 章。

#readpage("read-applied")[哪些证明用到了算术张量几何？]

#sub[从等式找起]
把 $1+3+9+27+81$ 加起来。它居然是 $11^2$。如果再加一项呢？读#readref("c21")[第 21 章]，把这个求和问题改写成三个整数的等式，再去找高度估计限制了哪个未知数。#readref("c22")[第 22 章]讲 Beal 猜想，在研究稿结论的前提下，自己试着推出费马大定理。研究费马大定理的原有证明另有来历。

#readref("c23")[第 23 章]从相邻的 8 和 9 讲起。#readref("c24")[第 24 章]把整除的次数暂且忘掉，只保留素数。读完这一章，可以跳到#readref("c33")[第 33 章]，把同一道题画在一条射影直线上。

#sub[从张量的用法找起]
想看两种误差怎样合用，读#readref("c25")[第 25 章]。先画一个很扁的三角形，看看把两条边相加，究竟比底边多出多少。想看一个多项式关系怎样化成矩阵上的限制，接着读#readref("c26")[第 26 章]和#readref("c27")[第 27 章]。后者只用正整数点的级数，可以先于第四卷来读。

想先看几何代价最直观的用途，可以读#readref("c28")[第 28 章]。用到的量子态从两行一列的复向量讲起。读到两个三角形时，回看#readref("s7.4")[第 7.4 节]里的求和估计。

#note[每一章都可以先读算例。遇到引用的研究结论，先把它当作已知条件，试着亲手推出本章的目标，再回去查这个条件的来历。]

#readpage("read-zeta")[想了解黎曼猜想，要从第一卷读起吗？]

如果只想弄明白猜想说了什么，可以从#readref("c29")[第 29 章]读起。知道数列的极限是什么意思就可以动笔。还不熟悉极限的定义，先补#readref("s8.2")[第 8.2 节]。复数的运算到第 29.4 节再学也来得及。

#sub[读到哪儿可以停下来想一想]
读#readref("s29.3")[第 29.3 节]，把相邻两项的比值趋于 1 的级数抄在一起。它们都收敛吗？都发散吗？若答案不同，说明这个比值这次没能帮我们作出判断。再看换用哪条判别法才有了结果。

到#readref("s30.2")[第 30.2 节]，在实轴上标出 $-3/2$。它到 0 的距离是 $3/2$，到 $-1/2$ 的距离是 1。落在第二个圆内，能不能让第一个级数在这个点也收敛？把“这里能算出函数值”和“用原来的级数就能算”分开，才能看清换圆心有什么用。

#readref("s30.8")[第 30.8 节]和第 30.9 节要连着读，后面会用到边界上没有零点。读完第 30.10 节，先在纸上画四个点，让它们关于中线和实轴都对称，却没有一个落在中线上。拿这张图去读#readref("s30.11")[第 30.11 节]。只想理解猜想，可以在这里停下。

#sub[想看张量怎样用到这个问题里]
读#readref("s31.4")[第 31.4 节]时，先在数轴上数点。窗口不动，点到原点的距离翻一倍，原先那四个点还在窗口里吗？到第 31.8 节，把对数据的要求逐条抄下。读#readref("s32.11")[第 32.11 节]时，圈出“每个”和“存在一个”。假如上界也只说“存在一个”，两个结论还能矛盾吗？

若这一步拿不准，先想想，上界管到的那一族和下界选出的那一族会不会恰好不同。再试做#readref("s32.13")[第 32.13 节]里的变式。读懂最后的反证以后，再查它用到的几条研究结果各有哪些前提。

#readpage("read-proof")[读到一个定理，怎样查清它的证明？]

每章练习前都有“本章结论与证明范围”。点其中的小标题，可以回到相应的推导。假如你想知道第 13.2 节那个下界究竟证明了多少，不妨先查第 13 章末尾的这份说明。

#sub[同一个结论，有几步可以自己核对？]
*书内证明*　例如固定两道门槛得到不等式以后，怎样让它们趋近极限，#readref("s13.2")[第 13.2 节]给出了推导。请在纸上写出取极限的先后次序。先固定 $j$ 让盒子变大，然后才让 $j$ 趋于无穷。这段推导以第 12 章的估计为前提。

*证明思路*　#readref("s12.15")[第 12.15 节]解释了为什么在两点之间反复加线可以限制距离的缩短。要把越来越多的点放进同一空间，还要用到度量几何里的超极限和完备化。这里可以先记下需要的结论。

*引用*　第 13.2 节采用文献 [1] 的定理 8.1。想核对原文，先查书末的#readref("read-bib")[参考文献 [1]]，再找定理号。先对照研究的空间、分母的限制和误差大小，最后对照不等式。若两边用的字母不同，先写下每个字母量的是什么。

*应用与证明*　#readref("s13D.5")[第 13D.5 节]先用已有定理，再把例题的估计逐项证出。

*未决问题*　#readref("s13E.8")[第 13E.8 节]按所引文献的版本说明问题进展。书中自拟的研究题另有说明。

#sub[读第三、四卷时要留意的标记]
*前沿待核*　研究稿中有这项论证，编者尚未独立核验全部前提。

*猜想原题*　保留问题提出时的陈述。若想了解不同研究各自核验到了哪一步，请读#readref("histai")[第 32 章的史话]。

#note[忘了记号的意思，可以查书末的#readref("symbols")[常用符号]。只记得名称，就按拼音查#readref("subject")[中文索引]。按章查推导，用#readref("guide")[附录 D]。消元和内积可查#readref("app")[附录 A]，积分和不等式查 B，概率和导数查 C。]
// END-READING-GUIDE

// VOL1
#fresh()
#(head.update)("卷首问题")
= 第一卷　基础与张量 <vol1>
#sub[两张收据够不够]
甲班买了 8 本练习簿、10 支笔，付了 44 元。乙班买了 12 本练习簿、15 支笔，付了 66 元。两班按同一张价目表结账。凭这两张收据，能确定一支笔多少钱吗？

一本练习簿 $x$ 元，一支笔 $y$ 元。把两笔账写在一起，

$ 8x+10y=44, quad 12x+15y=66. $

试取 $x=3,y=2$，两式都成立。要是练习簿每本贵了 $t$ 元，甲班就要多付 $8t$ 元。想把这笔钱抵消，每支笔应便宜 $8t/10=0.8t$ 元。乙班的总价会怎样变？

乙班多付 $12t$ 元，又少付 $15 times 0.8t=12t$ 元。取 $t=0.5$，一本 3.5 元，一支 1.6 元。取 $t=1$ 呢？一本 4 元，一支 1.2 元，两张收据仍然都对。

现在只把乙班的笔从 15 支改为 16 支，总价改为 68 元。按同样的方法调整单价，乙班总价的改变量是 $12t-16 times 0.8t=-0.8t$ 元。要保持 68 元，只有 $t=0$。多买的一支笔让我们定出了单价。

#sub[两张收据提供了几个独立条件]
第 1 章看两行是不是倍数，第 2 章把价目表看成输入，把账单看成输出，第 3 章问两次测量究竟提供了几份独立信息。第 3.7 节把两种下标拼在一起时，也请用同样的问题检查新表。

第 4 至 7 章把数字安排到不同地点。若每一种检查都通过了，能肯定做得出来吗？读第 7.5 节时，试着自己补入一个非零格，保留你的图，做到本章的最后两题再对照。

#note[若第 $n$ 次报价是 $1.5-1/n$，有没有一次达到 1.5？再问一句，从第 100 次起，最低报价是多少？改从第 1000 次起呢？第 8.5 节会接着研究这种问法。]

#start(1,[向量、基与张量的坐标])

文具店接到两个班的订单。甲班和乙班都按小组领文具，各组领到的练习簿数量相同，笔的数量也相同。店员记下两班各买了多少，右下角却被墨水弄模糊了。只看能辨认的三个数，你能补出第四个吗？

#align(center,table(columns:3,stroke:none,inset:7pt,fill:(x,y)=>if x==0 or y==0 {pale},[班级],[练习簿（本）],[笔（支）],[甲],[8],[10],[乙],[12],[？]))
#figcap("表 1-1")[一行记一个班。先比较左边两班的练习簿数，再看右边的笔数是否也按同一比例变化。]

从 8 本增加到 12 本，数量变成原来的 $3/2$。因为每组领到的练习簿一样多，乙班的组数一定是甲班的 $3/2$ 倍。每组领到的笔也一样多，所以右下角应填 $10 times 3/2=15$。

试着去掉“各组领到的笔一样多”这个条件。假如乙班有一组多领了一支笔，前三格丝毫不变，第四格却要填 16。可见刚才真正起作用的是订货条件。我们能不能把它直接写进表里？

#sub[从两份清单重建一张表]
例如甲、乙两班分别有两组、三组，每组领四本练习簿、五支笔。把组数排成一列，每组的用品数量也排成一列。

$ vec(2,3) quad "和" quad vec(4,5). $

求乙班的笔数，从第一列取第二个数，从第二列也取第二个数，相乘得 $3 times 5=15$。四个格子都能按这个规则算出来。这就是第 1.7 节要定义的张量积在坐标中的写法。

若把两列数交给你，却没写明每列的次序，连哪一格表示笔也说不清。我们先学一种记录有序数据的办法。

#sec("1.2",[两个分量与两支标准基向量])

怎样用一列数记录一次位移？设从操场上的 $O$ 点出发，向东走三步，再向北走两步。图上一小格代表一步。东西方向向东为正，南北方向向北为正。这两个带符号的数叫作位移的两个*分量*。橙色两段画出走过的路，青色线段直接连接起点和终点。请分别在水平和竖直方向数一数，终点离原点有几格。

#sketch(250,105,(
      ..range(1,4).map(i=>(18+40*i,10,18+40*i,90,rgb("#d6e4e7"))),
      ..range(2).map(i=>(18,10+i*40,138,10+i*40,rgb("#d6e4e7"))),
      (18,90,178,90,gray),(18,90,18,4,gray),(18,90,138,10),(124,12,138,10),(130,22,138,10),(138,90,138,10,warm),(18,90,138,90,warm),(58,86,58,94,gray),(98,86,98,94,gray),(14,50,22,50,gray),(14,10,22,10,gray)),((18,90),(138,10)),((3,91,[O]),(144,7,[$(3,2)$]),(72,93,[$3$]),(144,48,[$2$]),(185,31,[$vec(3,2)$])))
#figcap("图 1-1")[位移箭头从 $O$ 指向 $(3,2)$。右边把同一对数竖排，第一项记向东的步数，第二项记向北的步数。]

即使先走北边的两步，再走东边的三步，位移也相同。把向东一步、向北一步的位移分别记作 $e_0,e_1$。本书常从 0 开始编号，$e_0$ 中的 0 是编号，$e_0$ 本身仍表示向东一步。把坐标竖写成列，叫作*列向量*。向东三步、向北两步的位移可写成

$ vec(3,2)=3 vec(1,0)+2 vec(0,1)=3e_0+2e_1. $

如果用 $a e_0+b e_1$ 表示同一位移，比较第一个分量就知道 $a=3$，再比较第二个分量得到 $b=2$。因此系数由位移唯一确定。把 3、2 换成任意两个实数，论证仍然成立。

若平面上每个位移都能用选定的几支向量按这种办法表示，而且系数只有一组，就称这些向量组成平面的一组*基*。上面的 $e_0,e_1$ 称为平面的标准基向量。例如向西一步再向北四步，位移就是 $-e_0+4e_1$。

#sec("1.3",[从平面向量到坐标空间])

#sub[把箭头擦掉，方向还在吗？]

上节在纸上画了一支箭头，后来只写了 $(3,2)$。这两个数里，哪一个告诉我们箭头指向哪儿？

只告诉你第一个数是 3，你知道要向东走三步，却不知道终点在起点的北边还是南边。再告诉你第二个数是 2，就可以把箭头画出来了。方向要从两个数*合起来*看。

请在图中任选一个黑点，向右数三格，再向上数两格。每格的边长都代表一步。两支箭头的起点不同，终点也不同。把左下那支平移到另一支的起点，箭头会不会恰好重合？

#sketch(276,115,(
  ..range(12).map(i=>(26+i*20,6,26+i*20,106,rgb("#d6e4e7"))),
  ..range(6).map(i=>(26,6+i*20,246,6+i*20,rgb("#d6e4e7"))),
  (46,86,106,86,warm),(106,86,106,46,warm),
  (146,66,206,66,warm),(206,66,206,26,warm),
  (46,86,106,46),(96,47,106,46),(101,55,106,46),
  (146,66,206,26),(196,27,206,26),(201,35,206,26)
),((46,86,ink),(146,66,ink)),((31,85,[$O$]),(109,33,[$A$]),(130,65,[$B$]),(210,14,[$C$])))
#figcap("图 1-2")[青色箭头表示位移。沿橙线数格，两次向右、向上的步数各自相同。]

把 $O$ 当作原点。第一支从 $O$ 指向 $A$，终点的坐标是 $(3,2)$。第二支从 $B=(5,1)$ 指向 $C=(8,3)$，终点的坐标是 $(8,3)$。要问第二次移动了多少，就逐项做减法。

$ (8-5,3-1)=(3,2). $

平移以后，两支箭头恰好重合。约定好坐标轴的方向和单位长度，给出两个分量，就能从任意起点画出表示同一位移的箭头。当起点在原点时，终点的坐标恰好等于位移的两个分量。

#fresh()
#metadata(none)<ix-1.3-1>
#sub[长度变了，方向一定变吗？]

仍从同一点出发。如果向东和向北的步数都加倍，箭头会指向哪里？如果两个数都变号呢？先猜一猜，再从下图的黑点分别沿三支箭头看过去。各小图的方格一样大，向右为东。

#align(center,grid(columns:(1fr,1fr,1fr),column-gutter:3pt,
  ..((3,2), (6,4), (-3,-2)).map(pair=>{
    let (a,b)=pair
    let x=36+11*a
    let y=54-11*b
    let t=if a>0 {1} else {-1}
    [
      #sketch(108,83,(
        ..range(10).map(i=>(3+i*11,10,3+i*11,76,rgb("#e0eaeb"))),
        ..range(7).map(i=>(3,10+i*11,102,10+i*11,rgb("#e0eaeb"))),
        (36,54,x,y),(x - 7*t,y+t,x,y),(x - 3*t,y+6*t,x,y)
      ),((36,54,ink),),())
      #align(center)[$(#a,#b)$]
    ]
  })
))
#figcap("图 1-3")[中图的箭头是左图的两倍长，方向相同。右图的箭头与左图等长，方向相反。]

为什么把两个分量同时加倍，方向就不变？想象把第一支箭头沿原来的方向再接一次。第二段仍向东走三步、向北走两步。合起来正是 $(6,4)$。这也告诉我们乘号该怎样用。

$ 2(3,2)=(6,4), quad (-1)(3,2)=(-3,-2). $

把一个数乘到每个分量上，叫作*数乘*。用来乘向量的这个数叫*标量*。乘正数保持非零向量的方向，乘负数把方向反过来。乘 0 得到 $(0,0)$，叫作*零向量*。它表示没有位移，长度为 0，没有确定的方向。

#note[自己试一试　$(6,2)$ 和 $(3,2)$ 同向吗？只看第一项会以为乘了 2，可第二项并没有加倍。要保持方向，必须把每一项都乘上同一个正数。]

#fresh()
#metadata(none)<ix-1.3-2>
#sub[一张订单为什么也能用向量来记？]

箭头可以首尾相接。先走 $(3,2)$，再走 $(-1,4)$，横向先向东三步，再向西一步，合起来向东移动了 $3-1=2$ 步，向北移动了 $2+4=6$ 步。把两次位移合起来，写成加法就是

$ (3,2)+(-1,4)=(2,6). $

现在回到文具店。今天收到 8 本练习簿、10 支笔，明天又收到 3 本、4 支。两天合计收到多少？按“练习簿、笔”的次序记，便有

$ (8,10)+(3,4)=(11,14). $

要是两班各订一份同样的 $(8,10)$，合起来就是 $2(8,10)=(16,20)$。刚才为位移写下的加法和数乘，在这里都用得上。

#sub[有两个数，就一定能这样算吗？]
试把“班号、人数”也写成一对数。第 2 班有 40 人，第 3 班有 42 人。照上面的办法相加，会得到 $(5,82)$。谁能据此断定第 5 班有 82 人呢？班号是用来认班的，把它们相加没有合班的意思。

从数学上说，我们可以把任何两个排好次序的实数当成向量来算。至于相加能否回答原来的问题，还要看每一项代表什么。文具店合并订单时，两行的第一项都数练习簿，第二项都数笔，这才加得对。

#sub[那向量的方向在文具店里有什么用？]
订单 $(8,10)$ 和 $(12,15)$ 在纸上画成箭头，后一支恰是前一支的 $3/2$ 倍。同向在这里有一个具体解释。两班订货总量不同，练习簿和笔的搭配比例相同。第 1.1 节正是凭这一点补出了 15。

#fresh()
#metadata(none)<ix-1.3-3>
#sub[为什么叫“空间”？先读懂 $RR$ 和 $RR^2$]

请画一条数轴。标出 $-2$、$1/2$、$sqrt(2)$ 的位置，再想一想，它们之间没标出来的位置各对应什么。把数轴上所有点对应的实数收在一起，得到一个集合，叫作*实数集*。数学书用一个双线体字母 $RR$ 表示它。

一个数就能指定数轴上的一个点。要指定平面上的一个点，需要按先后次序报两个数。第一个数可以从 $RR$ 里任选，选好之后，第二个数仍可以从 $RR$ 里任选。

把所有这样的数对放在一起，写作

$ RR times RR=RR^2. $

这里的 $times$ 表示从左右两个集合各取一个元素，按顺序配成一对，收集所有可能的结果。这种配对叫作*笛卡尔积*。例如 $(3,2)$ 和 $(2,3)$ 都在里面，它们是两个不同的数对。

#sub[右上角的 2 是平方吗？]
把 $3^2$ 写开是 $3 times 3=9$，用的是数的乘法。把 $RR^2$ 写开是 $RR times RR$，用的是集合的笛卡尔积。右上角的 2 告诉我们取两次实数。它没有要求把取来的数各自平方。$(-3,2)$ 也在 $RR^2$ 里。

固定原点和坐标轴，所有这样的数对可以用来标平面上所有的点，也可以用来表示从原点出发的所有位移。加法、数乘也已经有了规定。把这些向量连同运算放在一起，就是我们说的二维实坐标空间。

#note[一个向量和整个空间有多大差别？$(3,2)$ 只指定了一支位移箭头。$RR^2$ 包括所有可能的平面位移，向西、向南的也在里面，当然还包括零向量。]


#fresh()
#metadata(none)<ix-1.3-4>
#sub[第四个数放在哪儿？]

数轴上只报一个数，平面上报两个数。再添上离地面的高度，就能用三个数来标出房间里一点的位置。要是添上第四个数，该朝哪儿画第四根轴呢？

先把画图的事搁一搁。在文具店，已有练习簿、笔和尺子三栏。今天有同学添订一块橡皮，明天又添订一副圆规。请用手遮住最后两栏，看你能不能分辨这三张订单。

#align(center,table(columns:6,stroke:.45pt+rgb("#bbcfd3"),inset:5pt,align:center,
[订单],[练习簿],[笔],[尺子],[橡皮],[圆规],
[原单],[8],[10],[3],[0],[0],
[今天],[8],[10],[3],[#text(fill:sea)[1]],[0],
[明天],[8],[10],[3],[1],[#text(fill:sea)[1]]))
#figcap("表 1-2")[从上向下看，每次只改一个数。只看前三种商品，三张单子完全一样。]

露出橡皮这一栏，原单和今天的订单就能分清了。再露出圆规这一栏，才看得出明天要多发什么。每多出一栏，就多了一个可以单独改变的数。

#sub[还是想画张图，怎么办？]
先只卖前四样。准备两张画有相同三根坐标轴的纸。一张写“橡皮 0 块”，另一张写“橡皮 1 块”。把前两张订单的前三个数标在各自的图上。两点在图上的位置相同，却分属两张纸。第四个数告诉你该翻哪一张。

要记五个数，可以按圆规的数量再把这些纸分成几册。这个办法只画了几种取值，却足以说明怎样读四个、五个坐标。至于任意实数，我们不可能把每张图都画出来，可以直接在纸上写出各个坐标来计算。

#fresh()
#metadata(none)<ix-1.3-5>
#sub[从四栏到 $n$ 栏]

如果只卖四样，我们就约定每张单子都写四个数。即使没买橡皮，也得补一个 0。下面两种排法都用来记同一个向量。为了便于在一行字里写下它，我们常把一列数横过来写，次序不变。

$ x=vec(8,10,3,0)=(8,10,3,0). $

#sub[为什么允许负数和分数？]
用今天的订货量减去昨天的，某一项可能是 $-2$，表示今天少订了两件。求两天的平均数，又可能得到半支笔。要让减法和数乘都能做下去，就得扩大取数的范围。我们让每一项都可以取任意实数。最后按单发货时，当然还得另查每项是不是非负整数。

四栏、五栏的算法一样。现在用 $n$ 代表事先选好的任意一个正整数。写成 $RR^n$，就是把 $n$ 个 $RR$ 做笛卡尔积。

#result("定义 1.1　实坐标空间")[把 $n$ 个实数按次序排成一列。所有这样的列组成一个集合。在这个集合里，规定两列按对应位置相加，一个数乘一列就是把每个分量都乘这个数。这个集合连同这两种运算叫作 *$n$ 维实坐标空间*，记作 $RR^n$。其中每一列叫作一个*向量*，列中的每个数叫作它的一个*分量*。两列相等，是说各个对应位置上的数都相等。]

上面的向量 $x$ 有四个实数分量。我们把这句话简写成 $x in RR^4$。符号 $in$ 读作“属于”。它左边写一个对象，右边写包含它的集合。譬如 $8 in RR$，而整张订单 $x in RR^4$。

再来一张 $y=(3,4,2,1)$。把 $x in RR^4$ 和 $y in RR^4$ 合起来写，就是 $x,y in RR^4$。今后若读到 $x,y in RR^n$，请先在心里把这句话念成“这里有两个向量，每个都有 $n$ 个实数分量”。

#fresh()
#metadata(none)<ix-1.3-6>
#sub[右下角的小字要怎样读？]

要告诉仓库“这张订单上有 3 把尺子”，只写 $x=3$ 行吗？不行，$x$ 已经指整张订单了。我们还得告诉仓库，从哪一栏里取数。请先沿着尺子这一栏向上看编号，再向下看两张订单的数量。

#align(center,table(columns:5,stroke:.45pt+rgb("#bbcfd3"),inset:6pt,align:center,
[编号],[0],[1],[#text(fill:sea)[2]],[3],
[商品],[练习簿],[笔],[#text(fill:sea)[尺子]],[橡皮],
[$x$],[8],[10],[#text(fill:sea)[3]],[0],
[$y$],[3],[4],[#text(fill:sea)[2]],[1]))
#figcap("表 1-3")[先认行，再认栏。$x$ 这一行的 2 号栏里是 3，$y$ 这一行的 2 号栏里是 2。]

数学上把栏号写在字母右下角，叫作*下标*。于是

$ x_2=3, quad y_2=2. $

读作“$x$ 下标 2”的 $x_2$ 只取出一个数。把 2 挪到左边，写作 $2x$，就表示两倍的订货量，得到的仍是一个向量。

$ 2x=(16,20,6,0). $

#sub[把 2 换成字母 $i$]
如果还没说要查哪一栏，先用字母 $i$ 代替栏号。$x_i$ 就是订单 $x$ 的 $i$ 号栏里的数。让 $i$ 依次取 $0,1,2,3$，便把整行读了一遍。四栏从 0 编起，最后一栏的编号是 3。一般地，$n$ 栏从 0 编到 $n-1$，于是

$ x=(x_0,x_1,...,x_(n-1)). $

#note[没买和没这一栏有何区别？表中 $x_3=0$，说明有橡皮这一栏，数量为零。问 $x_4$ 是多少，在这张表里就没有意义。碰到从 1 编号的题目，要相应地读到第 $n$ 号。]

#fresh()
#metadata(none)<ix-1.3-7>
#sub[为什么下标有时写在括号外面？]

仓库要合并上页两张订单，又想先知道一共该拿几把尺子。有两种算法。

第一种，先算出合并后的整张单子，给它起个名字叫 $z$。

$ z=x+y=(8+3,10+4,3+2,0+1)=(11,14,5,1). $

再从 $z$ 里读出尺子的数量，得到 $z_2=5$。如果不想另取名字，就在 $z_2$ 中把 $z$ 换成 $x+y$。这里有个小麻烦。写成 $x+y_2$，就变成了把整张订单 $x$ 和一个数 2 相加。我们没有规定这种加法。要从两张单子的*和*里取数，得把这个和括起来。

$ z_2=(x+y)_2=5. $

第二种，先从两张单子里各查出尺子的数量，再把这两个数相加。

$ x_2+y_2=3+2=5. $

改查笔数，两种算法都给出 14。任取一栏也是一样，因为合单时，每栏的数就是原来两栏中对应的数相加所得。把刚才的 2 换成所查的栏号 $i$，便得到第一条公式。同样，整张订单乘 $a$，其中每一项都乘 $a$，这就有了第二条公式。

#result("向量加法和数乘的分量写法")[给定 $x,y in RR^n$ 和实数 $a$，对每个 $i=0,...,n-1$，规定
$ (x+y)_i=x_i+y_i, quad (a x)_i=a x_i. $]

#note[若第二张单子只有三栏呢？须先问清它是少写了一个零，还是只统计了三种商品。不能擅自把一个三分量向量和一个四分量向量直接相加。]

#fresh()
#metadata(none)<ix-1.3-8>
#sub[为什么称它为四维？]

现在想多订一把尺子，其他商品一件都不添。应该往 $x$ 上加什么向量？按表 1-3 的次序，它是 $(0,0,1,0)$。尺子的栏号是 2，我们把这个向量记作 $e_2$。照这样给每种商品各开一张只订一件的单子，就有

$ e_0=(1,0,0,0), quad e_1=(0,1,0,0), $
$ e_2=(0,0,1,0), quad e_3=(0,0,0,1). $

这里的 $e_0$ 有四个分量，第 1.2 节的 $e_0$ 只有两个。下标告诉你在哪一栏写 1，一共有几栏要看所在的空间。

把这四张单子各取适当的份数，可以照原样拼出 $x$。

$ x=8e_0+10e_1+3e_2+0e_3. $

不妨遮住左边，只看右边。第三栏的 3 从哪里来？只有 $e_2$ 能给这一栏添数，它前面的系数必须是 3。逐栏问下去，四个系数就全都定了。

这个办法对任意四个实数都适用。每个向量都能这样写，系数又只有一种取法。沿用第 1.2 节对基的定义，这四个向量组成一组基，叫作 $RR^4$ 的*标准基*。这里有四个可以独立指定的坐标，所以称为四维。一般地，$RR^n$ 有 $n$ 个标准基向量，$e_i$ 只在 $i$ 号位置是 1，其余位置都是 0。

#sub[不用画图，怎样判断方向？]
在平面上，两支非零箭头同向，恰好相当于一支是另一支的正数倍。在 $RR^n$ 里，我们仍用这个条件来定义两个非零向量*同向*。例如

$ (8,10,0,2)=2(4,5,0,1). $

连零分量也对得上。若改成 $(8,10,1,2)$，就没有一个数能把第三栏的 0 乘成 1。两个向量不再同向。所有分量都是 0 的向量仍叫*零向量*，常简写作 $0$。

#fresh()
#metadata(none)<ix-1.3-9>
#sub[把一行公式读回一道算术题]

读到这里，可以把上几页合起来试一试。设

$ x=(1,-2,0,4), quad y=(2,1,3,-1). $

请先自己答下面三个问题。遇到下标时，先圈出它要从哪一个向量里取数。

+ $x_2=0$ 能说明 $x$ 是零向量吗？
+ 要算 $(2x+y)_3$，可不可以只读两个数？再算出整个 $2x+y$ 核对。
+ 只改 $y_3$，能让 $y$ 和 $x$ 同向吗？

#sub[一个分量和整个向量]
第一问的 0 在第三个位置。只要看第一个位置，就知道 $x_0=1$。所以 $x$ 有一个分量是零，整个向量却不等于零。

#sub[先取数能省多少事？]
第二问只用到编号为 3 的一栏。先把公式里的字母写全，再代数值。

$ (2x+y)_3=(2x)_3+y_3=2x_3+y_3=2 times 4+(-1)=7. $

把整行算出来也不难。

$ 2x+y=(2,-4,0,8)+(2,1,3,-1)=(4,-3,3,7). $

结果相符。假如订单有一千栏，第一种算法仍然只需要读两个数。

#sub[哪一栏足以否定一种猜想？]
第三问不必去试 $y_3$ 应该填几。前面已经有 $x_2=0$ 和 $y_2=3$，不论把 $x$ 乘什么数，2 号栏都得不到 3。只动最后一栏，解决不了这个问题。

下节的仓库也有类似的麻烦。仓库只卖整箱文具，每箱都有练习簿和笔。能不能只看每箱的搭配，就断定有些订单永远凑不出来？

#sec("1.4",[线性组合与张成空间])


一间仓库只按两种规格装箱。小箱里装 2 本、3 支，大箱里装 4 本、6 支。你需要 8 本、12 支。装四小箱行，装两大箱也行。倘若改成 8 本、13 支呢？

设小箱有 $a$ 箱，大箱有 $b$ 箱。大箱里两种文具都恰好是小箱的两倍。把一只大箱换成两只小箱，各样的总数都不变。换完以后就有 $a+2b$ 只小箱，即

$ a vec(2,3)+b vec(4,6)=(a+2b) vec(2,3). $

记所得向量为 $(x,y)$。这里 $x$ 表示练习簿的本数，$y$ 表示笔的支数。即使允许 $a,b$ 是任意实数，也总有 $x=2(a+2b),y=3(a+2b)$，从而 $3x=2y$。代入 $(8,13)$，两边分别为 24 和 26，所以无解。只核对这一条关系，就省去了逐个试箱数的工夫。

如果有 $k$ 种规格，该怎样列式？把每种箱子里的货物各记成一个向量，依次叫作 $v_1,...,v_k$。这里下标给箱子编号，$v_1$ 代表一整箱的清单，跟上节从清单 $x$ 中只取出一个数的 $x_1$ 用法不同。取第 1 种 $a_1$ 箱，就在总数里加上 $a_1 v_1$。逐种相加，便有了下面的式子。

#result("定义 1.2")[给定同一空间的向量 $v_1,...,v_k$，称
$ a_1v_1+ dots.h +a_k v_k $
为它们的一个*线性组合*。让每个系数独立地取遍实数，所有结果组成的集合叫它们的*张成空间*，记作 $Sp(v_1,...,v_k)$。]

#fresh()
#metadata(none)<ix-1.4-1>
#sub[用方程找出整个张成空间]

刚才算出，原来的两种箱子无论怎样搭配，所有结果都在过原点的直线 $3x=2y$ 上。反过来，线上任一点 $(x,y)$ 都能取 $a=x/2,b=0$ 拼出来。为什么笔数也对？因为点在线上，$y=3x/2$，而 $x/2$ 份小箱恰好给出 $3x/2$ 支笔。

上面分两次检查了两个集合相等。第一次从拼法出发，说明拼出的点没有一个落到直线外面。第二次从直线上任取一点，给出一个拼法，说明线上没有漏掉的点。合起来，才知道张成空间就是整条直线。

清单里有两个数，怎么只得到一条直线？清单在 $RR^2$ 里，原本可以任意写两个数。仓库的规格却限制了你。只要决定练习簿的本数，笔的支数就已经定了。

#note[检查自己是否用对了系数范围。$(-2,-3)$ 在这条直线上吗？仓库能按这个数发货吗？它在张成空间里，因为可以取 $a=-1,b=0$。发货却不行，发货还要检查箱数是非负整数。]

#sub[换掉第二种箱子]
把大箱改成 4 本、7 支。要装 8 本、13 支，试 $a=2,b=1$。这次成功了。如果允许实数系数，任意 $(x,y)$ 都能拼出吗？能否直接写出 $a,b$ 关于 $x,y$ 的公式？

#sec("1.5",[线性无关与基的判定])


大箱改为 4 本、7 支后，两个方程是 $2a+4b=x$，$3a+7b=y$。第二式乘 2，再减去第一式的 3 倍，左端的 $6a$ 正好抵消，余下 $(14-12)b=2y-3x$。算出 $b$ 后代回 $a=x/2-2b$，得到

$ b=y-3x/2, quad a=7x/2-2y. $

任给 $x,y$，把这两个数代回方程都成立，所以每个向量都能拼成。同时，任何解都只能等于这两个数，因此拼法唯一。取 $(8,13)$ 就找回了 $(2,1)$。

刚才为了证明唯一，我们解了含 $x,y$ 的方程。换一张新订单，还得再解一遍吗？回想原来的大箱。两只小箱可以换成一只大箱，换前换后的清单相减得 $2(2,3)-(4,6)=(0,0)$。我们能否用这种等于零的关系查出拼法是否唯一？

#result("定义 1.3")[若 $a_1v_1+ dots.h +a_k v_k=0$ 只可能发生在所有 $a_j$ 都为零时，就称这些向量*线性无关*。否则称它们*线性相关*。]

为什么只检验零向量就够了？假设同一个目标向量 $z$ 有两套不同的拼法。把它们相减，便得到零向量，且至少有一个系数差不为零。反过来，若已有一套不全为零的系数拼出零，把这套系数加到任何一套解上，都能造出第二套解。

#result("判据 1.4")[一组向量是给定空间的一组基，当且仅当它们张成该空间且线性无关。前一项保证每个向量都能表示，后一项保证表示唯一。]

按顺序排好一组基，表示一个向量的各个系数就是它在这组基下的*坐标*。同一批文具，按本和支来数是 $(8,13)$，按两种箱子来数是 $(2,1)$。我们很快就要用矩阵在这两份记录之间往返。

#fresh()
#metadata(none)<ix-1.5-1>
#sub[一张订单有几种装箱法]

给定 $u=(2,3),v=(4,6)$。现在收到了一个新订单 $(10,15)$，请查查它有几种拼法。先找出两种不同的拼法，再看它们相差多少。

五小箱可以。三小箱加一大箱也可以。两边都拿走三小箱，就得到“两小箱顶一大箱”。用向量写就是

$ 5u=3u+v quad ==>quad 2u-v=0. $

这正是上一页的零向量检验。为什么单独挑零来问？因为它代表一次不改变总数的兑换。哪怕订单簿被擦干净，只要还记得 $2u-v=0$，就知道每一张有解的订单都能按这个关系改写。

#sub[要求箱数为非负整数时]
若要求箱数必须是非负整数，上一句话要重新审查。比如订货 $(2,3)$ 只有一小箱。你不能拿走两小箱，也不能拆开并不存在的大箱。此时明明有兑换关系，这一单却只能这样装。

区分两种题的一种办法，是在草稿纸顶部写出系数允许取的数。允许实数时，$(a,b)$ 变成 $(a+2t,b-t)$，每个实数 $t$ 都能用。要求非负整数时，得另查两个新分量。

#note[回到 $(10,15)$。把它写成 $(5-2b)u+b v$。按实数算有无穷多种写法。按整箱算只有三种，分别取 $b=0,1,2$。这也解释了本书何时会特意强调整数条件。]

#sec("1.6",[有限和的指标])

把四天卖出的笔分别记成 $x_0,x_1,x_2,x_3$。要写出总数，若四天分别卖出 8、10、3、4 支，总数是 $8+10+3+4=25$。写四项很快。换成一年的销售记录，怎样用一个式子说明从哪一天加到哪一天？

大写希腊字母 $sum$ 表示求和。读 $sum_(j=0)^3 x_j$ 时，先看下方的 $j=0$，再看上方的 3。把从 0 到 3 的整数依次代进 $x_j$，从 $x_0$ 一直加到 $x_3$，首尾两项都算。若日期从 1 数起，栏号仍从 0 数起，怎么写同一个和？

$ sum_(j=0)^3 x_j=x_0+x_1+x_2+x_3=sum_(k=1)^4 x_(k-1). $

等式最右边的 $k$ 比左边的 $j$ 总是大 1，填进下标之前又减掉了 1。检查这种改写，最好把首尾两项都念一遍。

回到开头的订单表。先报行号 $i$，再报列号 $j$。行号 0、1 代表甲、乙班，列号 0、1 代表练习簿和笔。$a_(i j)$ 的右下角写了两个编号，不用把它们相乘。例如 $a_(1 0)=12$。现在读 $s_i=sum_(j=0)^1 a_(i j)$。固定一个班，依次读完这一行，得到

$ s_0=a_(0 0)+a_(0 1), quad s_1=a_(1 0)+a_(1 1). $

这里 $j$ 被求和号管着，叫*求和指标*，也叫哑指标。它换一个没有占用的字母就行。$i$ 却要留下来告诉你现在问哪一行，叫*自由指标*。

#sub[如果两个下标都写成同一个字母]
用开头的订单表试一试。先算靠近 $a_(i j)$ 的内层和，也就是先算一行。外层和再把两行的结果加起来。若两个下标都写成 $i$，便只读了斜对着的两格。

$ sum_(i=0)^1 sum_(j=0)^1 a_(i j)=8+10+12+15=45, $
$ sum_(i=0)^1 a_(i i)=8+15=23. $

这里暂时只算数字。若有人问“45 是多少本”，就得先把两种商品分开。

#sec("1.7",[张量积和多线性])

回到第一节的两份清单。若每组的笔从 5 支增至 6 支，两个班分别需要多买 2 支和 3 支。能否不重算原订单，只把补单加上去？把第一列中的组数和第二列中的每组用量两两相乘，记作 $tensor$。把表的两行两列用一对圆括号括起来。这样排成的数表叫作*矩阵*。下面等号左边用新用量直接算，右边把原订单和补单逐格相加。

$ vec(2,3) tensor vec(4,6) =mat(8,10;12,15)+mat(0,2;0,3). $

给 $u in RR^m,v in RR^n$，把 $u tensor v$ 的两个位置分别排成行和列，就得到一张 $m$ 行 $n$ 列的表，在格子 $(i,j)$ 填 $u_i v_j$。读作“$u$ 与 $v$ 的张量积”。这两个输入都可以是向量的线性组合。例如，固定 $u$，让 $w$ 和 $v$ 一样有 $n$ 个分量，取任意两个实数 $a,b$，就有

$ u tensor (a v+b w)=a(u tensor v)+b(u tensor w). $

只看第 $(i,j)$ 格，这条公式就成了分配律 $u_i (a v_j+b w_j)=a u_i v_j+b u_i w_j$。另一个位置也一样。这种分别对每个位置都保持线性组合的性质叫*多线性*，两个位置时也叫*双线性*。

#result("易错处")[若把两个输入同时加倍，每一格都乘了 $2 times 2=4$。说“分别线性”时，一次只能放开一个位置。]

再多给一列 $w$，就用 $u_i v_j w_k$ 填格子 $(i,j,k)$。三个下标的表可以按 $k$ 分成一摞纸。顺着这个办法可以一直做下去。

#sec("1.8",[一般张量的坐标定义])

给两个班的订单加上星期一、星期二两个日期。你现在要回答“哪一个班、哪种商品、哪一天”三个问题才能找到一个数。固定一天，你就拿回一张平常的表。

每一天都可以有自己的订货条件。若星期二只给乙班多买一支笔，就无法让两张表中每个数都按同一个比例变化。若用三个向量的张量积来记，星期一、星期二的数表就得分别用同一张表乘一个数得到。这两张非零的表不成比例，用一个这样的积便写不出来。为了容纳这样的订单，得允许每格单独取值。

#sub[先认清每个下标在问什么]

假设星期三又来一张不同的订单。让星期一、二、三分别编号为 0、1、2。下面从左到右按日期排了三张表，每张仍按甲、乙分行，按练习簿、笔分列。请在第三张表里找出乙班订了多少本练习簿。

$ mat(8,10;12,15) quad mat(8,10;12,16) quad mat(4,7;9,11). $

答案是 9。乙班的行号为 1，练习簿的列号为 0，星期三的页号为 2。把整摞表叫作 $T$，刚才查到的这个数就写成 $T_(1,0,2)=9$。当各个编号都只有一位时，也简写成 $T_(1 0 2)=9$。

#align(center,table(columns:4,align:center,stroke:.45pt+rgb("#bbcfd3"),inset:5pt,
[要问的问题],[哪个班],[哪种商品],[哪一天],
[第几个问题 $r$],[1],[2],[3],
[可选的个数 $d_r$],[2],[2],[3],
[刚才选的编号 $i_r$],[1],[0],[2]))
#figcap("表 1-4")[竖着读最后一栏。这是第 3 个问题，日期有 $d_3=3$ 个可选，这次选的是 $i_3=2$。]

第几个问题从 1 数起，每个问题的选项从 0 编号。于是 $T_(i_1 i_2 i_3)$ 中的 $i_1$ 和 $i_2$ 只能取 0、1，$i_3$ 还可取 2。一共有 $2 times 2 times 3=12$ 个格子。

#fresh()
#metadata(none)<ix-1.8-1>
#sub[把三个问题换成 $k$ 个问题]

多加一个“哪家分店”，就要再添一个下标。把问题的总数记作 $k$。第 $r$ 个问题有 $d_r$ 个选项，所以选中的编号 $i_r$ 从 0 到 $d_r-1$。这就解释了下面定义中的两层下标。

#result("定义 1.5")[在各自选好基的实坐标空间里，一个 $k$ 阶张量 $T$ 由所有坐标 $T_(i_1 ... i_k)$ 给定。第 $r$ 个指标取 $0,...,d_r-1$，$d_r$ 为正整数。全体这样的数组用逐格加法、数乘，记作 $RR^(d_1) tensor dots.h tensor RR^(d_k)$。]

这里的阶是指标个数，大小由 $(d_1,...,d_k)$ 说明。若所有格子的数都能写成各个位置对应分量的乘积，我们得到向量的张量积。把这类张量中非零的称为*简单张量*。

为什么更一般的数组也能用同一个积号来写？看二阶的情形。$e_i tensor e_j$ 只在第 $(i,j)$ 格是 1，其余都是 0。例如在两行两列的表中，$e_1 tensor e_0=mat(0,0;1,0)$。乘 12 就只在乙班练习簿那格填了 12。把每个格子都这样填好再相加，就得到了整张表。对 $m$ 行 $n$ 列的表，写成公式就是

$ T=sum_(i=0)^(m-1) sum_(j=0)^(n-1) T_(i j) e_i tensor e_j. $

在任意指定格检查等号，右边只有一项留下。这个检查同时证明了系数只能这样取。加几个指标，证明也只需多放几支标准基向量。因而这些基向量的积构成一组基。

下一章还要研究各个位置上的基改变时坐标如何改变。读到那里，你会看到哪些结论与我们记数的办法无关。

#sec("1.9",[二阶方阵的简单张量判据])

行数与列数相同的矩阵叫作*方阵*。这里的二阶方阵指两行两列的矩阵。若说二阶张量，只表示用了两个下标，行数和列数可以不同。

开篇靠除法补了一个空格。如果左上角恰好为零，那道算式怎么办？我们需要一条不用除法的判据。

#result("命题 1.6")[非零的两行两列表 $M=mat(a,b;c,d)$ 是简单张量，当且仅当 $a d-b c=0$。这个差叫 $M$ 的二阶行列式，记作 $det M$。]

“当且仅当”要分两个方向来证。先从能拆出发，推出等式必须成立，再从等式出发，设法把表拆开。

*先证必要性。* 若 $M=u tensor v$，那么 $a d=u_0 v_0 u_1 v_1$。调换这四个数的相乘次序就得到 $b c$。

*再证充分性。* 若 $a!=0$，第一列不为零。若第二列是第一列的倍数，看首行就知道倍数只能是 $b/a$。第二行也满足吗？由 $a d=b c$ 得 $d=(b/a)c$，所以

$ mat(a,b;c,d)=vec(a,c) tensor vec(1,b/a). $

若 $a=0$，因为表非零，总能把一个非零数换到左上角。交换两行或两列只会让行列式变号，零仍为零。用刚才的公式，再把相应向量的两个分量换回来即可。

*自己验算*　$mat(0,6;0,9)$ 能拆吗？取 $(2,3)$ 和 $(0,3)$。第一列全零，照样是简单张量。整张零表也通过等式检查，但被定义中的“非零”两字排除了。

把 15 换成 16 时，$8 times 16-10 times 12=8$。因此一项不行。原来的表加上补单 $e_1 tensor e_1$ 就够了。第三章要解决任意大小的表至少要几项。

#fresh()
#metadata(none)<ix-1.9-1>
#sub[看不见的那一格何时能算出来]

现在只知道左上、右上、左下为 $a,b,c$，问能否补出右下角 $d$，使整张表成为非零简单张量。三张表都要求 $a d=b c$。请按从左到右的次序看，每次只改变一个已知数，$d$ 的可取值会怎样变化？

#align(center,table(columns:3,stroke:none,align:center,inset:6pt,
[$mat(8,10;12,?)$],[$mat(0,10;12,?)$],[$mat(0,10;0,?)$],
[第一张],[第二张],[第三张]))
#figcap("表 1-5")[前两张只改了左上角，后两张只改了左下角。把每张表的右下角都记作 $d$，先不要除以 $a$。]
先填第一张，是 15。第二张的要求却变成 $0 dot d=120$，所以根本不存在这样的简单张量。第三张只要求 $0 dot d=0$，随便填什么都行。比如 $d=-3$ 时，表可以写成 $(10,-3)$ 与 $(0,1)$ 的张量积。

#sub[还有一种边界情形]
如果已知三格全为 0，行列式也什么都不管。照定义还得保证整张表非零，所以只允许 $d$ 取非零数。这时“任意填”就说得太宽了。

#result("解题顺序")[先把要求翻译为乘法等式。若某一步准备除以字母，先在旁边留下一行，写出它等于零时原等式变成什么。最后再核对定义中有没有别的条件。]

换你出题。盖住右上角，令左下角为零。若要无解，该怎样选左上角和右下角？只要这两格均非零，两个对角乘积就一定不同。

#sec("1.10",[共享指标与对角张量])

此前的指标只负责标明格子的位置。现在想用一张表表示谁能看到同一个号码。先让甲乙两人各写 0 或 1，规定两人写得相同才算一次有效记录。以甲的号码为行，以乙的为列，有效格填 1，其余填 0，得到

$ D_(A B)(2)=mat(1,0;0,1)=e_0 tensor e_0+e_1 tensor e_1. $

如果改让三个人写，仍只给全相同的格子记 1，就在上面两项里分别添一个 $e_0$ 和一个 $e_1$。三人各自选，合计有八格，其中只有两格是 1。

把上面的三人情形写全，便是

$ D_(A B C)(2)=e_0 tensor e_0 tensor e_0 + e_1 tensor e_1 tensor e_1. $

#sub[参加的人和共享的人要分开记]

假如甲乙两人说好写同一个号码，丙没有参加这项约定，我们仍想把三人都列在同一张表里。用 $S={A,B,C}$ 记所有人的名单。花括号中的字母列出了这个集合的成员。把参加约定的成员另列成 $I={A,B}$。$I$ 里的每个人都在 $S$ 里，就说 $I$ 是 $S$ 的*子集*，写成 $I subset.eq S$。也允许全体参加，即 $I=S$。要求 $I$ *非空*，意思是至少有一人参加。

#fresh()
#metadata(none)<ix-1.10-1>
#sub[共享的号码只选一次]

把参加者的名单按原来的次序读一遍。若 $I={A,B}$，写 $prodt_(x in I) e_j$，就是给 $A$ 和 $B$ 各放一支 $e_j$，得到 $e_j tensor e_j$。这里 $x$ 逐个指参加的人，$j$ 始终不变。等这一项写完，再换下一个号码。记号 $prodt$ 把几个连续的张量积写在了一起。

#result("定义 1.7")[把每位参与者所在的位置称作地点。先列出全部地点，记作有限集 $S$。选出共享号码的非空子集 $I subset.eq S$ 和正整数 $d$。先在 $I$ 上定义共享张量
$ D_I (d)=sum_(j=0)^(d-1) prodt_(x in I) e_j. $
大号 $prodt$ 表示在各地点按约定次序各放一个因子。其他无关地点放只有一个分量且值为 1 的向量。两地之间的一份共享张量简称为一根线。]

比如名单是 $A,B,C$，只有 $A,B$ 共享二值号码。在三地的表里写成
$ D_(A B)(2)=e_0 tensor e_0 tensor (1)+e_1 tensor e_1 tensor (1). $
这是 $2 times 2 times 1$ 的表。$C$ 只有一种选择，翻开唯一的一页就看到上面的两行两列。把 $C$ 上的 1 换成 0 会把每一格都抹掉。

若 $d=2$，共享一个二进制号码，简称一比特。把两个地点的求和指标分开有什么影响？下面的 $sum_(i,j=0)^1$ 是两个求和号的简写。$i$ 和 $j$ 各自取 0、1，互不限制，得到

$ sum_(i,j=0)^1 e_i tensor e_j=vec(1,1) tensor vec(1,1). $

四种配对全都获准。你失去了“相同”的条件，表却更容易表示了。这个区别正是以后衡量共享代价的出发点。

#sec("1.11",[从双线性函数读回一张表])

甲、乙分别给自己的两个号码标上分数 $x_0,x_1$ 和 $y_0,y_1$。每碰到一对相同的号码，就把两人的分数相乘，最后加起来。总分是 $x_0y_0+x_1y_1$。

现在把规则改一改。假如甲的 0 号和乙的 1 号可以配对，且得分要加倍，就得多算 $2x_0 y_1$。把四种配对各占一格，格子里填该乘的倍数，叫作*权重*，不能配对的填 0。改过的规则就记成

$ T=mat(1,2;0,1), quad f_(T)(x,y)=x_0 y_0+2x_0 y_1+x_1 y_1. $

这里 $f_T$ 表示按表 $T$ 打分的函数。把甲、乙各自的分数排成向量 $x,y$，交给这个函数，就得到一个数。下标 $T$ 提醒我们用哪张表。若两人的分数分别是 $(3,1)$ 和 $(2,4)$，得分便是 $6+24+4=34$。

换成任意大小的表 $T$，只要 $x$ 的分量数等于行数，$y$ 的分量数等于列数，就能照样算。下面的求和遍历所有行列组合。

$ f_T (x,y)=sum_(i,j) T_(i j) x_i y_j. $

反过来，如果能试打分，却看不见表，怎样查出某一格的权重？试 $x=(1,0)$ 和 $y=(0,1)$。只有 $x_0 y_1$ 等于 1，其余三对乘积全为零，读数是 2，恰好读出了右上角的倍数。一般地，输入 $x=e_i,y=e_j$，求和中只有那一格留下。

#fresh()
#metadata(none)<ix-1.11-1>
#sub[每一种打分规则都能写成一张表吗？]

假如规则是无论报什么分数都得 1，就写不成。因为一旦甲的分数全是零，按表计算的结果一定是零。我们需要什么条件，才能从刚才几次试验推知所有输入的得分？

固定乙的分数。若把甲的两份分数分别乘上 $a,b$ 再相加，按表算出的总分也会作同样的变化。交换甲乙也成立。这就是第 1.7 节的双线性。对于打分函数 $f$，第一个条件写作

$ f(a u+b v,y)=a f(u,y)+b f(v,y). $

第二个条件把变化放到第二个位置。若只知道这两个条件，能不能保证按试验结果填表，对每个输入都打对分？先以甲有两项为例。把 $x=x_0 e_0+x_1 e_1$ 代进上式，便有

$ f(x,y)=x_0 f(e_0,y)+x_1 f(e_1,y). $

右边每一项还可以照样把 $y$ 展开。一般地，依次展开 $x=sum_i x_i e_i$ 和 $y=sum_j y_j e_j$，每展开一次，只对当前的一个输入使用线性条件。

$ f(x,y)=sum_i x_i f(e_i,y)=sum_(i,j) x_i y_j f(e_i,e_j). $

所以权重只能是 $T_(i j)=f(e_i,e_j)$，而且这样取对所有输入都算得对。反过来，定义 $f_T$ 的公式中的每项 $T_(i j)x_i y_j$ 在固定一方后都随另一方线性变化，和也如此。由此，选定基后，双线性函数与系数表一一对应。第 2.16 节还会说明，换基时，记录向量配对的表和记录打分规则的表遵循不同的公式。

#fresh()
#tag[第 1 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","s1.3",[1.3 坐标空间的标准基])[逐栏读出系数，说明每个向量都能用标准基向量表示，而且表示唯一。]

#scope("书内证明","s1.5",[1.5 基的判据])[在实坐标空间，张成保证存在，线性无关保证表示唯一。]

#scope("书内证明","s1.8",[1.8、1.11 坐标和双线性函数])[选定各处的基后，单格张量构成一组基。双线性打分规则的系数由基向量上的函数值确定。]

#scope("书内证明","s1.9",[1.9 简单张量判据])[非零二阶方表为简单张量，当且仅当行列式为零。这里的方表限两行两列，矩形情形见题 12。]

#v(12pt)
#sub[自己动笔　·　基础计算]

#drill(1,1,false)[将 $(7,-2,0)$ 写成从 0 编号的标准基向量的组合。再写出它与 $(1,3)$ 的张量积，标明表的大小。]

#drill(1,2,false)[把 $sum_(i=0)^1 sum_(j=1)^3 (3i+j)$ 先按 $i$ 分组，再按 $j$ 分组。若写成 $sum_(i=0)^1 (3i+i)$，哪几项变了？]

#drill(1,3,false)[用 $(2,3),(4,7)$ 表示 $(6,10)$。若第二支向量改为 $(4,6)$，还有解吗？]

#drill(1,4,false)[把 $mat(0,0;6,9)$ 写成一个简单张量。再把左上角改为 1，求最少项数。]

#fresh()
#sub[概念辨析]

#drill(1,5,false)[有人说三支向量 $(1,0),(0,1),(1,1)$ 能拼出平面上每一个点，所以是基。请给同一点两份不同的系数记录。]

#drill(1,6,false)[若 $u,v$ 都非零，$u tensor v$ 可能是零表吗？若一个因子为零，能称它为本书的简单张量吗？]

#drill(1,7,false)[$D_(A B C)(3)$ 有多少格、多少个 1？把第三个位置的指标改为独立求和，答案怎样变？]

#sub[方法选择]

#drill(1,8,false)[有人声称有一张 $2 times 2$ 的简单张量，左上和右下是 6 与 10，左下是 0。可能吗？只改一个已知数，让恰好有一个解。]

#drill(1,9,false)[从 $f(x,y)=(x_0+x_1)(y_0-y_1)$ 恢复表。两人同时把输入翻倍，总分变几倍？]

#drill(1,10,false)[已知 $u tensor v=mat(6,9;4,6)$，能否断言 $u=(3,2)$？若还知道 $v_0=2$ 呢？]

#sub[独立证明]

#drill(1,11,false)[若 $u,v$ 是平面的一组基，证明 $u,u+v$ 也是基。先从如何改写任意一个 $a u+b v$ 开始。]

#drill(1,12,false)[从非零的 $m times n$ 表中任选两行、两列，取交叉处的四个数排成二阶子表，行和列都不必相邻。若每个这样的子表行列式都是 0，证明整表是简单张量。只检查相邻的小方块够吗？]
#go(1)

#start(2,[矩阵与线性映射])

两班学生买文具。甲班买了 8 本练习簿、10 支笔，乙班买了 12 本、15 支。练习簿每本 3 元，笔每支 2 元。把各班的件数排成两行，把单价竖着写在旁边。下面的式子把两笔账记在了一起。

$ mat(8,10;12,15) vec(3,2)=vec(44,66). $

检查第一行，$8 times 3+10 times 2=44$。第二行用同样的两种单价。现在遮住中间的单价。有人说，既然有两个方程，当然能把两个单价解回来。

请你试一下。第一式两边乘 $3/2$，就得到第二式。它没给我们增加新条件。取 3 元和 2 元是一组解，取 4 元和 1.2 元也是。若收据的第二行写成了 67 元，那就连一组解也没有。

#sub[只改一个格子]
让乙班多买一支笔。单价不变，两笔账成了 44 元和 68 元。这一次，用第二式减去第一式的 $3/2$ 倍，马上得出一支笔值 2 元。代回第一式，练习簿每本 3 元。答案只有一个。

#note[从件数和单价能算出总价。反过来，从件数和总价能否确定单价？要回答这个问题，得看两行数据之间的关系。我们将从这两笔账出发，找出适用于任意行、任意列的判断方法。]

#sec("2.2",[矩阵、行列与大小])

现在有三种商品、两个班。请写出下表中乙班买的第二种商品有几件。

$ A=mat(8,10,2;12,15,4). $

从 0 编号，乙班的行号是 1，第二种商品的列号也是 1，所以答案写成 $a_(1 1)=15$。$a_(0 2)=2$ 则在第一行末尾。

读 $a_(i j)$ 时，先找第 $i$ 行，再沿这一行找到第 $j$ 列。下标里有两个号码，写在一起只为省个逗号。若把 $i,j$ 乘起来，第 0 行各格岂不都成了同一个号码？用括号把 $a_(i j)$ 括起来写成 $(a_(i j))$，就表示由这些数排成的整张表。

#result("定义 2.1")[给正整数 $m,n$，一个 $m times n$ 实矩阵 $A=(a_(i j))$ 是用行号 $0<=i<m$、列号 $0<=j<n$ 标记的一族实数。记全体这样的矩阵为 $RR^(m times n)$。相等要求大小相同且各对应元素相等。]

当 $m=n$ 时叫方阵。若 $n=1$，就得到列向量。取 $m=1$，就得到行向量。上例中 2 和 3 谁在前不能写反。

两天的订单相加，或把每个订单增加到三倍，都只需逐格算。对同样大小的 $A,B$ 和实数 $t$，规定

$ (A+B)_(i j)=a_(i j)+b_(i j), quad (t A)_(i j)=t a_(i j). $

这些运算让矩阵本身也能做线性组合。第 1 章中只在一格填 1、其余都填 0 的那些表就是这个空间的一组标准基。

#sub[表和函数的区别]
写下 $A$，你给了一份数据。再规定哪些量可以输入，怎样算，输出送到哪里，这份数据才能用来描述一个函数。

#sec("2.3",[矩阵乘向量的两种算法])

给三种商品标价 $x=(3,2,5)$。把第 2.2 节的矩阵乘上这一列，得到两班应付的总价。

$ mat(8,10,2;12,15,4) vec(3,2,5)=vec(54,86). $

先算甲班，$24+20+10=54$。再算乙班，$36+30+20=86$。这种算法一次处理一个班。若收银员按商品结算，三项账就成了三列。

$ 3 vec(8,12)+2 vec(10,15)+5 vec(2,4)=vec(54,86). $

把乙班的总价写成带下标的式子，看看哪些数变了，哪个数没变。
$ (A x)_1=a_(1 0) x_0+a_(1 1) x_1+a_(1 2) x_2=sum_(j=0)^2 a_(1 j)x_j. $
行号 1 始终不变。求和号下面的 $j=0$ 和上面的 2 合起来说，让列号 $j$ 依次取 $0,1,2$，每次算一个乘积，再把乘积相加。换成 $n$ 种商品，最后一个列号就是 $n-1$。

#result("定义 2.2")[设 $A in RR^(m times n)$，各列依次是 $c_0,...,c_(n-1)$。对 $x in RR^n$，定义 $A x in RR^m$ 为
$ A x=sum_(j=0)^(n-1) x_j c_j, quad (A x)_i=sum_(j=0)^(n-1) a_(i j)x_j. $]

两式为什么等价？在第一式中只看结果的第 $i$ 个分量。列 $c_j$ 对它的贡献是 $x_j a_(i j)$。合计各列的贡献，便得到第二式。

不妨把 $x$ 换成 $e_2$。除了最后一种商品单价为 1，其余商品都免费。结果 $A e_2=(2,4)$，恰好是最后一列。

#note[*识别矩阵最有用的一步*　$A e_j=c_j$。知道每支标准基向量的去向，就能按顺序把矩阵一列列写出来。]

#fresh()
#metadata(none)<ix-2.3-1>
#sub[给定一张收据，单价就定了吗？]

我们从三种单价算出了两个总价。假如只记得这两个总价，能把原先的三种单价找回来吗？

不妨把第一种商品的单价从 3 元提到 4 元。甲班多付 8 元，乙班多付 12 元。第二种商品每件降价 8 角，甲班刚好省下 $10 times 0.8=8$ 元，乙班也刚好省下 $15 times 0.8=12$ 元。第三种单价不动。于是

$ A vec(3,2,5)=A vec(4,1.2,5)=vec(54,86). $

这件事与函数的定义有冲突吗？函数要求给定一份输入，输出就随之确定。同一份输出可以由好几份不同的输入产生。初中学过的平方函数也有这种情形，$2$ 和 $-2$ 的平方都是 4。

#sub[怎样读一个映射的记号]

我们还想用这张表计算涨价或降价引起的总价变化。这时输入可以有负数。放宽到任意三元实向量，把这条计算规则取名为 $T$，写成

$ T: RR^3 -> RR^2, quad x |-> A x. $

从左向右读，$T$ 把三元实向量映到二元实向量。第二支箭头说明具体怎样映，把 $x$ 送到 $A x$，也就是 $T(x)=A x$。本书把这样的函数也叫作*映射*。

*试一试*　上面的调价方案本身也是一份输入。$T(1,-0.8,0)$ 是几元向量？两个班的总价都没变，所以输出是二元向量 $(0,0)$。

#sec("2.4",[什么样的函数能写成矩阵])

让所有商品的单价都翻一倍，总价也翻一倍。再给每件商品加一笔运费，总价就等于原价加上按同一张订单算出的运费。这两句话指向同一条规则。

#result("定义 2.3")[函数 $T:RR^n -> RR^m$ 给每个输入指定唯一的输出。若任意 $u,v in RR^n$、任意实数 $a,b$ 都满足
$ T(a u+b v)=a T(u)+b T(v), $
称 $T$ 是一个*线性映射*。]

取 $a=b=1$ 得保持加法，取 $b=0$ 得保持数乘。若分别知道这两条，先拆开加法、再把数提出去，就能得到框中的式子。特别地，线性映射一定把零送到零。

#sub[两个看似合理的收费规则]
即使商品全都免费，每班也固定加收 5 元配送费。代进全零单价就有 $T(0) neq 0$，所以这条规则不满足线性条件。

再看 $g(t)=t^2$。零输入的确得到零。可是 $g(2)=4$，而 $2g(1)=2$。可见 $g(0)=0$ 只是必要条件。

要否定“任意”，找一个反例就够。要肯定它，不能只试几个输入。给任意矩阵 $A$，把定义 2.2 中每个系数换成 $a u_j+b v_j$，按分配律把和拆开便得

$ A(a u+b v)=a A u+b A v. $

因此每个矩阵都给出一个线性映射。反过来呢？

#sec("2.5",[线性映射的矩阵表示定理])

有一台仪器，输入三个数，输出两个数。说明书只保证它是线性的。如果只能做三次实验，你会挑哪三组输入？

每次实验能告诉我们每一行中的一个未知数吗？第 2.3 节的 $A e_j=c_j$ 提醒我们，单独给第 $j$ 个输入赋值 1，其余赋值 0，就能读出整整一列。

于是选 $e_0,e_1,e_2$。假设依次读出 $(1,2),(0,1),(-1,3)$。问输入 $(2,1,4)$ 的结果，把三次读数分别乘 2、1、4，再相加就是 $(-2,17)$。所有别的输入也都能这样预报。

#result("定理 2.4")[在标准基下，任意线性映射 $T:RR^n -> RR^m$ 都有唯一的 $m times n$ 矩阵 $A$，使每个 $x$ 满足 $T(x)=A x$。它的第 $j$ 列必为 $T(e_j)$。]

*存在性。* 先把 $T(e_j)$ 顺次排成列，叫作 $A$。因为 $x=sum_j x_j e_j$，反复使用线性条件，得到

$ T(x)=T(sum_j x_j e_j)=sum_j x_j T(e_j)=A x. $

*唯一性。* 若另有 $B$ 对所有 $x$ 也能做到，令 $x=e_j$。于是 $B e_j=A e_j$，每一列相同，故 $B=A$。

#sub[如果说明书漏了“线性”两个字]
在上面仪器的第一个输出再加上 $x_0 x_1$。三次读数完全没变，输入 $(1,1,0)$ 时第一项却多了 1。只看基向量的记录，这次就不够用了。

#fresh()
#metadata(none)<ix-2.5-1>
#sub[三次实验都做过了，还会漏掉什么]

换一台同样有三个输入、两个输出的线性仪器。能从三次实验推算出输入 $(2,3,1)$ 时的第一个输出吗？表中每列记一次实验。请先只看三个输入，找找有哪个分量从来没有变过。

#align(center,table(columns:4,inset:6pt,align:center,stroke:0.4pt+gray,[输入],[$(1,0,0)$],[$(0,1,0)$],[$(1,1,0)$],[第一格输出],[1],[2],[3]))
#figcap("表 2-1")[每次实验的第三个输入分量都是 0。]
把前两列的读数分别乘 2 和 3 再相加，得到 $2 times 1+3 times 2=8$。可是这样合成的输入是 $(2,3,0)$，最后一个分量还差 1。

把三个输入分量记为 $x,y,z$。第一格输出若为 $x+2y$，就符合所有记录。要想改动这条规则，同时保留三次读数，只需加上 $z$ 的任意倍数。例如 $x+2y+5z$ 也符合记录，可在新输入处，两条规则分别给出 8 和 13。

#sub[舍弃哪一次测试]
第三次记录能直接由前两次相加得来。把第三次改成 $(1,1,1)$。假如读到 8，减去前两次读数，就知道 $(0,0,1)$ 的读数为 5。于是所求的读数为 $8+5=13$。

#result("检验办法")[能从记录中用线性组合拼出要测的输入，就能用同样的系数拼出输出。遇到拼不出的情形，试着设计两条都符合已有记录的规则，让它们在新输入处给出不同的值。]

这也解释了为什么一开始选三支标准基向量。任何输入都能由它们线性组合得到。选另外一组基做实验也可以。

// HISTORY 2
#fresh()
#metadata(2)<hist2>
#metadata(2)<p2>
#story([人物　·　第 2 章],[伦敦院子里散步的两位律师],2)

1858 年，凯莱发表了那篇著名的矩阵论文。要是你有道题想当面请教他，那一年到剑桥大学去找，恐怕要扑个空。他在伦敦当律师，专长是办理不动产转让的法律手续。

在伦敦的林肯律师学院，凯莱有一位很合得来的朋友西尔维斯特。两人的经历各有些曲折。凯莱在剑桥教过书，后来转行学法律。西尔维斯特在保险公司做过精算工作，也转去学法律。他还特别喜欢诗。许多年后，他写了一本讲诗律的书，有时签上自己的名字，还特意补上一笔，表明自己就是那本书的作者。

两人常在学院的院子里一边散步一边谈数学。他们有个共同的兴趣，叫作不变量。这个词初听有点生硬。你要是也有一位肯陪你绕操场走一圈的同学，不妨把它变成下面这道题。

请同学在纸上写两个实数，先别让你看。他可以把第一个数加上第二个数，同时把第二个数变成它的相反数。比如 $(3,5)$ 变成 $(8,-5)$。试问，有没有一个算式，用旧的一对数算，用新的一对数算，答案都一样？

先试两数之和，8 变成了 3。仔细看，第一个数增加了 5，第二个数却减少了 10。把第一笔变化算两遍，账就平了！

$ 2(x+y)+(-y)=2x+y. $

这道散步题是我们自己出的。凯莱从取得律师资格到回剑桥任教，前后十四年，发表了约二百五十篇数学论文。下一页我们从一笔更早的账算起，看看数学家手里那张数表能做些什么。

#cap[#link("https://mathshistory.st-andrews.ac.uk/Biographies/Cayley/")[凯莱传]　#link("https://mathshistory.st-andrews.ac.uk/Biographies/Sylvester/")[西尔维斯特传]　#link("https://www.wilberforce.co.uk/article/chancery-barrister-and-mathematician-arthur-cayley-1821-1895/")[凯莱的律师生涯]]

#fresh()
#metadata(2)<rods>
#story([数学史　·　第 2 章],[一列算筹能替我们记住什么],1)

把三种禾按上、中、下分开。三捆上禾、两捆中禾、一捆下禾，共出谷三十九斗。把一捆上禾换成一捆中禾，便只得三十四斗。哪一种禾每捆多出五斗？你大概连纸都不用拿，就能说是上禾。

这是《九章算术》方程章开头那道题中的两笔账。全题还有第三笔。书中用算筹竖着排，一列放一笔账。把前两列按今天的记号写成

$ vec(3,2,1,39), quad vec(2,3,1,34). $

试着把第二笔的每个数乘三，减去第一笔的两倍。第一格成了零，下面三格依次是 $5,1,24$。现在你知道了五捆中禾加一捆下禾出谷二十四斗。上禾的数已从这笔账中消去。各格的位置让我们能对整笔账动手，连最后的总数也一起算。

到了十九世纪，数学家还在问另一类问题。给一组输入，按固定系数算出一组输出，接着再做一次，会得到怎样的新规则？西尔维斯特在 1850 年用 matrix 称呼一类数表。凯莱在 1858 年的论文中从线性方程的简写谈起，系统研究了矩阵的运算。

来做个小实验。让 $(x,y)$ 变成 $(x+y,y)$，再做一次，就得到 $(x+2y,y)$。你只试了两步，却已经找到了对所有输入都管用的一张新表。下一节要找出一条通用的算法，让两张表自己算出第三张表。

#cap[#link("https://mathshistory.st-andrews.ac.uk/HistTopics/Matrices_and_determinants/")[MacTutor　矩阵与行列式史]　#link("https://www.jstor.org/stable/108649")[凯莱　矩阵理论论著（1858）]]
// ENDHISTORY

#sec("2.6",[复合映射与矩阵乘法])

文具店把两种商品按箱装好。小箱是 2 本、3 支，大箱是 4 本、7 支。接受订单以后，先从箱数算件数，再把件数换成总价。

$ C=mat(2,4;3,7), quad B=mat(3,2). $

订两小箱、一大箱，先得 $C vec(2,1)=vec(8,13)$，再算 $B vec(8,13)=50$。店员嫌每次都过两道手续，决定直接给箱子标价。小箱值 $3 times 2+2 times 3=12$ 元，大箱值 26 元。价目表就是

$ B C=mat(12,26). $

验算一下，$12 times 2+26=50$。为什么换个订单仍然对？先做 $C$、再做 $B$ 是一个线性映射。我们刚才做的事，正是用两种标准输入找它的矩阵。

#result("定义 2.5")[若 $C$ 为 $m times n$，$B$ 为 $p times m$，则 $B C$ 是表示 $x mapsto B(C x)$ 的 $p times n$ 矩阵。它的第 $j$ 列为 $B(C e_j)$，所以
$ (B C)_(i j)=sum_(k=0)^(m-1) b_(i k)c_(k j). $]

这里 $k$ 指中间的商品，$j$ 指输入的箱型，$i$ 指输出项目。求和只遍历中间指标 $k$。先作用的矩阵在右边，跟读 $g(f(x))$ 的顺序一样。

#sec("2.7",[结合律、单位矩阵与次序])

三道工序能不能先合并后两道？让大小配合的三个矩阵 $A,B,C$ 先后作用在任意输入 $x$ 上。无论怎样放括号，都得到 $C(B(A x))$。由表示矩阵的唯一性，

$ (C B)A=C(B A). $

这叫结合律。同样地，把 $(B+C)A$ 作用在 $x$ 上，输出是 $B(A x)+C(A x)$。故 $(B+C)A=B A+C A$。用线性条件还能得 $A(B+C)=A B+A C$，前提是每次运算的大小都配得上。

把每个输入原样送回的映射叫恒等映射。它的各列是 $e_0,...,e_(n-1)$，矩阵写成 $I_n$，主对角线上全是 1，其余全是 0。对于 $m times n$ 矩阵 $A$，有 $I_m A=A I_n=A$。

#sub[改换工序会怎样]
$ S=mat(0,1;1,0), quad D=mat(2,0;0,1). $

$S$ 交换分量，$D$ 把第一个分量加倍。对 $(3,5)$ 先做 $D$ 后做 $S$，得 $(5,6)$。先做 $S$ 后做 $D$，得 $(10,3)$。因此 $S D neq D S$。即使两边都能乘，也不保证交换律。

#note[回看第 2.6 节的 $B C$。反过来写 $C B$，连中间尺寸都对不上。先问算式有没有定义，再问两边相不相等。]

#fresh()
#metadata(none)<ix-2.7-1>
#sub[用集合记录方程的答案]

先做一个只有两种商品的小例子。甲班各买一件，乙班各买两件。若单价是 $u,v$，两班分别付 $u+v$ 和 $2(u+v)$。仍允许输入任意实数。

哪些收据开得出来？只要知道甲班的总价 $t$，乙班的总价就是 $2t$。反过来，每个实数 $t$ 都能取到，譬如令 $u=t,v=0$。所有可能的收据组成集合

$ { (t,2t) | t in RR }. $

花括号表示把符合要求的对象都收进一个集合。先读竖线右边的条件，“让 $t$ 取遍实数”，再读左边，“每次把 $(t,2t)$ 收进来”。这里的竖线读作“其中”。所以 $(3,6)$ 在集合里，$(3,5)$ 不在。

怎样调价，才能使两班的总价都保持原样？若两种单价分别改动 $h,k$，甲班多付 $h+k$。只要这个和为零，乙班多付的 $2(h+k)$ 也为零。所有可行的改动组成集合

$ { (h,k) in RR^2 | h+k=0 }={ (t,-t) | t in RR }. $

左边给出检验办法，右边给出产生答案的办法。任取 $t$，两个分量的和都是零。反过来，只要 $h+k=0$，取 $t=h$ 就能把这一对数写成 $(t,-t)$。两个方向都检查过，才知道两边收进来的对象完全相同。

*试一试*　$(2,-2)$ 能当收据吗？能当调价方案吗？第二个数不等于第一个数的两倍，两个数的和却是零。注意这两次检验用的是不同的条件。

#sec("2.8",[线性方程的像与核])

有两件事要分清。给你一张收据，先问有没有价目表能开出这张收据。有的话，再问能不能改动价目表而不改变收据。

回到原来的订单矩阵 $U=mat(8,10;12,15)$。单价怎样变，乙班的总价始终是甲班的 $3/2$ 倍。反过来，任给形如 $(t,3t/2)$ 的收据，只要令单价为 $(t/8,0)$ 就能实现。这里允许任意实数单价。

#result("定义 2.6")[对 $A:RR^n -> RR^m$，它的*像*是所有实际输出的集合。它的*核*是所有被送到零的输入的集合。
$ Im A={A x | x in RR^n}, quad Ker A={x in RR^n | A x=0}. $]

因此 $Im U$ 就是直线 $y=3x/2$。要找核，解 $8x+10y=0$ 就够了。所有解恰为 $s(5,-4)$，其中 $s$ 取遍实数。这个集合也是过原点的直线，却画在输入平面。

请把两张坐标图分开读。左图的横、纵坐标是两种单价，右图的横、纵坐标是两班的总价。箭头表示乘 $U$。试找一下，右图的原点对应左图哪些点？
#sketch(304,102,((13,54,116,54,gray),(63,10,63,95,gray),(18,18,108,90),(186,54,295,54,gray),(239,10,239,95,gray),(211,96,268,10.5),(135,54,170,54,warm),(163,50,170,54,warm),(163,58,170,54,warm)),((63,54),(239,54)),((87,20,[核]),(203,19,[像]),(144,36,[$U$]),(5,79,[单价]),(271,78,[总价])))
#figcap("图 2-1")[左图的青线表示核，线上每一点都映到右图原点。右图的青线表示像，线上每一点都能由左图的某个输入得到。]

$(44,67)$ 偏离右图的直线，故方程无解。$(44,66)$ 在线上。要替它找第二组解，可从已知解 $(3,2)$ 出发，沿左图的青线方向移动。例如加上 $(5,-4)/5$，就得到开头那组 $(4,1.2)$。

#sec("2.9",[解的全体与逆矩阵])

$U$ 对应的 44 元、66 元有一组解 $(3,2)$。把 $s(5,-4)$ 加进去，仍然是解。是否还有遗漏？

#result("定理 2.7")[方程 $A x=b$ 有解当且仅当 $b in Im A$。给定一组解 $x_0$，全部解为 $x=x_0+z$，其中 $z in Ker A$。因此有解时，唯一性的充要条件为 $Ker A={0}$。]

*证明。* 第一条就是像的定义。若 $A x=b$，则 $A(x-x_0)=b-b=0$。反过来 $A(x_0+z)=b+0=b$。核中有非零向量就会产生不同的解。

如果每个 $b$ 都有且只有一个原像，记倒推的函数为 $S$。给两个输出 $u,v$，令 $x=S(u),y=S(v)$。由 $A$ 的线性条件，
$ A(s x+t y)=s A x+t A y=s u+t v. $
右端只有一个原像，故 $S(s u+t v)=s S(u)+t S(v)$。倒推也有矩阵。

#result("定义 2.8")[对方阵 $A$，若存在 $B$ 满足 $B A=A B=I$，称 $A$ 可逆，$B$ 叫它的逆矩阵，记作 $A^(-1)$。这两个等式分别保证倒推能找回原输入、倒推所得能重现给定输出。]

逆会有两个吗？若 $B,C$ 都是逆，由结合律，$B=B(A C)=(B A)C=C$。

试把多买一支笔后的收据写作 $(r,s)$。消元得到笔价 $s-3r/2$，本价 $2r-5s/4$。因此

$ mat(8,10;12,16)^(-1)=mat(2,-5/4;-3/2,1). $

请两边各乘一次原矩阵。两个乘积都应是 $I_2$。

#fresh()
#metadata(none)<ix-2.9-1>
#sub[只有一个方向能倒回来]

若 $B A=I$，还用检查 $A B$ 吗？先看一次最简单的记录和读取。把一个数抄写两份，再只读取第一份。

$ A=vec(1,1), quad B=mat(1,0). $

沿每一行从左向右读，箭头上的字母表示这一小步所用的矩阵。哪一行的起点与终点不同？先找出丢掉的那个数，再看矩阵乘积。
#sketch(294,93,((48,18,123,18),(165,18,240,18),(48,70,123,70),(165,70,240,70),(116,13,123,18),(116,23,123,18),(233,13,240,18),(233,23,240,18),(116,65,123,70),(116,75,123,70),(233,65,240,70),(233,75,240,70)),(),((18,13,[$7$]),(77,1,[$A$]),(129,12,[$(7,7)$]),(198,1,[$B$]),(257,13,[$7$]),(6,65,[$(7,9)$]),(77,52,[$B$]),(139,65,[$7$]),(198,52,[$A$]),(247,65,[$(7,7)$])))
#figcap("图 2-2")[上行先抄写再读取。下行先读出 7，再抄写两份，第二个数 9 已无法恢复。]

直接相乘就有 $B A=I_1$，但 $A B=mat(1,0;1,0)$。上行的操作对每个输入都成功，下行的操作只有在两分量原本相等时才成功。

问题出在输入、输出的维数不同。两边都是同阶方阵时，检查一边就够。现在可以先猜，为什么把两边的维数变成一样，结果会改变？

#note[第 3.3 节将给出解答。先试着证明，若 $B A=I$ 且 $A x=0$，那么 $x=0$。这说明 $A$ 的核只有零向量。还需要证明它的像包含全部输出。]

#sec("2.10",[换基时矩阵怎样变化])

小箱和大箱又回来了。$(2,1)$ 和 $(8,13)$ 表示同一批文具。先把按箱计的坐标 $u$ 换成按件计的坐标 $x$，使用 $x=C u$。按件计价的 $B$ 变成按箱计价的 $B C$，总价没变。

如果连输出单位也换掉呢？原先用元，现在用角。旧的输出 $y$ 与新的输出 $v$ 满足 $y=v/10$，因此新表是 $10B C$。注意这里用的是从旧单位换回新单位的乘数。

#result("换基公式")[若输入和输出的新坐标为 $u,v$，旧坐标为 $x=R u,y=S v$，其中 $R,S$ 可逆，旧规则 $y=A x$ 就变成
$ v=S^(-1) A R u. $]

只需把两个坐标等式代入，再在左边乘 $S^(-1)$。$R$ 的各列是新输入基在旧基下的坐标，$S$ 同理。若某种箱型永远是另一种的两倍，这两种箱子便组不成基，也就不能随意写出逆矩阵。

#sub[什么保持不变]
坐标可以换，同一输入的新旧坐标一一对应，输出的两种坐标也一样。原有的无解情形不会凭换单位变成有解。下一章会证明，还有一个数在这里始终不变，它叫矩阵的秩。

#sec("2.11",[转置、外积和矩阵乘法])

一张订单可以按班级查，也可以按商品查。让行列互换，把 $A$ 的第 $(i,j)$ 格搬到第 $(j,i)$ 格，得到它的*转置* $A^T$。原来 $m times n$ 的表变为 $n times m$。例如

$ mat(1,2,3;4,5,6)^T=mat(1,4;2,5;3,6). $

现在取两支列向量 $u=(2,3),v=(4,5)$。把一个转成行，另一个保留列，乘法的顺序会改变答案的种类。

$ u v^T=vec(2,3) mat(4,5)=mat(8,10;12,15), $
$ v^T u=mat(4,5) vec(2,3)=23. $

第一个乘积 $u v^T$ 叫*外积*，第 $(i,j)$ 格为 $u_i v_j$。它正是 $u tensor v$ 以第一个指标作行、第二个指标作列所得的矩阵。第二个乘积 $v^T u$ 把对应的分量相乘再求和，得到实向量的数量积。只有两向量维数相同，后一个乘积才有定义。

以后还要用到 $u ∧ v$，本书称它为*楔积*。第 19.3 节会比较楔积和外积。

#sub[为什么转置乘积时要倒序]
$(B C)^T$ 的第 $(i,j)$ 格是 $sum_k b_(j k)c_(k i)$。交换每一项里两个数的位置，恰好读出 $C^T B^T$ 的第 $(i,j)$ 格。所以

$ (B C)^T=C^T B^T. $

今后若用复数，普通转置仍只换行列。计算长度时还会用到复共轭，附录 A 解释两者的区别。

#sec("2.12",[张量的两个位置怎样分别作用])

把原订单写成 $M=u v^T$。甲、乙两班并为一个班，在左边用 $L=mat(1,1)$ 把两行相加。把每组拿到的商品改成“件数合计”和“笔有几支”，用 $R=mat(1,1;0,1)$ 处理 $v$。

先算 $L u=5$，$R v=(9,5)$。所以合班有 45 件文具，其中 25 支笔。试直接用 $M$ 算一次。

$ L M R^T=mat(20,25) mat(1,0;1,1)=mat(45,25). $

为什么右边要转置？因为 $v$ 在表里以行的形式出现。由上一节的公式，

$ (L u)(R v)^T=L(u v^T)R^T. $

#result("定理 2.9")[给 $m times n$ 表 $M$，左位置做 $p times m$ 的 $L$，右位置做 $q times n$ 的 $R$，输出表为 $p times q$ 的 $L M R^T$。]

*证明。* 将 $M$ 按每个格子拆为 $e_i e_j^T$ 的线性组合。上式对每一项成立，再用分配律合起来即可。公式只取决于整张表，因而换一个拆法也不会改变结果。

#note[换基公式里的逆矩阵负责改写同一个输出。这里的转置负责让第二个位置也接受一个作用。合班甚至可以损失信息，$L$ 根本没有逆。]

#sec("2.13",[如何把两根线合成三人共享])

让 $A,B$ 共享一个号码 $i$，让 $B,C$ 独立共享一个号码 $j$。中间人 $B$ 把两个号码配成一个行号，按 $00,01,10,11$ 排列。把 $e_i tensor e_j$ 的四格按这个次序竖排，记所得四维列向量为 $E_(i j)$。例如 $E_(0 1)=(0,1,0,0)$。现在按 $A,B,C$ 分成三个位置，全部情形是

$ Y=sum_(i,j=0)^1 e_i tensor E_(i j) tensor e_j. $

如果不改变 $A,C$ 的号码，想让三个人拿到同一个号码，就得删去 $i neq j$ 的项。中间人 $B$ 同时知道 $i,j$，正好能做这件事。把四种输入依次列出，所需输出就是 $e_0,0,0,e_1$。按表示定理，将输出排成列。

$ M=mat(1,0,0,0;0,0,0,1). $

把 $M$ 作用在第二个位置。$01,10$ 对应的项里出现了零向量，整项消失。只剩 $000$ 与 $111$，这正是 $D_(A B C)(2)$。若把两个零向量误写成 $e_0$，就会多出 $001$ 与 $100$。

刚才只改动了中间一个位置。如果每个位置都可以各自作线性变换，从一个给定张量能得到哪些张量？我们给这种关系取个名字。

#result("定义 2.10")[在每个地点各取一个线性映射，把每格对应的基向量分别送到新向量，取这些新向量的张量积，乘上原来那一格的系数，最后把各项相加。若这样能将 $Y$ 变成 $X$，就说 $X$ 是 $Y$ 的一个*限制*，记 $X ≼ Y$。]

不动的地点使用恒等映射。若再从 $X$ 做出 $W$，把各地点的两个矩阵依次相乘，就从 $Y$ 做出了 $W$。这证明了限制关系的传递性。若每处用的矩阵都可逆，就可逆向操作，记 $X ≃ Y$。

#sec("2.14",[收缩与矩阵乘法的由来])

第 2.13 节保留了中间人的号码。若只想要两端的表，又该怎么做？把原来的两行筛选矩阵左乘 $mat(1,1)$，得到 $mat(1,0,0,1)$。现在相同的号码对贡献数 1，不同的贡献数 0。中间的输出只占一维，可以省写。

把两根线换成任意表 $U,V$，规定 $U$ 有 $r$ 列，$V$ 有 $r$ 行。固定两端的号码 $a,c$，中间的 $i,j$ 原可分别选择。只留相等的组合就给出

$ sum_(i,j) u_(a i)[i=j] v_(j c)=sum_(i=0)^(r-1) u_(a i)v_(i c). $

方括号内条件成立时值为 1，否则为 0。这样配对两个指标并求和叫*收缩*。右边就是 $(U V)_(a c)$。你从“先后做两个映射”和“让中间的两个号码配对”得到了同一种乘法。

#sub[一项能省多少次乘法]
把第 2.12 节合班前的订单 $M=u v^T$ 乘单价 $x$。用四个格子各乘一次，需四次乘法。按 $u(v^T x)$ 算也要四次。若有 100 个班、20 种文具，且每组清单相同，先算一份清单的总价 $v^T x$，需 20 次乘法。再乘各班的组数 $u_i$，需 100 次。一共 120 次，而逐格算需要 2000 次。

这里把 $u,v$ 当作已经给出的数据，只数标量乘法。下一章会问，给你一张普通的表，需要几份这样的清单？

#sec("2.15",[普通和、直和与张量积])

设 $A,B$ 都是矩阵。相加会让两张表在同一个格子里相遇。若想保留来源，就把两表放在互不交叠的行和列里。这样得到*直和*。

$ A op B=mat(A,0;0,B). $

第三种办法，是让两个选择同时发生。行号、列号分别配对，得到张量积，又称矩阵的克罗内克积。

$ (A tensor B)_((i,k),(j,l))=a_(i j)b_(k l). $

拿 $I_2$ 和 $I_3$ 试一次。它们的普通和没有定义，直和给 $I_5$，张量积按字典顺序排好给 $I_6$。如果两边都是 $I_2$，直和和张量积巧合地都等于 $I_4$，很容易让人误会。

#sub[多于两个地点]
张量积让每个地点的号码各自配对。全体参与地点 $I$ 上的直和让每处都分出第一块、第二块，只有全部落在同一块的格子才可能非零。所以对共享号码有

$ D_I (a) op D_I (b) ≃ D_I (a+b), $
$ D_I (a) tensor D_I (b) ≃ D_I (a b). $

两个张量大小相同时，各处把两块中同名的基向量都送到一处，就得到 $X+Y ≼ X op Y$。若只在部分地点分块，我们会写明。留意固定的地点集合，尤其是没有参与某个号码的地点。

#fresh()
#metadata(none)<ix-2.15-1>
#sub[同一个张量积，为什么有时排成一列]

拿回 $u=(2,3),v=(4,5)$。第 1.7 节算过它们的张量积。现在把两支向量看成只有一列的矩阵，再按本节公式乘一次。动手前先猜一下，答案有几行？

若 $u$ 是班级人数，$v$ 是每人的购买量，记账时通常用班级作行号 $i$，商品作列号 $j$。若要把整张订单交给一个人，让他对四格一起操作，就把 $(i,j)$ 配成他的一个号码，按 $00,01,10,11$ 排。

$ mat(8,10;12,15) quad <-> quad vec(8,10,12,15). $

注意数字 12 的位置。按从 0 开始的编号，原先它在行号 1、列号 0 的那一格，现在行号叫 $10$，从上数是第三个。两支列向量各只有一列，原来的列号只能配成 $00$，因此用矩阵的克罗内克积公式算出来，恰好只有右边这一列。

#note[两边都记录四个乘积 $u_i v_j$。排成两行两列时，两个下标分开读。并到同一个地点时，两个下标合在一起读。只要记住配对次序，随时能还原。]

第 2.13 节中，$B$ 同时持有 $i,j$，可以用一个四列矩阵核对两个号码。若号码分属两人，把表抄成一列并不会改变限制的定义。两人仍须各自对自己的号码做线性变换。

#fresh()
#metadata(none)<ix-2.15-2>
#sub[把一行和一列放在一起]

单位矩阵里 0 和 1 太多，看不出格子里的数是怎样算出来的。换两张小表试试。

$ A=mat(1,2), quad B=mat(3;4). $

要算 $A+B$，第一张表的第二列在第二张表里找不到对应的一列，算不下去。直和允许把第二张表另放在右下角。第一张占一行两列，第二张占两行一列，空处补零，得到

$ A op B=mat(1,2,0;0,0,3;0,0,4). $

张量积要给一行配两行，给两列各配一列，所以结果只有两行两列。行号依次是 $(0,0),(0,1)$，列号依次是 $(0,0),(1,0)$。每对号码中，前一个查 $A$，后一个查 $B$。

比如右下角的格子，行号是 $(0,1)$，列号是 $(1,0)$。分别取两对号码的第一个数，得到 $A$ 的第 0 行第 1 列，那里写着 2。分别取第二个数，得到 $B$ 的第 1 行第 0 列，那里写着 4。相乘得 8。其余三格也这样查，

$ A tensor B=mat(1 dot 3,2 dot 3;1 dot 4,2 dot 4)=mat(3,6;4,8). $

*试一试*　普通矩阵乘法 $A B$ 又是多少？行与列对齐，相乘以后还要加起来，得到只有一个元素 $1 dot 3+2 dot 4=11$ 的矩阵。要判断一道题该用哪种运算，先看它要求保留哪些下标，哪些下标要拿来求和。

#sec("2.16",[同一张表，三种换基公式])

一张 $2 times 2$ 的表可能表示一个映射、一个张量，或者一个双线性打分规则。要换一组基，先说清楚这张表记录的是什么。记新坐标为 $u,v$，旧坐标为 $x=R u,y=S v$，其中 $R,S$ 可逆。

*映射。* 旧规则是 $y=A x$。代入，得到 $S v=A R u$。新矩阵为 $S^(-1) A R$。

*二阶张量。* 若新坐标表是 $N=u v^T$，旧表就是 $M=(R u)(S v)^T=R N S^T$。把任意张量拆成外积之和，同样成立。所以

$ N=R^(-1) M (S^(-1))^T. $

*双线性规则。* 现在规则输入两个向量，输出一个数。第 1 章的加权和写成 $x^T F y$。代入后得到 $u^T R^T F S v$。所以新系数表是 $R^T F S$。

#sub[只换长度单位就能区别三者]
令 $R=S=2I_2$，旧表都取 $I_2$。新矩阵依次是 $I_2,I_2/4,4I_2$。恒等映射换单位仍是恒等。两支向量的坐标都减半，它们的外积就缩小到四分之一。若总分要保持不变，计分的系数反而得变成四倍。

#note[读公式时先写出向量和坐标的关系，再推导哪一侧需要逆或转置。光记一个“矩阵换基公式”会漏掉对象的用途。]

#fresh()
#sub[两边改用不同的单位]

上例中 $R$ 与 $S$ 恰好相同，调换二者，答案也不变。这次取 $R=2I_2,S=3I_2$。把换基公式遮住，只用单位之间的关系来算一算。

#sub[一　有一个输入，一个输出]
输入 1 个新单位相当于 2 个旧单位。旧规则原样送出 2。输出每 3 个旧单位折成 1 个新单位，最后读到 $2/3$。所以新矩阵是 $(2/3)I_2$。试把 $2/3$ 写成 $3/2$，再查一遍刚才的 1 个新单位，错处立即暴露。

#sub[二　改写给定的张量]
旧的 $I_2$ 可以写成 $e_0 tensor e_0+e_1 tensor e_1$。同一支旧向量改用更大的单位记录，左边数字除以 2，右边数字除以 3。每一项的系数都除以 6。新坐标表是 $I_2/6$。

#sub[三　输入两份坐标，给出一个分数]
双方各报自己的第一个新单位。代回旧计分表，左边拿 2、右边拿 3，分数是 $2 times 3=6$。新表必须直接让这两个 1 算出 6，所以是 $6 I_2$。

#note[判断之前先用一句话说出哪些量是给定的，哪些量是算出的。三个问题的旧表一模一样，单凭它的数字猜不出应当套用哪一条公式。]

#fresh()
#metadata(none)<ix-2.16-2>
#sub[不再只换单位，把一根轴斜过来]

若只改变各坐标轴的单位，换基矩阵是对角矩阵，漏写转置也得出相同的结果。现在选

$ R=mat(1,1;0,1), quad S=I_2. $

下图只画与 $R$ 对应的那个空间，左图画旧基，右图画新基。青色的第一支基向量保持原样。看橙色的第二支，怎样从右图的两支向量得到左图的 $e_1$？
#sketch(286,102,((27,81,113,81,gray),(27,81,27,5,gray),(27,81,86,81),(27,81,27,22,warm),(164,81,263,81,gray),(164,81,164,5,gray),(164,81,223,81),(164,81,223,22,warm),(223,22,223,81,gray)),((86,81,sea),(27,22),(223,81,sea),(223,22)),((13,10,[$e_1$]),(84,88,[$e_0$]),(231,18,[$e_0+e_1$]),(219,88,[$e_0$]),(33,43,[旧基]),(175,29,[新基])))
#figcap("图 2-3")[右图中沿灰色竖线的位移等于 $e_1$，也就等于橙色向量减去青色向量。]

旧表仍为 $I_2$。表示映射时，第一处的新基向量就是输入。把它们送过去，答案按列记，所以新表是 $R$。

若表示给定的二阶张量，写成 $e_0 tensor e_0+e_1 tensor e_1$。由图可知，第一处的旧 $e_1$ 在新基下的坐标为 $(-1,1)$。第二处没有换基。因此新表的两列分别是 $(1,0)$ 和 $(-1,1)$，即 $mat(1,-1;0,1)$。

若表示双线性规则，只查一格。把左边的新第二支与右边第一支配对，旧数量积是 1。所以新表的左下角必须是 1。$R$ 的左下角为 0，用它就错了。完整答案是 $R^T$。

#result("自己检验")[将新坐标 $(1,2)$ 代入左边，右边取 $(3,4)$。左边的旧坐标是 $(3,2)$，分数应为 17。用 $R^T$ 得 17，若错用 $R$ 则得 15。]

#fresh()
#sub[一个错误的公式，怎么也能验算成功]

某同学记得，左边要乘 $R^(-1)$，右边要乘 $S^(-1)$。手边没有书，他写下 $N=R^(-1) K S^(-1)$，想找一组数检验。若两组基都只改变单位，逆矩阵是对角阵。转置前后完全一样。这样的例子试一百遍也查不出漏掉的转置。

把右边第二支基向量斜过来。取

$ R=S=mat(1,1;0,1), quad K=mat(1,2;0,1). $

算到 $R^(-1) K=mat(1,1;0,1)$ 时，先停笔。右侧若直接乘 $S^(-1)$，新表是单位阵。怎样只算一个数就知道出了问题？

#sub[用新表还原旧表]

假如新表真是 $I$，按外积逐项换回，旧表应是 $R I S^T$。它的左上格等于 $(1,1)$ 与 $(1,1)$ 的数量积，得到 2。可题目明明写着 1。

回到 $x y^T$。右边的新列是 $S^(-1)y$，横放时必须把整列转置，因子次序也跟着反过来。补回转置得

$ N=mat(1,1;0,1) mat(1,0;-1,1)=mat(0,1;-1,1). $

这次 $R N S^T=K$。你可以先核对左上格，再核对其余三格。

#note[挑验算数据时，先想自己最可能漏掉哪一步，再让这一步确实改变答案。这里只检验转置。若要检查有没有交换两组基，还得让 $R$ 和 $S$ 不同。]

#sec("2.17",[离开数表　用矩阵平移多项式])

你也许会想，矩阵是在表里发现的，离开表还有什么用？我们来做一道根本没给表的题。给你一个次数不超过 2 的多项式 $f(t)$，包括零多项式。把里面的 $t$ 全部换成 $t+1$，得到 $g(t)=f(t+1)$。如果连续做十次，系数会怎么变？

任何一个这样的多项式都可以唯一写成 $a+b t+c t^2$。所以 $1,t,t^2$ 是一组基，坐标是列 $(a,b,c)$。代换保留加法和数乘，因而只要看三支基向量的去向。

$ 1 mapsto 1, quad t mapsto 1+t, quad t^2 mapsto 1+2t+t^2. $

把三列系数排好，作用一次就得到

$ M=mat(1,1,1;0,1,2;0,0,1), quad M vec(a,b,c)=vec(a+b+c,b+2c,c). $

连做十次是 $M^(10)$。先不要硬乘！直接代入 $t+10$，从三支基向量的去向读出

$ M^(10)=mat(1,10,100;0,1,20;0,0,1). $

用 $f(t)=t^2-2t$ 检查，系数从 $(0,-2,1)$ 变为 $(80,18,1)$。直接展开 $(t+10)^2-2(t+10)$，结果一致。

#note[把 10 换成任意正整数 $n$，就得到一般幂公式。若把平移改成 $f(t) mapsto f(t)+1$，零多项式被送到 1，原来的办法就用不上了。]
#sec("2.18",[综合练习　把一条新规则写成矩阵])

已知线性映射 $F$ 把 $(1,1)$ 送到 $(3,1)$，把 $(1,-1)$ 送到 $(1,5)$。能把两个输出直接排成矩阵吗？试一下，若第一列是 $(3,1)$，它就声称 $(1,0)$ 被送到 $(3,1)$。题目可没这样说。

把两个已知输入相加再除以 2，得到 $e_0$。相减再除以 2，得到 $e_1$。对输出做同样的事，读出

$ F(e_0)=vec(2,3), quad F(e_1)=vec(1,-2). $

所以矩阵是 $mat(2,1;3,-2)$。拿原来的两个输入验算，恰好给出题设的两个结果。只用这两次验算就够，因为它们张成整个平面。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s2.5",[2.5 线性映射的矩阵表示])[给定两边的标准基，矩阵存在且唯一。三次实验的例子说明输入能否张成空间很关键。]

#scope("书内证明","s2.8",[2.8–2.9 线性方程])[像判定解是否存在，核给出任意两解之差。方阵只验一侧逆的理由见 3.3。]

#scope("书内证明","s2.12",[2.12–2.16 线性作用与换基])[由单格张量推出两处的作用公式。分别推导映射、二阶张量、双线性规则的换基公式，题 23 证明总分不变。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(2,1,false)[取 $A=mat(1,2,-1;0,3,2)$。分别按行和按列求 $A vec(2,1,3)$。试找一个标准输入，让输出恰为 $(-1,2)$。]

#drill(2,2,false)[若 $C$ 为 $4 times 2$，$B$ 为 $3 times 4$，$D$ 为 $2 times 3$，给出 $B C$、$D B C$、$C B$ 的大小或说明为什么不能乘。]

#drill(2,3,false)[已知 $F(x,y)=(x-2y,3x)$，$G(u,v)=2u+v$。先算 $G(F(x,y))$，再用矩阵乘法复核。]

#drill(2,4,false)[给定 $a=(1,-2)$、$b=(3,4)$。写出 $a b^T,b a^T,a^T b$。哪些可以与 $I_2$ 相加？]

#drill(2,5,false)[映射 $T(x,y)=(x+y,2x+2y,x-y)$。写出矩阵，求像与核，再判断 $(3,6,1)$ 和 $(3,5,1)$ 各有几个原像。]

#drill(2,6,false)[对 $A=mat(1,2;2,4)$，求 $A x=(5,10)$ 的所有实数解。若要求两个分量均为非负整数，还剩几组？]

#drill(2,7,false)[用解方程的方法给 $A=mat(1,2;1,3)$ 找逆。把 $A$ 的左下角改为 $3/2$，为何原方法卡住了？]

#sub[概念辨析]

#drill(2,8,false)[$T(x,y)=(x+1,y)$ 与 $U(x,y)=(x,y+x y)$ 各自是否线性？若只知道零输入和两支标准输入的输出，可能漏掉哪个反例？]

#drill(2,9,false)[沿用第 2.13 节的三人场景。中间人 $B$ 若把号码不相等的基向量送到 $e_0$，或送到零向量，两种做法各会给总表留下什么？单查输入 $01$。]

#drill(2,10,false)[取 $A=mat(1,2;3,4)$ 和 $B=vec(1,-1)$。逐个检查 $A+B,A B,A op B,A tensor B$，写出有定义的结果。再把最后一式中的两个因子交换。]

#drill(2,11,false)[有人说若 $B A=I$ 就一定能从任意输出恢复唯一输入。写出一个最小的非方阵例子，指出“任意”和“唯一”究竟哪里出了问题。]

#drill(2,12,false)[给 $M=mat(2,3;4,5)$，左位置做 $L=mat(1,1)$，右位置做 $R=mat(1,2;0,1)$。分别算出正确结果与漏掉转置的结果。哪个数字能最快暴露错误？]

#drill(2,13,false)[令 $x=R u,y=S v$。对映射 $y=A x$，有人把换基公式中的 $R,S$ 交换了。只用单位矩阵的非零倍数作换基矩阵，构造反例。为什么同一办法检验不出另两种公式有没有交换 $R,S$？]

#fresh()
#sub[方法选择]

#drill(2,14,false)[下面三小题故意使用同一张旧表 $K=mat(1,2;0,1)$ 和同一对换基矩阵 $R=mat(1,1;0,1),S=mat(1,1;-1,0)$。先考虑线性映射。旧输入为 $x=R u$，旧输出为 $y=S v$，且 $y=K x$。怎样直接由 $u$ 算 $v$？]

#drill(2,15,false)[仍用第 14 题的 $K,R,S$。几对向量的外积之和在旧基下是 $K$。两边分别换到新基，求新坐标表 $N$。有位同学算出 $mat(1,0;1,1)$。不用重算整张表，挑一个格子判定他的答案。]

#drill(2,16,false)[仍用第 14 题数据。裁判给两名选手的旧分数是 $x^T K y$。双方只报 $u,v$，怎样计分？用 $u=e_1,v=e_0$ 验算。]

#drill(2,17,false)[若 $f(t)$ 次数至多为 2，写出 $f(t) mapsto f(2t-1)$ 的矩阵。有人让你把这个操作连做两遍，怎样避开九项逐格乘法？]

#drill(2,18,false)[两张表 $U=mat(1,2;0,1)$ 与 $V=mat(2,1;1,0)$ 在中间相接。只让中间号码不同的项留下，再撤去中间人。结果是 $U V$ 吗？怎样只改中间一步？]

#sub[独立证明]

#drill(2,19,false)[证明只要 $A$ 和 $B$ 在某一组基的每支向量上输出相同，就有 $A=B$。若在一组相关向量上输出相同，结论必定失败吗？]

#drill(2,20,false)[给出 $A x=b$ 的两组不同解 $u,v$。证明还有无穷多组解。若把“实数解”换成“非负整数解”，给出只剩两组解的例子。]

#drill(2,21,false)[证明对任意两个同阶可逆方阵 $A,B$，有 $(B A)^(-1)=A^(-1) B^(-1)$。为什么次序恰好反过来？]

#drill(2,22,false)[若 $L M R^T$ 对所有外积 $M=u v^T$ 都为零，证明它对所有同样大小的矩阵为零。还能证明 $L$ 或 $R$ 至少一个是零矩阵吗？]

#drill(2,23,false)[设 $F$ 是双线性打分规则的系数矩阵，$M$ 是同样大小的配对系数表。定义总分为 $sum_(i,j) F_(i j) M_(i j)$。证明按第 2.16 节同时改写两张表，总分不变。提示，先只用一个外积。再令 $F=M=K$，用第 14 至 16 题的数据核对总分。]
#go(2)

#start(3,[矩阵的秩与张量展平])

同一张订单表，三种商品的价格都可以变动。要保存所有可能的账单，能不能只存两列？先看下面三列，试用前两列表示第三列。

$ M=mat(1,2,5;2,1,4;3,3,9). $

把三列依次记为 $a,b,c$。猜想 $c=x a+y b$，前两行就要求 $x+2y=5$，$2x+y=4$。解出 $x=1,y=2$。还剩一件事。第三行也得满足 $3x+3y=9$。代进去，果然成立。

给第一、二、三种商品标价 $p,q,r$，总价这一列就能写成

$ p a+q b+r c=(p+r)a+(q+2r)b. $

先把三种单价归并成两个数，再乘两列。若第三列最后一格改成了 10，第三列就不能按这个办法省下。因为前两行已把 $x,y$ 确定了，按这两个系数算出的末项仍是 9。

#sub[可能只需一列吗]
若只要一列，$a,b$ 都是它的倍数。看看两个向量的前两项，$(1,2)$ 和 $(2,1)$ 不成比例。这就排除了一列。于是能生成所有输出的最少方向数恰好为 2。

对任意矩阵，能生成全部输出的最少向量个数怎样求？如果两个人各选出一组线性无关的列，都足以表示全部输出，他们选出的列数一定相等吗？

#sec("3.2",[子空间的基与维数])

订单表的输出相加，等于先把单价相加再计算的结果。单价同时翻倍，输出也翻倍。这种运算下仍留在原集合内的性质，在几何中也很常见。过原点的平面内，两支向量相加仍在平面内，乘任意实数也留在平面内。把平面平移到不经过原点的位置，连乘以零这一步都过不了。

#result("定义 3.1")[在 $RR^m$ 里，包含零向量且对加法、数乘封闭的集合叫线性子空间。子空间的一组基中向量的个数叫作它的*维数*，记 $dim$。只含零向量的子空间以空集为基，维数为 0。]

有两个问题。每个子空间都有基吗？选不同的基，数目会不会改变？

*关键事实。* 若有 $r$ 支向量就能张成一个空间，在里面任取 $r+1$ 支向量，它们一定相关。为何这里比生成向量的数目多一支就够了？

例如，已知 $u,v,w$ 都能用 $a,b$ 表示，设
$ u=a+b, quad v=a-b, quad w=3a+b. $
想找一组不全为零的系数，使 $x u+y v+z w=0$。代进去，只要
$ x+y+3z=0, quad x-y+z=0. $
令 $z=1$，两式相加给出 $x=-2$，再代回得 $y=-1$。这里不必假定 $a,b$ 无关。无论它们有没有别的关系，让两个系数都等于零总能达到目的。

#fresh()
#metadata(none)<ix-3.2-1>
#sub[为什么换一组基，维数也不会变]

一般地，把待考察的 $r+1$ 支向量分别用原来的 $r$ 支向量表示。要让这 $r+1$ 支向量的线性组合为零，只需让原来每一方向的总系数为零。这给出含 $r+1$ 个未知数的 $r$ 个齐次线性方程。所谓齐次，是说每条方程的右端都是零。附录 A 用消元证明存在非零解。

现在证明子空间有基。从空集出发，每次在子空间中挑一支还不能拼出的向量。为什么添进去仍然无关？对所选向量的个数作归纳。空集线性无关。假定旧的一组无关。若新的一组有某个组合等于零，且新向量的系数非零，移项再除以这个系数，就用旧向量拼出了新向量，矛盾。所以新系数是零，其余系数也全是零。

整个 $RR^m$ 用 $m$ 支标准基就能张成，因而至多添 $m$ 次，停下时恰好得到子空间的基。若手上已有一组无关向量，从它们出发继续添，也能扩成基。

若两组基各有 $r,s$ 支，用上面的事实得 $s<=r$。互换两组的地位又得 $r<=s$，所以 $r=s$。可见维数只与子空间有关，与基的选择无关。

#fresh()
#metadata(none)<ix-3.2-2>
#sub[四个未知数里可以随意指定几个？]

有四个数，只把其中两个运算结果告诉你。要还原这四个数，还得问我几个问题？先看我告诉你的是哪两个结果。

$ x_1+2 x_2=7, quad x_3=5. $

我们从 $x_0$ 编号。你也许会怀疑漏写了 $x_0$。它确实没有出现，正好可以任意指定。第一式里还可以任选 $x_2$，但选完就不能再选 $x_1$ 了。令 $x_0=s,x_2=t$，全部解是

$ (s,7-2t,t,5)=(0,7,0,5)+s(1,0,0,0)+t(0,-2,1,0). $

等号右边先写了一个解。后两项说明，怎样从这个解出发改变输入，同时保持两个输出不动。让 $s$ 增加 1，只有第一个数改变。让 $t$ 增加 1，第三个数多 1，第二个数少 2，两处的影响正好抵消。

*试一试*　如果我告诉你的第二条消息改成 $2x_1+4x_2=14$ 呢？

这回 $x_3$ 也可以随意指定了。第二条消息可以从第一条算出来，实际上只给了一个限制。

#note[两次都写了两个等式，可自由指定的数却从两个变成了三个。把等式右边的数也看作可以变动的输出。第一次两个输出可以独立指定，第二次只能指定一个。两例中，能独立指定的输出数加上解中自由取值的参数数目，都等于 4。这是巧合吗？]

#sec("3.3",[秩与线性方程的自由度])

矩阵 $A$ 的每个输出都是其各列的线性组合，每个这样的组合也能当作输出。所以它的像就是各列的张成空间，叫列空间。像里有 $A 0=0$，两个输出的线性组合 $a A u+b A v=A(a u+b v)$ 仍是输出。核也含零向量，若 $A u=A v=0$，同一等式又给出 $A(a u+b v)=0$。所以像和核都是子空间。

#result("定义与定理 3.2")[设 $A$ 有 $n$ 列。矩阵的*秩*是像的维数，记作 $rk A$。则
$ rk A+dim Ker A=n. $]

*证明。* 从左往右读列。零列直接跳过，哪怕它是第一列。还没有选列时，空和也能给出零向量。其余各列，凡能由已选各列拼出的就跳过，否则选入。最后选出了列空间的一组基，设有 $r$ 列。解 $A x=0$ 时，任意指定跳过的 $n-r$ 列的系数。把这些项移到右边，所得向量仍在列空间，故选中各列的系数存在且唯一。

依次把一个自由系数设为 1，其余自由系数设为 0，得到 $n-r$ 组解。看自由系数就知道它们无关。任何解都能用它们拼出，因为拼对了自由系数，其余系数就被唯一确定。它们构成核的基，证毕。

#sub[检查第一节的订单]
$c=a+2b$，所以 $-a-2b+c=0$。核由 $(-1,-2,1)$ 张成。把第三种单价加一元，同时把前两种各减一元、两元，三个班的账单全都不变。这里 $2+1=3$，与列数相符。

#fresh()
#metadata(none)<ix-3.3-1>
#sub[回到第二章，只验一个乘积够不够]

第二章留下了一个问题。给定方阵 $A,B$，都为 $n$ 行 $n$ 列，且 $B A=I_n$。要证明 $A B=I_n$，先试着在 $B A=I_n$ 两边左乘 $A$。

$ A B A=A. $

接下来从右边“约掉 $A$”行吗？只有知道 $A$ 能约掉时才行。比如令 $A$ 是一张零表，$X A=Y A$ 对任何 $X,Y$ 都成立，怎么能推出 $X=Y$ 呢？

#sub[想约掉一个矩阵，究竟需要什么]
刚得到的等式作用在 $x$ 上，给出 $A B(A x)=A x$。我们已经知道 $A B$ 会把像里的每个向量送回自身。要证明它对整个空间都这样做，只差证明像就是整个空间。

由 $A x=0$ 可得 $x=B A x=B 0=0$，所以核只有零向量。维数公式说明 $rk A=n$。像是 $RR^n$ 里一个 $n$ 维子空间，只能是整个空间。否则再加一支像外的向量，就得到 $n+1$ 支无关向量。

因此任意 $y$ 都可写成 $A x$，于是 $A B y=A B A x=A x=y$。证毕。

#note[上一章抄写两份的矩阵也没有非零核，秩是 1。可是它的输出空间有两维，最后一步就断了。这正好指出“方阵”用在了哪里。]

#sec("3.4",[秩分解与最少项数])

本章开头的计算还可以写成

$ M=mat(1,2;2,1;3,3) mat(1,0,1;0,1,2). $

左表收集选出的列，右表的每一列记录原来那一列怎么拼。按中间指标拆开，这个乘积就是两个外积之和。

#result("定理 3.3")[矩阵的秩等于把它写成简单张量之和所需的最少项数。零矩阵用空和表示。]

若 $rk M=r$，挑出列空间的一组基 $u_1,...,u_r$。把每一列写成这组基的线性组合，按行收集每支基向量前的系数，分别记为 $v_1^T,...,v_r^T$。于是 $M=sum_(i=1)^r u_i v_i^T$。

反过来，若找到 $s$ 个外积表示 $M$，每一列都在这 $s$ 支左向量张成的空间中。由上一节的选取办法，维数至多为 $s$。所以不可能少于 $r$ 项。

#sub[为什么行秩等于列秩]
转置会把 $u_i v_i^T$ 变为 $v_i u_i^T$。转置两次回到原表，两边的最少项数相等。因此 $rk M^T=rk M$，用行算维数也行。

算 $m times n$ 表乘向量，若秩分解已给出，分两步直接计算需要 $r(n+m)$ 次标量乘法。只有这个数小于 $m n$ 时，这种比较才保证节省。

#sec("3.5",[局部操作怎样影响秩])

若订单表只有两种基本清单，合班以后可能需要三种吗？把 $M=sum_(i=1)^r u_i v_i^T$ 代进第二章的双边作用公式，

$ L M R^T=sum_(i=1)^r (L u_i)(R v_i)^T. $

每个外积最多产生一个非零外积。于是 $rk(L M R^T)<=rk M$。若 $L,R$ 都可逆，再用逆矩阵做一遍便有反向不等式，两秩相等。选取一个班、删去一列也都是线性操作，但可能使秩严格变小。

#result("两点判据")[对任意两个地点上的矩阵 $X,Y$，有 $X ≼ Y$ 当且仅当 $rk X<=rk Y$。]

*充分性如何证明？* 若 $rk Y=r>0$，写 $Y=U V^T$，其中两表都只有 $r$ 列。若 $U$ 的列相关，则 $rk Y=rk(U V^T)≤rk U<r$。对 $Y^T=V U^T$ 同样推理，故两表各自的列都无关。要把 $Y$ 化成 $I_r$，只须分别把这两组列送到标准基。

先处理 $U$。按第 3.2 节把它的列扩成一组基，保留原来各列在最前面，得到方阵 $P$。这些列能唯一拼出每个向量，故 $P$ 可逆。先用 $P^(-1)$ 求出坐标，再只保留前 $r$ 个。这个操作的矩阵是

$ L=mat(I_r,0)P^(-1), quad L P=mat(I_r,0). $

只看前 $r$ 列就有 $L U=I_r$。同理可找到 $R$ 使 $R V=I_r$，所以 $L Y R^T=(L U)(R V)^T=I_r$。

从 $I_r$ 删去多余的行和列，得到 $I_s$，其中 $s=rk X$。再用 $X$ 的秩分解便得到 $X$。若目标为零，直接把任一侧映成零即可。

#note[三个地点时，把两人放在同一边运算可能给他们额外的能力。两点判据不能原样搬过去。]

#sec("3.6",[直和与张量积的秩])

先拿两张表的普通和来试。$I_2$ 和 $-I_2$ 各有秩 2，相加却等于零。一般地，把两份外积分解接起来，至多得到两者项数之和。于是

$ rk(A+B)<=rk A+rk B. $

直和把输出分开。选取第一块的列空间基，末尾补零。再取第二块的基，开头补零。两组一起张成全部输出，且不可能互相抵消，因为它们占不同的坐标。所以

$ rk(A op B)=rk A+rk B. $

最后求张量积的秩。设 $A,B$ 的秩为 $r,s$，先假定二者都非零。上一节证明过，$A$ 和 $I_r$ 可以用局部映射互相得到，$B$ 与 $I_s$ 也行。能把两次操作合成一次吗？取尺寸相合的矩阵 $L,K$。积 $(L tensor K)(A tensor B)$ 在行号 $(i,k)$、列号 $(j,l)$ 上的格子是
$ sum_(p,q)L_(i p) K_(k q) A_(p j) B_(q l)=(L A)_(i j)(K B)_(k l). $
最后一步把关于 $p,q$ 的两份和分开。故左边的两项操作可以并成一次。右边同理，转置也只需各自交换行列。正反两次比较便给出

$ rk(A tensor B)=rk(I_r tensor I_s)=r s. $

任一表是零时，上式两边都是零。

#sub[别把两种乘法混起来]
$A=mat(1,0;0,0)$，$B=mat(0,0;0,1)$。两者的秩都是 1。普通矩阵乘积 $A B=0$，而 $A tensor B$ 有且仅有一个非零格，秩为 1。要读出是哪种乘法，先看中间指标究竟被求和消去，还是配成了新号码。

#sec("3.7",[张量展平与切割秩])

三个人各有一个下标，矩阵却只有行和列。能把原表的各页相加吗？先看一例。图中每根线表示一个独立的二值号码，每个点下方写出该处能看到的号码。请先看中间的 $B$。

#sub[第一步　谁看得见哪个号码]
#sketch(285,68,((24,27,142,27),(142,27,260,27)),((24,27),(142,27),(260,27)),((20,6,[$A$]),(138,6,[$B$]),(257,6,[$C$]),(78,11,[$i$]),(197,11,[$j$]),(9,42,[$a=i$]),(114,42,[$b=(i,j)$]),(243,42,[$c=j$])))
#figcap("图 3-1")[$B$ 同时看到 $i,j$，因此 $b$ 有四种取值。]

#sub[第二步　把三个人的表逐页画出来]
用 $a$ 找行，$b$ 找列，$c$ 选页。把 $i,j$ 依次取为 $00,01,10,11$，得到四个非零格子。下图中的浅色底只供追踪，四个格子的值都等于 1。

#grid(columns:(1fr,1fr),column-gutter:7pt,[
#figcap("图 3-2")[第 0 页　$c=0$]
#tab3(5,[$a$],[$00$],[$01$],[$10$],[$11$],[$0$],spot(1),spot(0),spot(0),spot(0),[$1$],spot(0),spot(0),spot(3),spot(0))
],[
#figcap("图 3-3")[第 1 页　$c=1$]
#tab3(5,[$a$],[$00$],[$01$],[$10$],[$11$],[$0$],spot(0),spot(2),spot(0),spot(0),[$1$],spot(0),spot(0),spot(0),spot(4))
])

试把两页互换，再把两页相加。总和完全一样，原表却变了。可见直接相加把页号弄丢了。我们需要让页号留在某个地方。既然行列的名字由我们起，能不能把页号写进列名？

#fresh()
#sub[第三步　给每个格子写一个新地址]

先让中间人 $B$ 独占行号，$A,C$ 的号码依次拼成列号。原表里每个格子 $(a,b,c)$ 都搬到 $(b,(a,c))$。请对照上页的底色，先找第二行的原列号和原页号。

#tab3(4,[原行 $a$],[原列 $b$],[原页 $c$],[新地址（行，列）],
[$0$],[$00$],[$0$],track([$(00,00)$],r:1),
[$0$],[$01$],[$1$],track([$(01,01)$],r:2),
[$1$],[$10$],[$0$],track([$(10,10)$],r:3),
[$1$],[$11$],[$1$],track([$(11,11)$],r:4))

比如 $a=0,b=01,c=1$ 落在行 $01$、列 $01$。你也能倒过来读，拿到行号就知道 $b$，把列号拆开就得到 $a,c$。

#tab3(5,[$b$ 与 $a c$],[$00$],[$01$],[$10$],[$11$],
[$00$],spot(1),spot(0),spot(0),spot(0),
[$01$],spot(0),spot(2),spot(0),spot(0),
[$10$],spot(0),spot(0),spot(3),spot(0),
[$11$],spot(0),spot(0),spot(0),spot(4))
#figcap("图 3-4")[切割 $B | A C$。阴影格子按原来的顺序落到了主对角线上。]

得到的是四阶单位矩阵，秩为 4。请数一数，总共有 $4 times 4=16$ 格，与上页 $2 times 4 times 2=16$ 格相等。零格子也逐一搬过来了。

#note[要是把两条号码串按整数相加，$01$ 和 $10$ 都会给出 1。这里的拼接保留顺序，这是能够倒推的原因。]

#fresh()
#metadata(none)<ix-3.7-2>
#sub[第四步　改换切割，四个 1 会移到哪儿]

图中橙线左边的 $A$ 独占行号，$B,C$ 共同给出三位列号 $b c$。刚才那个格子 $(0,01,1)$ 的新地址成了 $(0,011)$。先遮住下面的表，试着给另外三个 1 找位置。

#sketch(275,63,((32,26,136,26),(136,26,240,26),(81,3,81,55,warm)),((32,26),(136,26),(240,26)),((27,6,[$A$]),(131,6,[$B$]),(235,6,[$C$]),(19,39,[行号]),(159,39,[合成列号])))
#tab3(9,[$a$],[$000$],[$001$],[$010$],[$011$],[$100$],[$101$],[$110$],[$111$],
[$0$],spot(1),spot(0),spot(0),spot(2),spot(0),spot(0),spot(0),spot(0),
[$1$],spot(0),spot(0),spot(0),spot(0),spot(3),spot(0),spot(0),spot(4))
#figcap("图 3-5")[切割 $A | B C$。仍有 16 格，每个非零格仍有自己的来处。]

为什么 $001$ 这一列全为零？若 $b=00$，中间人说右边线的号码为 0。若 $c=1$，右端却说是 1。二人互相矛盾，无论 $A$ 写什么都没有用。

现在才把全零列删掉。留下 $000,011,100,111$ 四列。

$ mat(1,1,0,0;0,0,1,1). $

前两列都等于 $e_0$，后两列都等于 $e_1$，秩为 2。

#result("判断")[改换切割时，格子总数和每一格的值全都保留下来了。改变的是哪些格子排在同一行、哪些排在同一列。矩阵的秩恰好依赖这些关系。]

#fresh()
#metadata(none)<ix-3.7-3>
#sub[为什么展平能排除一种转换]

#result("定义 3.4")[把有限地点集分成非空两组 $S$ 与 $S^c$，叫作一次*切割*。把 $S$ 里的下标按序合成行号，其余下标合成列号，叫这次切割的*展平*。所得矩阵的秩叫切割秩 $r_S (T)$。]

同一边内部的地点换个次序，只会把行或列重新排列。交换两边，就把矩阵转置。第 3.4、3.5 节告诉我们，这些操作都不改变秩。把一个地点从一边移到另一边则未必如此。

怎样把三个人各自的动作带到展平后的矩阵上？以 $A | B C$ 为例。若三人分别用 $L,M,N$，右边合在一起的人怎样处理号码对 $(b,c)$？把两支基向量分别送到 $M e_b,N e_c$，再把它们做张量积即可。这样得到的矩阵就是 $M tensor N$。

于是，原来的展平表若为 $W$，操作后的表就是

$ L W (M tensor N)^T. $

这恰好是第 2.12 节的公式。多添几个人同理。由双边操作不增加矩阵秩，得

$ X ≼ Y quad ==> quad r_S (X)<=r_S (Y). $

#sub[马上拿来排除一个方案]
只有 $A B$ 一根线，哪怕它带一百万种号码，切开孤立的 $C$，仍只有一行，秩为 1。三人共享一个比特在同一刀的秩是 2，故这个方案一定失败。若单独隔开 $A$，原表的秩可达一百万，便看不出矛盾了。

#fresh()
#metadata(none)<ix-3.7-4>
#sub[先列出跨过切割的号码]

四个地点 $A,B,C,D$ 共享四个彼此独立的号码。怎样把“谁知道哪个号码”和“这个号码有多少种取值”分别记下来？

给号码编号为 $1,2,3,4$。把知道第 $j$ 个号码的地点合在一起，记作集合 $I_j$，把这个号码可取的值的个数记作 $d_j$。考虑下面的安排。

$ I_1&={A,B},      & d_1&=2, \
  I_2&={A,C,D},    & d_2&=3, \
  I_3&={B,C},      & d_3&=5, \
  I_4&={C,D},      & d_4&=7. $

把 $S={A,B}$ 放在左边，剩下的 $C,D$ 放在右边。第 1 个号码只在左边出现，第 4 个只在右边出现。现在问，若两边各填一份记录，合起来时有哪些号码需要核对？

第 2 个要核对。右边的 $C,D$ 虽然各记了一次，但它们记的是同一个数，左边只需知道这个数是三种取值中的哪一种。第 3 个也要核对，有五种取值。把需要核对的号码的*编号*收在一起，得到 $J={2,3}$。两项合起来有

$ product_(j in J) d_j=d_2 d_3=3 times 5=15 $

种可能。大写的 $product$ 读作“连乘”，下方的 $j in J$ 告诉你要乘哪几项。这里 $S$ 里装的是地点，$J$ 里装的是编号。

*试一试*　若只把 $A$ 留在左边，$J$ 怎样变？这时需要核对第 1、2 个号码，共有 $2 times 3=6$ 种可能。接下来要证明，这样数出来的恰好是展平的秩。

#sec("3.8",[独立共享号码的切割公式])

一边内部有一个二值号码，另一个三值号码跨越两边。列只需记三值号码，行还要记一个二值号码。把合法的行、列留下来，表是

$ mat(1,0,0;0,1,0;0,0,1;1,0,0;0,1,0;0,0,1). $

后三行重复前三行，秩为 3。把三值改成 $d$ 值，就会出现上下两份 $I_d$。把内部的号码改成十值，会有十份副本，秩仍然是 $d$。

#result("定理 3.5")[设 $Y$ 由若干独立共享张量 $D_(I_j)(d_j)$ 做张量积得到。对给定切割，把同时触及两边的号码编号收集为 $J$。则
$ r_S (Y)=product_(j in J) d_j. $
没有跨边号码时，空乘积规定为 1。]

*证明。* 单独看第 $j$ 个号码。若它跨边，每边内部都得全相同，删去零行零列后恰好是 $I_(d_j)$。若只在一边出现，另一边只有一种取值，展平是个非零行或列，秩为 1。所有号码独立选时，固定行列后所得系数就是各份系数的乘积，故总展平只比各个展平的张量积差一次排列。用第 3.6 节的乘法公式即得结论。

同一个号码即使被十个人看到，也只在乘积中出现一次。数的是可以独立挑选的号码。

// HISTORY 3
#fresh()
#metadata(3)<hist3>
#metadata(3)<gauss>
#story([张量史　·　第 3 章　/　1],[高斯的测量工作],1)

沿纬线向东走一度，在赤道上走得远，还是在北纬六十度走得远？经度的变化量相同，路程却可能不同。

1818 年，高斯受邀测量汉诺威地区，把这里的测量网与丹麦已有的网络接起来。他亲自参加测量，白天观测，晚上整理数据。相距很远的两个人，怎样才能让对方看清自己所在的位置？高斯还发明了一种用镜子反射阳光的仪器。远处的测量员可以对准那一点亮光。

高斯研究曲面时，关心过一类就地测量的问题。假定你只能贴着曲面走，怎样靠自己量得的长度了解这张曲面？拿球面试一试。左图是过两极的截面，先比较上下两条水平线的长度。右图把两条纬圈上各占一度的弧拉直，看看长度之比有没有变。

#sketch(314,132,(
 ..range(40).map(i=>(73+54*calc.cos(i*9deg),62+54*calc.sin(i*9deg),73+54*calc.cos((i+1)*9deg),62+54*calc.sin((i+1)*9deg),gray)),
 (19,62,127,62),(73,8,73,116,gray),(73,62,100,15.23,warm),(46,15.23,100,15.23),..range(10).map(i=>(73+19*calc.cos(i*6deg),62-19*calc.sin(i*6deg),73+19*calc.cos((i+1)*6deg),62-19*calc.sin((i+1)*6deg),warm)),
 (163,92,235,92),(163,45,199,45,warm),(163,86,163,98),(235,86,235,98),(163,39,163,51,warm),(199,39,199,51,warm)
),((73,62,ink),(100,15.23),(73,15.23,ink)),((39,70,[赤道]),(96,38,[$60 degree$]),(57,17,[$R/2$]),(108,66,[$R$]),(159,21,[北纬六十度的路程]),(159,69,[赤道上的路程]),(234,36,[同样一度]),(9,117,[从侧面看球的截面])))
#figcap("图 3-6")[左图的水平线段是纬圈的直径。右图把两段路拉直了比较。]

球半径是 $R$，纬度是 $phi$，纬圈的半径就是 $R cos phi$。沿它走一度，走过了周长的 $1/360$。北纬六十度的路程恰是赤道上的一半，因为 $cos 60 degree=1/2$。

如果地图只交给你经纬度的变化量，能算出走了多远吗？你还得追问一句，从哪里出发？

#cap[#link("https://mathshistory.st-andrews.ac.uk/Biographies/Gauss/")[高斯传，汉诺威测量]　#link("https://www.gutenberg.org/ebooks/36856")[高斯《曲面研究》英译本]]

#fresh()
#metadata(3)<metric>
#story([张量史　·　第 3 章　/　2],[黎曼的三个题目，高斯挑了哪一个],2)

1854 年，黎曼要在哥廷根取得大学授课资格。他准备了三个讲题，两个关于电学，一个关于几何。出乎黎曼的意料，高斯偏偏挑了几何。6 月 10 日，黎曼作了那场后来极有名的报告，把怎样量长度的问题带到了任意多个维度。

我们留在球面上。先避开两极，把球半径取为 1，角度改用弧度。假如你每秒经度增加 $u$，纬度增加 $v$，那么这一刻你有多快？上一页的计算给了向东的速度分量 $u cos phi$。沿经线走的是半径为 1 的大圆，所以向北的分量是 $v$。

两个方向在脚下垂直。用勾股定理，
$ "速率"^2=(cos phi)^2 u^2+v^2
=vec(u,v)^T mat((cos phi)^2,0;0,1) vec(u,v). $

分别让经度和纬度每秒增加 2 弧度，另一坐标保持不变。按列比较速率，哪一列随出发处改变？

#align(center,table(columns:3,stroke:0.4pt+gray,inset:5pt,fill:(i,j)=>if j==0 {pale},[出发处],[$(u,v)=(2,0)$],[$(u,v)=(0,2)$],[赤道],[速率 2],[速率 2],[北纬六十度],[速率 1],[速率 2]))
#figcap("表 3-1")[由赤道移到北纬六十度，只有向东的速率减半。]

在球面每一点，瞬时速度可用沿切平面的一支箭头表示，叫作切向量。上式的矩阵规定了两支切向量的内积。把同一支向量代入两次，就得到长度的平方。这样随位置给出的内积叫作*度量张量*。

#note[若把 $phi$ 取成北纬九十度，向东那一格变成了 0。北极的每条经线都经过同一点，“经度改变”已经不能表示一支独立的速度箭头。那里得另选坐标。]

#cap[#link("https://mathshistory.st-andrews.ac.uk/Biographies/Riemann/")[黎曼传，1854 年的讲演]　#link("https://maths.tcd.ie/pub/HistMath/People/Riemann/Geom/WKCGeom.html")[《论几何学的基础假设》英译]]

#fresh()
#metadata(3)<cauchy>
#story([张量史　·　第 3 章　/　3],[柯西把物体想象成切开的两半],1)

拿一块绷紧的橡皮片。用笔在上面画一条线，设想沿线把橡皮剪开。要使留下的那半块维持原样，沿切口每厘米得给它多大的力？把切口转四十五度，刚才的答案还管用吗？

十九世纪二十年代，柯西在研究连续物体时，需要描述一个切面两侧彼此施加的力。同一个点，切面可以有许多种朝向。用一个垂直于切面、长度为 1 的向量 $n$ 指出朝向，叫作*单位法向量*。下图用蓝绿色线段表示切口。看切口转动时橙色的法向怎样跟着转。

#sketch(312,97,(
 ..(0,105,210).map(a=>(a+6,6,a+89,6,gray)),..(0,105,210).map(a=>(a+6,72,a+89,72,gray)),
 ..(0,105,210).map(a=>(a+6,6,a+6,72,gray)),..(0,105,210).map(a=>(a+89,6,a+89,72,gray)),
 (47,6,47,72),(47,39,80,39,warm),(80,39,74,35,warm),(80,39,74,43,warm),
 (111,39,194,39),(152,39,152,12,warm),(152,12,148,18,warm),(152,12,156,18,warm),
 (224,6,290,72),(257,39,279,17,warm),(279,17,271,18,warm),(279,17,278,25,warm)
),((47,39,ink),(152,39,ink),(257,39,ink)),((23,79,[法向朝右]),(128,79,[法向朝上]),(233,79,[法向斜向上])))
#figcap("图 3-7")[三支箭头都与切口垂直。力的方向是否也如此？]

这里只借用经典力学的结论。在通常的连续介质模型中，固定位置和时刻，单位面积上的力 $t(n)$ 等于一张矩阵乘 $n$。这项结论要用力的平衡等条件，光凭画图推不出来。我们用二维的单位长度模型试算。

$ t(n)=mat(3,0;0,1)n. $

头两刀的答案是 $(3,0)$ 和 $(0,1)$。第三刀的 $n=1/sqrt(2) (1,1)$，算得 $t=1/sqrt(2) (3,1)$。请把它画上去。它比橙色箭头更朝右，沿切口方向也有分量。只报一个“拉力大小”，就把这件事漏掉了。

#cap[#link("https://mathshistory.st-andrews.ac.uk/DSB/Cauchy.pdf#page=13")[柯西传，弹性理论部分]　#link("https://csml.berkeley.edu/Notes/ME185.pdf#page=137")[伯克利讲义，切面上的力与应力张量]]

#fresh()
#metadata(3)<change>
#story([张量史　·　第 3 章　/　4],[两张表都是二阶，为什么换基不同],2)

刚才的两张表都有四个格子。假如它们恰好都是单位阵，能用同一条换基公式吗？请把坐标网的第二根轴推斜，取新基 $(1,0),(1,1)$，新坐标转回旧坐标的矩阵为

$ R=mat(1,1;0,1). $

*先来量长度。* 旧基是标准正交基。两支向量的新坐标分别是 $a,b$。要让它们的数量积保持原值，就得算

$ (R a)^(T)(R b)=a^T mat(1,1;1,2)b. $

试取旧向量 $(1,1),(1,-1)$。它们互相垂直，新坐标却是 $(0,1),(2,-1)$。如果还用单位阵打分，就会读到 $-1$。代入新表，第二行给出 $2-2=0$，与原来的数量积一致。

*再来看受力。* 我们把法向和力都当成向量，设想有个最简单的规则，输入什么向量就原样输出。若输入的新坐标是 $a$，输出的新坐标必然也是 $a$。果然，

$ R^(-1) I R=I, quad R^T I R!=I. $

力学公式中的法向必须是物理长度为 1 的向量。换了斜基以后，判断它的长度是否为 1，恰好要用这一页第一张新表。

#note[量长度的表要接收两支向量，给出一个数。把法向送到力的表接收一支向量，交还一支向量。二者都叫二阶张量。谈到应力还要说清采用哪种表示，若求的是力在指定单位方向上的分量，就又成了有两个输入的打分规则。]

#cap[#link("https://www.stat.uchicago.edu/~lekheng/work/acta.pdf")[Lim，张量在计算中的多种定义]　对照第 2.16 节]

#fresh()
#metadata(3)<letters>
#story([人物　·　第 3 章　/　5],[爱因斯坦收到了一封挑错的信],2)

1899 年，克莱因在帕多瓦遇见列维－奇维塔，邀他写一篇文章。第二年，列维－奇维塔和老师里奇合作发表了一篇长文。他们研究的问题比刚才换一次斜基难得多。如果每走一步，脚下的坐标架都在变，该怎样比较相邻地方的量？

这篇介绍“绝对微分学”的文章，十几年后到了一位急需它的读者手上。1912 年，爱因斯坦在寻找描述引力的数学工具，找老朋友格罗斯曼帮忙。格罗斯曼把这篇论文介绍给了他。后来，时空的度量和曲率张量都出现在广义相对论里。

1915 年春，列维－奇维塔对爱因斯坦当时那套引力理论中的一项证明提出异议。爱因斯坦在回信里承认，看到对方恰好挑中了自己下过大功夫的一处，着实有些吃惊。从三月到五月，两人来回写了二十多封信。到后来，爱因斯坦承认那项证明还不完整，并谢谢对方的耐心。

#sub[我们也来查一处“证明”]

下面是另编的小题。有人断言对所有可逆矩阵都有 $R^T=R^(-1)$。他试过旋转九十度、交换两根坐标轴、把第一根反过来，三次全对。三次计算都成立，有没有共同的原因？

试用上一页的斜基矩阵 $R$。$R^T R$ 的右下角是 2，与单位阵不同。原来的三个例子都保持了直角和单位长度，斜基却不满足这个条件。

#cap[#link("https://mathshistory.st-andrews.ac.uk/Biographies/Levi-Civita/")[列维－奇维塔传]　#link("https://link.springer.com/article/10.1007/s00283-026-10560-z")[帕多瓦的论文与 1915 年通信]　#link("https://physicstoday.aip.org/features/arch-and-scaffold-how-einstein-found-his-field-equations")[苏黎世笔记研究]]

#fresh()
#metadata(3)<whitney>
#story([张量史　·　第 3 章　/　6],[把一次双人合作交给一张表],3)

有一条路可以暂时避开曲面和坐标系。拿两个数对 $x=(a,b),y=(c,d)$，让甲算出 $a c+b d$，乙算出 $a d-b c$。丙的任务还没决定，只知道他的规则对两边分别线性。你只准收一次数据。先交哪几个数，才能等丙想好了再答？

只交甲乙的两个答案，怎么样？把表中两行的甲、乙两列逐一比较，再看最后一列。

#align(center,table(columns:5,stroke:0.4pt+gray,inset:5pt,fill:(i,j)=>if j==0 {pale},[$x$],[$y$],[甲],[乙],[丙想要 $a c$],[$(1,0)$],[$(1,0)$],[1],[0],[1],[$(0,1)$],[$(0,1)$],[1],[0],[0]))

甲乙都分不清这两次，丙却要不同的答案。干脆把 $a c,a d,b c,b d$ 全都交给他。凭什么说这就够了？设他的规则叫 $B$，把 $x=a e_0+b e_1$ 和 $y=c e_0+d e_1$ 分别拆开，
$ B(x,y)&=a c B(e_0,e_0)+a d B(e_0,e_1) \
&quad + b c B(e_1,e_0)+b d B(e_1,e_1). $
右边是四个乘积的线性组合。丙只要决定四个系数就行。若他想要几个输出，每个输出各写一行即可。附录 A.4 还要追问，这张表上的线性规则能有两种吗？

这就是张量积的一种用途。先把对两边分别线性的问题，变成对一张表线性的问题。1938 年，惠特尼在研究阿贝尔群时专门讨论了张量积。那里可以做加法，却未必能除以任意非零整数。这里选用实向量做实验，让同样的分配律容易看清。

#cap[#link("https://celebratio.org/Whitney_H/article/219/")[惠特尼论文目录，第 76 项]　#link("https://www.claymath.org/wp-content/uploads/2025/05/Asok-ms.pdf#page=84")[从群到模的张量积，历史注记]]

#fresh()
#metadata(3)<hitch>
#story([张量史　·　第 3 章　/　7],[两页表能一起省掉一项吗],3)

若丙的要求已经确定，还有必要做完四次乘法吗？先试着分解一张两页的表。早在 1927 年，希区柯克就研究过怎样把张量写成若干乘积之和。把一个三阶张量写成 $u tensor v tensor w$ 这样的简单张量之和，至少需要几项？第 6 章会把这个数叫作*张量秩*。以下都用实数。

把第三个下标固定成 0 和 1，分别看到
$ A=mat(0,1;1,0), quad B=mat(1,0;0,0). $

非零格是 $010,100,001$，逐格写只要三项。隔开任何一个下标，展平的两行都独立，秩是 2。一次展平排除了用一项做完。可三刀都只报 2，到底能不能用两项？

假定能。看一项 $u tensor v tensor w$，它的两页分别是 $w_0 u v^T,w_1 u v^T$。只要一项，两页就只能用同一张秩一表的倍数。允许两项，两页便都得从同一对秩一表拼出来。

$A,B$ 独立，已经占满了两个维度。这对秩一表最多张成二维空间，于是它们张成的空间恰好等于 $A,B$ 张成的空间。反过来，两张秩一表也都得写得成下面的样子。
$ a A+b B=mat(b,a;a,0). $

行列式是 $-a^2$。要让秩等于 1，就得有 $a=0$。剩下的全是 $B$ 的倍数，无法选出两张线性无关的秩一表。

#note[这个张量的秩是 3，每次展平的秩却只有 2。要同时表示两页，还得让它们共用同一组秩一矩阵。]

#cap[#link("https://doi.org/10.1002/sapm192761164")[希区柯克《多元式分解为乘积之和》，1927 年]]

#fresh()
#metadata(3)<algorithm>
#story([张量史　·　第 3 章　/　8],[三项为什么恰好值三次乘法],3)

把上页的 $A,B$ 当成两种打分规则。第一名选手交 $x=(a,b)$，第二名交 $y=(c,d)$，我们要同时报出

$ x^T A y=a d+b c, quad x^T B y=a c. $

请把 $(a+b t)(c+d t)$ 展开。我们要的正好是一次项系数和常数项，连二次项都不要了。有没有希望只乘两次？

先订清楚算法的规则。两边各自随意作线性组合，再把左边的一个结果和右边的一个结果相乘。这算一次。最后可以把算出的乘积任意线性组合。加减和乘固定常数暂不收费。图中请从左向右看，中间只乘一次，得数怎样同时用于两个输出？

#sketch(305,94,((62,16,127,42),(62,70,127,42),(151,42,221,16,warm),(151,42,221,70,warm)),((62,16,ink),(62,70,ink),(221,16),(221,70)),((6,9,[$u^T x$]),(6,63,[$v^T y$]),(129,34,[$times$]),(229,9,[$times w_0$]),(229,63,[$times w_1$]),(96,75,[两边只相乘一次])))
#figcap("图 3-8")[同一个乘积，用两种权重分给两个输出。]

乘积 $(u^T x)(v^T y)$ 中 $x_i y_j$ 的系数是 $u_i v_j$。乘上各自的权重，给两页的贡献就是 $w_0 u v^T,w_1 u v^T$，合起来是一个简单张量。反过来，拿到任意一项 $u tensor v tensor w$，照图走一遍就能把它算出来。两个方向都通，所以在这套规则下，最少乘法次数恰好就是张量秩。

上一页已经替我们证明，两次做不到。三次呢？分别算 $a d,b c,a c$ 就行。把两个输出换成矩阵乘积的所有格子，同样的道理仍然适用。第 6 章会讲施特拉森怎样打破看似省无可省的八次乘法。

#cap[#link("https://theoryofcomputing.org/articles/gs005/gs005.pdf")[布拉泽，快速矩阵乘法与双线性算法]　#link("https://www.stat.uchicago.edu/~lekheng/work/tensors.pdf")[Lim，张量与双线性复杂度]]

#fresh()
#metadata(3)<border>
#story([张量史　·　第 3 章　/　9],[两次乘法离正确答案有多远],4)

才证明了两次不够，恰好有人交来一份只乘两次的答案。我们查查他算了什么。先选定一个很小的正数 $h$，然后算

$ P=a c, quad Q=(a+h b)(c+h d). $

他交出的两个结果是 $(Q-P)/h$ 和 $P$。别急着说他多做了除法，数 $h$ 是事先选好的，乘固定系数 $1/h$ 不收费。真正的问题要把括号打开才看得见。
$ (Q-P)/h=a d+b c+h b d. $

只差了最后一项。取 $a=2,b=3,c=5,d=4$。正确的一次项系数为 $8+15=23$。看表中 $h$ 每缩小十倍，误差怎样变化。

#align(center,table(columns:4,stroke:0.4pt+gray,inset:5pt,fill:(i,j)=>if j==0 {pale},[$h$],[$1/10$],[$1/100$],[$1/1000$],[交来的答案],[32.2],[31.12],[31.012],[多算的部分],[1.2],[0.12],[0.012]))

第一张系数表的右下角从 0 变成了 $h$，第二张表丝毫没动。能用两次乘法算出的表，可以和原表任意接近。可是把 $h$ 直接改成 0，整套算法却要除以零。

#note[张量的*边界秩*是能逐格逼近它的张量所需的最小秩上界。这里它恰好为 2。若用一项逼近，第一张表的行列式一直是零。四个格子分别趋于原值时，行列式也该趋于零，可 $det A=-1$。]

比尼等人在 1979 年把近似计算用于研究矩阵乘法的复杂度。再往后，施特拉森研究许多份任务一起做的代价。请把这两个问题分开记。此页让误差变小，第 8 章让份数增多。第 9 章再来考察系数 $1/h$ 的大小。

#cap[#link("https://theoryofcomputing.org/articles/gs005/gs005.pdf#page=25")[近似算法的历史]　#link("https://doi.org/10.1515/crll.1988.384.102")[施特拉森，张量的渐近谱，1988 年]]

#fresh()
#metadata(3)<recent>
#story([张量史　·　第 3 章　/　10],[几何怎么又回来了],5)

前面研究球面时，度量张量用来计算长度。在张量分解问题中，通常只关心系数。现在给每个下标指定一个地点，两个地点间的距离会影响矩阵的秩吗？

把甲、乙各自的牌号作为行号、列号。只许两人的牌号相同，就得到单位阵 $I_2$。把乙从离甲一米处移到三米处。图中每段线右侧列出对应的表。比较两行，哪些数值发生了变化？

#sketch(314,92,((21,16,79,16),(21,58,195,58)),((21,16),(79,16),(21,58),(195,58)),((5,9,[甲]),(86,9,[乙]),(5,51,[甲]),(202,51,[乙]),(38,21,[1 米]),(90,63,[3 米]),(235,4,[$mat(1,0;0,1)$]),(235,46,[$mat(1,0;0,1)$])))
#figcap("图 3-9")[两点距离变为三倍，两个矩阵却完全相同。]

如果铺设一条二值线，费用与长度成正比，第二幅图就要花第一幅图的三倍。做两份呢？两份独立号码合成四种取值，秩从 2 变到 4。费用只翻一倍。距离乘以秩的二进制对数，在这两次比较中都给出了所需的费用。

难题在于，三个或更多地点时，已经没有一对固定的端点，也没有唯一的一刀。能否给复杂的张量也规定读数，既记住地点，又和已经学过的张量运算相容？这正是后面几章的问题。

2026 年 11 月，OpenAI 公布了关于欧氏空间里张量渐近谱的工作。12 月的一批研究稿又把整除、分母和通常的误差一起带进来。本书按这些稿件来讲。高斯那一页要度量的是球面上的路。这里要量的是共享同一个号码的地点相隔多远。

#cap[#link("https://github.com/openai/math/blob/main/history.md")[两次公告与版本记录]　#link("https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026")[算术张量几何原稿]]
// ENDHISTORY

#sec("3.9",[综合练习　从切割秩反推原料])

三角形三条边 $A B,B C,C A$ 分别有一个独立号码，取值数为 $a,b,c$。单独隔开 $A,B,C$ 得到的秩依次为 12、18、24。怎样反推？

$ a c=12, quad a b=18, quad b c=24. $

前两式相乘再除以第三式，得 $a^2=9$。取正值得 $a=3$，再得 $b=6,c=4$。把三个数代回去，每一刀都对。

若三次都是 2，就会推出 $a^2=2$。因为取值数必须是整数，仅靠三条独立线的原始张量就无法恰好得到这三个秩。允许做限制时，第 2.13 节已经用两根线做出了三人共享。可三个地点直接共享一个比特就有这样的三个秩。因此，问题里关于原料的假设很要紧。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s3.2",[3.2–3.3 维数、秩与核])[借助附录 A 的齐次消元证明基的存在及等势，用自由系数构造核的基，推出方阵一侧可逆即两侧可逆。]

#scope("书内证明","s3.4",[3.4–3.6 两点的比较])[矩阵秩等于外积分解的最少项数。由此证明两点判据、直和与张量积的秩公式。]

#scope("书内证明","s3.7",[3.7–3.8 展平与切割秩])[证明局部操作不增加任何切割秩，独立共享号码的切割秩等于跨越切割的取值数之积。]

#scope("引用","cauchy",[张量史第 3 页 应力与法向])[连续介质的力学结论见该页所列讲义。推出线性关系需用受力平衡等条件，书中仅计算给定应力矩阵的作用。]

#scope("书内证明","hitch",[张量史第 7–9 页 两页矩阵])[例中张量秩为 3，边界秩为 2。最少乘法次数的比较限于文中规定的双线性算法。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(3,1,false)[给 $W=mat(1,0,2,3;0,1,1,1)$。指出一组列空间基和一组核的基。]

#drill(3,2,false)[矩阵 $mat(1,2,5;2,1,4;3,3,t)$ 在哪些 $t$ 下秩为 2？其余情形的核有多大？]

#drill(3,3,false)[设 $M$ 的三列为 $a,b,a-b$，其中 $a,b$ 无关。写出两个外积的分解，并给出核的一组基。]

#drill(3,4,false)[设 $A=mat(1,1;2,2)$，$B=I_3$。求直和与张量积的大小和秩，再求 $A op A$ 与 $A+A$ 的秩。]

#sub[概念辨析]

#drill(3,5,false)[第 3.7 节的原表中，零格子 $(1,01,0)$ 在两次展平后分别位于何处？为何作图时不能一开始就删去所有零列？]

#drill(3,6,false)[一张 $3 times 4$ 的表有三列两两不成比例，能推出秩至少为 3 吗？请构造一张表检验。]

#drill(3,7,false)[若 $L M R^T$ 与 $M$ 的秩相同，$L,R$ 一定都可逆吗？请找一个 $M$ 非零的例子。]

#sub[方法选择]

#drill(3,8,false)[$A B C$ 共享二值号码，$B C D$ 共享三值号码，$A D$ 共享五值号码，三者独立。求隔开 $A$、隔开 $B$、隔开 $A D$ 的三个秩。若要四人共享七值号码，刚算过的三刀中哪些能否决？]

#drill(3,9,false)[三角形的三条独立线给出三次切割秩 $6,10,15$，依次隔开 $A,B,C$。若改成 $6,10,14$，还可能吗？]

#drill(3,10,false)[给一张 $10 times 50$ 的秩 8 矩阵和已有的秩分解。按第 3.4 节的计数，直接乘向量与分两步乘各用几次乘法？若秩改成 9，怎样选？]

#sub[独立证明]

#drill(3,11,false)[给定 $A$，证明任意非零列向量 $u$ 与非零列向量 $v$ 满足 $rk(A u v^T)<=1$，并找出等号不成立的充要条件。]

#drill(3,12,false)[设 $A B$ 有定义，用两种办法证明 $rk(A B)<=min(rk A,rk B)$。一种办法不许用转置。]

#drill(3,13,false)[第 3.7 节两根线分别换成 $s,t$ 值。证明三次秩为 $s,s t,t$，要求直接看格子，不能援引切割公式。]
#go(3)

#start(4,[共享张量与凸包半周长])

还记得第二章核对号码的做法吗？在正三角形的两条边上各放一个二值号码，让公共顶点检查两个号码是否相同，就做出了三个人共享的一比特。若每条边长 1，每放一比特收一块钱，这一份花了两块。做一百份呢？

把这个办法重复一百次要花两百元。若把一百份合起来做，三条边都可以用，两百元还是最低的费用吗？

设 $A B,B C,C A$ 上依次有 $x,y,z$ 个独立比特。隔开 $A$ 要经过 $A B,C A$。由第三章，原料的切割秩是 $2^x 2^z$。目标的一百位可以有 $2^100$ 种取值，所以 $2^(x+z)>=2^100$，也就是 $x+z>=100$。图中的左下、上、右下三点分别是 $A,B,C$。沿三幅图的橙线各切一次，留意每一条边被切了几次。

#sketch(290,100,((18,78,58,9),(58,9,98,78),(98,78,18,78),(113,78,153,9),(153,9,193,78),(193,78,113,78),(208,78,248,9),(248,9,288,78),(288,78,208,78),(10,50,56,90,warm),(126,39,181,39,warm),(246,90,289,50,warm)),((18,78),(58,9),(98,78),(113,78),(153,9),(193,78),(208,78),(248,9),(288,78)),())
#figcap("图 4-1")[三次切割依次隔开 $A,B,C$，每条边恰好被切了两次。]

另两次切割给出 $x+y>=100$ 和 $y+z>=100$。三式相加，总价恰好算了两遍。所以总价至少 150 元，每份至少 1.5 元。

现在只得到了下界。平均费用能否任意接近 1.5 元，留到第 20 章讨论。这里的计算还假定每条线都传二值号码。换成三值号码，应该怎样计费？

#sec("4.2",[对数与号码容量])

把三个号码改写成二进制，可以用 $00,01,10$。还剩一个 $11$ 没用上。给每根三值线分配两位，线越多，空出的编码也越多。

试把十根三值线捆在一起。总共有 $3^10=59049$ 种号码串，介于 $2^15=32768$ 和 $2^16=65536$ 之间。十六个二进制位够用，十五个不够。每根平均要 1.6 位。把更多根线一起编码，这个平均数会趋近于多少？

*定义*　给定正数 $d$，使 $2^x=d$ 的实数 $x$ 叫作 $d$ 的以 2 为底的对数。写作 $log_2 d$，本书简写成 $log d$。指数函数连续、严格递增，值恰好遍及所有正数，所以这个 $x$ 存在而且唯一。

把 $a=2^u,b=2^v$ 相乘，就有 $a b=2^(u+v)$。这说明 $log(a b)=log a+log b$。反复使用，得到 $log(d^n)=n log d$。

#note[若要把 $n$ 根三值线的所有可能逐一编成等长的二进制串，设最少用 $m$ 位。由 $2^(m-1)<3^n<=2^m$ 得
$ log 3<=m/n<log 3+1/n. $
误差可以任意小。计算器的 $ln$ 是以 $e approx 2.71828$ 为底的自然对数。用它换底，$log 3=(ln 3)/(ln 2) approx 1.585$。]

换底的理由也值得试算。若 $d=2^x$，两边取自然对数，得 $ln d=x ln 2$。再除以非零数 $ln 2$，就得到上面的换底公式。

我们就把 $log d$ 叫作 $d$ 值线的*容量*。它按比特计量。单独一根三值线的号码若要定长写下来，仍得留两格。

#sec("4.3",[线长与容量的乘积])

在一条长 4 米的边上放一根三值线。若独立再放一根同样的线，共有 $3 times 3=9$ 种号码对。把它们重新编号，捆成一根九值线，总价应当不变。试算一下，

$ 4 log 3+4 log 3=4 log 9. $

在平面上，写 $A B$ 表示两点间的直线距离。若 $A=(a,b)$，$B=(c,d)$，由勾股定理，

$ A B=sqrt((c-a)^2+(d-b)^2). $

#note[*加权线长*　一根线的加权线长等于两端距离乘以它的容量。若距离用米量，容量用比特量，答案的单位就是米乘比特。多根独立的线逐根算，再把结果相加。]

*回到正三角形*　把三条边上各自的取值数换成正整数 $p,q,r$。要做出三人共享的 $n$ 比特，隔开 $B$ 就要 $p q>=2^n$。对数随输入增大而增大，故

$ log p+log q>=n. $

现在你能写出另外两句吗？另两句左边是 $log q+log r$ 和 $log r+log p$。把三句加起来，再除以 2，

$ log p+log q+log r>=3n/2. $

所以每份 1.5 元的下界对任意正整数 $n$ 都成立。就算某条边没有买线，也可以让那条边上的取值数等于 1，费用正好为零。

#sec("4.4",[三角形上的加权切割])

把三点挪成直角三角形，$A B=3,B C=4,C A=5$。依次把容量记为 $x,y,z$。仍要共享 $n$ 比特。这次总价是 $3x+4y+5z$。

三条切割不等式相加、除以 2 得到 $x+y+z>=3n/2$。暂时忽略三条边的长度差，给每条边至少按 3 元算，得到

$ 3x+4y+5z>=3(x+y+z)>=4.5n. $

这样低估了两条长边的费用。要把下界提高到多少才合适？试取 $x=y=z=n/2$。三条不等式都取等号，总费用为 $6n$。这说明只靠这些不等式，至多能证明下界为 $6n$。下面试着证明这个下界。

隔开 $A$ 得 $x+z>=n$，隔开 $B$ 得 $x+y>=n$，隔开 $C$ 得 $y+z>=n$。若分别乘非负数 $u,v,w$ 后再相加，先按列看每个变量的系数应当等于几。

#align(center,table(columns:4,inset:6pt,stroke:0.4pt+gray,align:center,[来源],[$x$],[$y$],[$z$],[隔开 $A$],[$u$],[0],[$u$],[隔开 $B$],[$v$],[$v$],[0],[隔开 $C$],[0],[$w$],[$w$],[希望合计],[3],[4],[5]))

第一列中 $x$ 的系数是 $u+v$，要凑出 $3x$ 就须让 $u+v=3$。另两列同理。

#fresh()
#metadata(none)<ix-4.4-1>
#sub[从三角形的边长求出切割的权重]

表里的三列给出三个方程。

$ u+v=3, quad v+w=4, quad w+u=5. $

第一式加第三式再减第二式，得 $2u=3+5-4=4$。代回得 $v=1,w=3$。三个乘数都非负，不等号的方向保住了。总价至少是 $(2+1+3)n=6n$。

把解写在各顶点旁的括号内。沿每条边把两端的权重相加，检查结果是否恰好等于边长。

#sketch(245,110,((60.5,91,125,91),(125,91,125,5),(125,5,60.5,91),(113,91,113,79,gray),(113,79,125,79,gray)),((60.5,91),(125,91),(125,5)),((23,89,[$A (2)$]),(132,89,[$B (1)$]),(132,1,[$C (3)$]),(86,96,[$3$]),(131,44,[$4$]),(74,35,[$5$]),(170,39,[下界 $6n$])))
#figcap("图 4-2")[例如斜边两端的权重之和是 $2+3=5$，对应原式中的 $5z$。]

这里的 $6n$ 仍只是下界。$x=y=z=n/2$ 满足切割条件，还需另行证明能否实现相应的张量转换。





换成任意三点，刚才的消元给出 $u=(A B+C A-B C)/2$。绕道不会比直达短，所以 $u>=0$。轮换字母可知另两个也非负。把三个方程直接相加就看得更清楚，

$ u+v+w=(A B+B C+C A)/2. $

原来每比特的下界恰好是三角形的半周长。若目标是共享一个 $d$ 值号码，各刀只须把 $2^n$ 换成 $d$，取对数后就把 $n$ 换成了 $log d$。这对九值号码同样有效。



















#sec("4.5",[凸包与半周长])

现在有四个地点。前三点构成三角形，第四点移到哪里会让周长增加？像在钉子外侧套上拉紧的橡皮筋那样，沿着点集最外层描出边界。下图两边用相同的三个顶点，灰线标出原来的斜边，橙点标出第四点。请比较橙点在内外时，哪几段还在边界上。

#sketch(300,115,((10,88,59,9),(59,9,142,88),(142,88,10,88),(165,88,214,9),(214,9,297,88,gray),(297,88,165,88),(214,9,283,26,warm),(283,26,297,88,warm)),((10,88,ink),(59,9,ink),(142,88,ink),(66,60),(165,88,ink),(214,9,ink),(297,88,ink),(283,26)),((38,100,[第四点在内部]),(198,100,[第四点在外部])))
#figcap("图 4-3")[左图边界不变，右图一条斜边被两条橙色线段代替。]

把橡皮筋围成的区域连同边界叫作这几颗钉子的凸包。下一页会给一个可以用代数检验的定义。对于平面上非空的有限点集 $I$，用 $Delta(I)$ 表示凸包周长的一半。若钉子排在一条直线上，橡皮筋往返一次，折半得到最远两点的距离。只有一个点便取 0。

*定义*　一个 $d$ 值号码由 $I$ 上的所有人共享，计 $Delta(I) log d$。若有若干个独立号码组成的张量 $Y$，第 $j$ 个号码由 $I_j$ 共享，取值数为 $d_j$，定义它的*几何代价*为

$ w(Y)=sum_j Delta(I_j) log d_j. $

点数更多时，为什么这样定义？第五章将用各方向的切割秩算出这个数，进而证明局部线性操作无法增大它。这里的起点和终点都要求由独立共享号码组成。

#sec("4.6",[凸组合与点的位置])

用坐标向量表示点。从 $X$ 向 $Y$ 走全程的 $t$ 倍，就到 $X+t(Y-X)=(1-t)X+t Y$。取 $0<=t<=1$，便走遍整条线段。

取 $A=(0,0),B=(4,0),C=(0,3)$。点 $P=(1,1)$ 在三角形里吗？要用三点的加权平均表示它，横坐标只由 $B$ 贡献，故 $B$ 的系数只能是 $1/4$。同理 $C$ 的系数是 $1/3$，剩下的 $1-1/4-1/3=5/12$ 分给 $A$。即

$ P=5/12 A+1/4 B+1/3 C. $

三个系数都非负，和为 1。前两项合成 $2/3 Q$，其中 $Q=5/8 A+3/8 B$。所以 $Q$ 从 $A$ 朝 $B$ 走了全程的 $3/8$，而 $P$ 从 $Q$ 朝 $C$ 走了全程的 $1/3$。先看底边上的橙线，再看 $Q C$。

#sketch(265,111,((24,96,144,96),(24,96,24,6),(24,6,144,96),(24,6,69,96,warm),(24,66,54,66,gray),(54,66,54,96,gray)),((24,96),(144,96),(24,6),(69,96),(54,66,sea)),((10,94,[A]),(149,92,[B]),(8,2,[C]),(67,99,[Q]),(60,59,[P]),(173,24,[$Q=(3/2,0)$]),(173,60,[$P=(1,1)$])))
#figcap("图 4-4")[先取 $Q=(3/2,0)$。从 $Q$ 走向 $C$ 的三分之一处正是 $P$。]

#fresh()
#metadata(none)<ix-4.6-1>
#sub[只要能写成三个顶点的线性组合就够了吗？]

还是图 4-4 的三个顶点。试试 $U=(3,1)$。沿用刚才的办法，横坐标给出 $B$ 的系数 $3/4$，纵坐标给出 $C$ 的系数 $1/3$。的确有

$ U=3/4 B+1/3 C. $

但这两个系数加起来已经是 $13/12$。要使三个系数的和为 1，留给 $A$ 的就只剩 $-1/12$。沿着底边和斜边分两次走的办法，哪一步出了问题？

从 $A$ 朝 $B$ 走到 $Q$，再从 $Q$ 朝 $C$ 走全程的三分之一，才有希望得到纵坐标 1。第二次走完，横坐标只剩 $Q$ 的三分之二。要使它等于 3，$Q$ 的横坐标就得是 $9/2$。这已经越过了 $B$！

#sub[如果刚好用完呢？]

把 $U$ 换成 $V=(2,3/2)$。这时两个系数各是 $1/2$，留给 $A$ 的是零。点 $V$ 就在边 $B C$ 的中点。要把边界也算进去，就得允许某些系数等于零。

*试一试*　点 $(2,1)$ 和点 $(2,2)$ 哪个在三角形里？固定横坐标为 2，留给 $C$ 的系数至多有 $1/2$，因而纵坐标至多为 $3/2$。第一个点在里面，第二个在外面。

#fresh()
#metadata(none)<ix-4.6-2>
#sub[怎样用代数描述凸包]

*定义*　一个区域内任取两点，连接它们的整条线段仍在区域内，就叫它*凸集*。包含给定各点的最小凸集叫作它们的*凸包*。最小的意思是，任何包含这些点的凸集都得把它整个包进去。

刚才用到的非负加权平均叫作*凸组合*，要求各项权重之和为 1。它们是否恰好给出整个凸包？把给定各点记作 $P_1,...,P_k$。取所有形如

$ sum_(j=1)^k t_j P_j, quad t_j>=0, quad sum_(j=1)^k t_j=1 $

的点。它们包含原来的点。连接两个这样的点，只须把两排系数也按同样比例混合，结果仍符合这两个条件，所以得到的是凸集。

具体地，两排系数分别为 $a_i,b_i$。在两点之间取比例 $t$，其中 $0≤t≤1$，第 $i$ 个新系数是 $(1-t)a_i+t b_i≥0$，所有新系数之和为 $(1-t)times 1+t times 1=1$。

反过来，丢掉零系数，每次把两项合成一项。比如把 $a A+b B$ 写成 $(a+b)Q$，其中 $Q=(a A+b B)/(a+b)$。每一步只在已有两点间连线。任何凸集只要包含原来的点，就得包含最后的结果。这便证明了最小性。

#note[归纳的起点是只含一个非零系数的情形，此时得到原来的一个点。每合并一次，非零系数的个数减少 1，经过有限步就回到这种情形。]

#fresh()
#sub[移动一点，哪段边界会被替换]

把 $A=(0,0),B=(4,0),C=(0,3)$ 固定住，让 $P$ 从 $(1,1)$ 开始向右走，纵坐标始终为 1。每一幅小图都画在同样的比例尺下。请对照右图的灰线和橙线，先认出哪些边需要重新计算。

#sketch(310,96,(
..range(3).map(i=>(9+105*i,72,89+105*i,72)),
..range(3).map(i=>(9+105*i,72,9+105*i,12)),
(9,12,89,72),(114,12,194,72),(219,12,299,72,gray),(219,12,299,52,warm),(299,52,299,72,warm)),((29,52),(167.333,52),(299,52)),((28,31,[$P$]),(171,34,[$P$]),(292,34,[$P$]),(10,79,[$x=1$]),(120,79,[$x=8/3$]),(231,79,[$x=4$])))
#figcap("图 4-5")[左图在内部，中图刚碰到斜边，右图原来的一条边被两段橙线取代。]

点 $P$ 移到哪里，半周长才开始增加？斜边 $B C$ 的方程为 $x/4+y/3=1$。代入 $y=1$ 解得 $x=8/3$。再往右，原来的直线段 $B C$ 被折线 $B P C$ 替代。右图中 $B P=1$，$P C=sqrt(20)$，原长 $B C=5$。半周长增加

$ (1+sqrt(20)-5)/2=sqrt(5)-2. $

想法也可以倒过来用。只许半周长增加 $0.2$，问 $P=(4,1)$ 行不行？比较 $sqrt(5)$ 与 $2.2$ 即可。两数为正，平方比较 $5>4.84$，所以不行。

#note[在中图里 $P$ 也已经是参与者，却没增加代价。先画出新边界，再确定周长的增量。]

#sec("4.7",[加入一个地点的增量])

一条东西向公路两端是 $A,C$，相距 10 千米。两端共享一个八值号码，几何代价为 $10 log 8=30$。如果让公路中点的 $B$ 也参加，橡皮筋长度不变。可要是 $B$ 住在北边的村子里呢？请比较左右两图中从 $A$ 经 $B$ 到 $C$ 的路程。左侧灰线是垂线，标出了村子与公路的距离。

#sketch(274,136,((32,113,120,113),(32,113,76,8),(76,8,120,113),(76,8,76,113,gray),(151,113,244,113)),((32,113),(76,8),(120,113),(151,113),(198,113),(244,113)),((21,117,[A]),(84,1,[B]),(123,117,[C]),(39,47,[$13$]),(106,47,[$13$]),(80,75,[$12$]),(52,118,[$5$]),(94,118,[$5$]),(146,118,[A]),(193,118,[B]),(241,118,[C]),(157,61,[换回公路中点])))
#figcap("图 4-6")[$A C$ 始终长 10 千米，只有经 $B$ 的那段路发生了变化。]

每段斜路长 $sqrt(5^2+12^2)=13$ 千米。由 $A$ 绕到 $B$ 再去 $C$，多走了 $13+13-10=16$ 千米。原来橡皮筋往返共长 20，现在一边仍长 10，另一边绕到村子，共长 36。半周长从 10 增至 18，只多了 8。八值号码有三比特，合计多付 $8 times 3=24$。

若 $B$ 在其他位置，同样的减法给出新增几何代价

$ ((A B+B C+A C)/2-A C) log d \
= (A B+B C-A C)/2 log d. $

你能从第 4.4 节认出这个数吗？前面的系数正是单独隔开 $B$ 时所用的乘数。只要 $B$ 在线段 $A C$ 上，绕路的差额就为零。

#sec("4.8",[综合练习　多组号码的凸包])

一个长 4、宽 3 的长方形，四角依次是 $A,B,C,D$。四人共享一个四值号码。另有一个八值号码只由 $A,C$ 共享。把它们一起做，能否说有 $4 times 8=32$ 种取值，所以总价是 $7 log 32=35$？

请先看看 $B$ 手里的号码有几种取值。他只参加第一组，手里只有四种。若按 35 计算，等于把第二个号码也交给了 $B,D$。原题有两个凸包，一个是整个长方形，一个只是长为 5 的对角线。逐个算得

$ w=7 log 4+5 log 8=29. $

若把长方形中心也加进两组，两个凸包都不动。可见计算时应按各号码的参与者分别取凸包。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s4.2",[4.2–4.3 容量])[对独立号码串作定长二进制编码，取整的代价平均每份不足 $1/n$ 比特。]

#scope("书内证明","s4.4",[4.4 三角形下界])[取三条切割不等式的非负线性组合，得到半周长乘容量的下界。此处未证明下界可达。]

#scope("书内证明","s4.6",[4.6 凸组合])[所有凸组合构成凸集，并且包含于每一个包含给定点集的凸集。]

#scope("书内证明","s4.7",[4.7 增加一处])[两点之间加入第三个共享地点时，几何代价的增量等于绕行多出的长度的一半乘容量。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(4,1,false)[一根五值线长 3，另一根四值线长 2。求总费用。把第一根的取值数翻倍，费用增加多少？]

#drill(4,2,false)[给 6 个相互独立的三值号码组成的整串作等长二进制编码，至少需要几位？把每个单独编号，浪费几位？若六处共用同一个号码，整串只需几位？]

#drill(4,3,false)[把第 4.8 节长方形上的八值号码从对角线改到长度 4 的一条边，再在同一边附加一个三值号码，保留四人共享的四值号码。分别和合并计价各算一次。]

#sub[概念辨析]

#drill(4,4,false)[只多加一个参与者，原号码的取值数不变，几何代价一定增加吗？给出增加与不增加的各一例。]

#drill(4,5,false)[若某方案的三次切割下界都是等号，已经证明方案可以实施了吗？请说明还欠什么。]

#drill(4,6,false)[令 $A=(0,0),B=(6,0),C=(0,4)$。把 $P=(2,2)$ 写成三点的加权平均。若把横坐标 2 改成 4，仍能找到非负且和为 1 的权重吗？]

#sub[方法选择]

#drill(4,7,false)[三边依次长 $5,5,6$，目标为 10 比特。直接把所有线都按最短边计价能得多大下界？再用加权法。]

#drill(4,8,false)[三点依次在同一直线的 0、2、7 处。算出三次切割的乘数，再实际用两根线做出三人共享的九值号码。验证用了两根线的做法正好达到下界。]

#sub[独立证明]

#drill(4,9,false)[在第 4.4 节的 $3,4,5$ 三角形里，只允许使用三条切割不等式与非负性。证明无法从这些条件推出大于 $6n$ 的下界。]

#drill(4,10,false)[把三条边长记为 $a,b,c$。若 $c>a+b$，方程 $u+v=a,v+w=b,w+u=c$ 还能解吗？还能用来把三个下界加起来吗？]
#go(4)

#start(5,[方向投影与切割积分])

在数轴的 0、2、5 处分别标出 $A,B,C$。$A B$ 之间用一根四值线，$B C$ 之间用一根二值线，总费用为 $2 log 4+3 log 2=7$。

如果只知道三点位置和每次切割的秩，还能算出总费用吗？下图只标出两道橙色切线和相应的秩。先看切线落在哪段空隙里，再试试沿空隙移动切线。

#sketch(290,78,((20,40,270,40),(70,7,70,60,warm),(220,7,220,60,warm)),((20,40),(120,40),(270,40)),((13,52,[$A$]),(115,52,[$B$]),(267,52,[$C$]),(25,12,[秩 4]),(232,12,[秩 2]),(15,66,[$0$]),(116,66,[$2$]),(269,66,[$5$])))
#figcap("图 5-1")[在 1 处隔开 $A$，在 4 处隔开 $C$。]

把第一刀挪到 1.9，左右两组一点没变，秩仍是 4。同理，从 2 到 5 的整个空隙里，得到的秩都是 2。把每段的长度乘以那里的对数秩，得

$ (2-0) log 4+(5-2) log 2=7. $

再添一根从 0 直达 5 的八值线。两刀的秩都乘以 8，取对数后两段各多 3。加权和增加 $2 times 3+3 times 3=15$，正好够付那根新线的钱。

一根线经过几个空隙，就在哪几个空隙付费。要把这个办法搬到平面上，先得想办法把散开的钉子排成一行。

#sec("5.2",[直线投影与宽度])

把尺子放在桌上，想象光从垂直于尺子的方向照来。每颗钉子都在尺子上留下一个影子。一条与尺子垂直的直线从左扫到右，每经过一个影子，两组地点的名单就变一次。图中三根灰色垂线的下端是投影。看看橙线分开了哪两组点。

#sketch(282,124,((15,100,269,100),(28,76,156,9),(156,9,243,56),(243,56,28,76),(28,76,28,100,gray),(156,9,156,100,gray),(243,56,243,100,gray),(106,7,106,109,warm)),((28,76),(156,9),(243,56),(28,100),(156,100),(243,100)),((14,60,[A]),(164,3,[B]),(250,43,[C]),(23,110,[$1$]),(152,110,[$4$]),(240,110,[$6$]),(55,16,[切口])))
#figcap("图 5-2")[三点的读数依次是 1、4、6。橙线隔开 $A$，移到 4 与 6 之间就隔开 $C$。]

把原点的影子定作零刻度。设尺子与水平轴的夹角为 $theta$，用长度为 1 的向量 $u=(cos theta,sin theta)$ 指出读数增加的方向。往右走 1，读数增加 $cos theta$。向上走 1，增加 $cos(pi/2-theta)=sin theta$。故点 $x=(a,b)$ 的读数为数量积

$ u dot x=a cos theta+b sin theta. $

在点集 $I$ 上，最大读数减最小读数，叫沿 $u$ 的*宽度*，记作 $b_u (I)$。沿两个空隙各切一次，三人共享的 $d$ 值号码两次都跨越切割。合计贡献

$ (4-1) log d+(6-4) log d=5 log d. $

这里的 5 就是宽度。中间的读数即使从 4 改成 5，合计也不变。若改变投影方向，两端的距离也会变。怎样综合不同方向的结果？

#fresh()
#metadata(none)<ix-5.2-1>
#sub[连续转动时，平均数怎样算？]

假想一台测量仪，每转过一小段角度就记一次读数。转半圈的过程中，头 $60°$ 一直显示 3，后 $120°$ 一直显示 6。平均读数是 $(3+6)/2$ 吗？

每隔 $1°$ 记一次，每次在这一度的正中间记。3 记了 60 次，6 记了 120 次，平均数为

$ (60 times 3+120 times 6)/180=5. $

把横轴画成转角，纵轴画成读数，分子恰好是两个长方形的面积之和。分母是总宽度。把角度换成弧度，半圈是 $pi$，前一段宽 $pi/3$，后一段宽 $2pi/3$。面积和总宽度都乘了同一个数，商仍然是 5。

#sub[用曲线下的面积算平均数]

如果读数随转角连续变化，记作 $f(theta)$，而且始终非负，我们把半圈等分成许多窄条。在每条里取一个读数当作长方形的高。每条宽度一样，所以读数的平均值仍等于这些长方形的总面积除以 $pi$。

等分数不断增加时，长方形总面积趋近曲线下的面积。这个极限称为*定积分*。用积分记下刚才的平均值，便是

$ 1/pi integral_0^pi f(theta) dif theta. $

积分号下面的 0 和上面的 $pi$ 说的是从哪里量到哪里，末尾的 $dif theta$ 说明按转角分小段。若一直显示 3，面积是 $3pi$，除完恰好得 3。下一步把读数换成线段的影长。

#sec("5.3",[单位线段的平均影长])

把线一端固定，在另一端拴一支笔。让它在单位圆上走半圈，记下笔尖横坐标的绝对值。这正是一根单位线在水平尺上的影长 $abs(cos theta)$。再走半圈，读数从头重复。

每隔 $60°$ 量一次，读数为 $1,1/2,1/2$，平均 $2/3$。别再把 $180°$ 算一遍，那是下一轮的开头。改成每隔 $30°$ 量一次，你会得到 $(2+sqrt(3))/6 approx 0.622$。下图以角度为横坐标，影长为纵坐标。先看线段转到直角时影长是多少，再比较曲线左右两半。

#sketch(285,96,((5,79,280,79,gray),(10,79,10,5,gray),..range(0,48).map(i=>(10+5.5*i,79 - 65*calc.abs(calc.cos(180deg*i/48)),15.5+5.5*i,79 - 65*calc.abs(calc.cos(180deg*(i+1)/48)) ))),((10,14),(142,79),(274,14)),((3,83,[$0$]),(129,83,[$pi/2$]),(270,83,[$pi$]),(109,9,[$abs(cos theta)$])))
#figcap("图 5-3")[角度用弧度表示。影长从 1 减到 0，再对称地增到 1。]

把半圈等分，每段挑一个读数作高，角宽作底。小长方形面积之和除以 $pi$，就是这些读数的平均。让每段越来越窄，得到曲线下的面积除以 $pi$。附录 B 从三角恒等式算出左半块面积是 1，右半块与它对称。于是

$ 1/pi integral_0^pi abs(cos theta) dif theta=2/pi. $

#note[长 $l$ 的线每次读数都乘 $l$，平均便是 $2l/pi$。因此把平均影长乘 $pi/2$，就把实际长度量回来了。以后把这一步叫作校准。]

#sec("5.4",[采样误差的上界])

单位线的准确平均约是 $0.63662$。前页三次采样给的结果偏大，六次采样又偏小。若不预先知道答案，怎样担保误差不超过百分之一？

固定尺子，把单位线的一端钉在原点，让另一端沿圆弧转过 $h$ 弧度。先比较图中两条橙线，一条是弦，另一条是弦在水平轴上的投影。再比较弦与圆弧的长度。

#sketch(294,104,((10,83,115,83,gray),(17,83,96,35),(17,83,63,4),(63,4,96,35,warm),(63,4,63,83,gray),(96,35,96,83,gray),(63,83,96,83,warm),..range(0,12).map(i=>(17 + 92*calc.cos((31.25+2.4*i)*1deg),83 - 92*calc.sin((31.25+2.4*i)*1deg),17 + 92*calc.cos((31.25+2.4*(i+1))*1deg),83 - 92*calc.sin((31.25+2.4*(i+1))*1deg),sea))),((17,83),(63,4),(96,35)),((4,85,[O]),(87,4,[弧长 $h$]),(46,89,[影长的变化]),(129,30,[影子移动的距离 ≤ 弦长]),(129,52,[弦长 ≤ 弧长])))
#figcap("图 5-4")[水平位移不超过弦长，弦长又不超过弧长。]

若端点先后的水平坐标为 $s,t$，影长的改变量是 $abs(abs(s)-abs(t))≤abs(s-t)$。弧长为 $h$，故角度相差不超过 $h$ 时，影长也相差不超过 $h$。这个估计在端点越过纵轴时仍成立。

把半圈等分成 $n$ 段，每段角宽 $h=pi/n$。在每段随意挑一个角度量影长。这一段上所有影长都落在读数上下 $h$ 的范围里，段内的平均也一样。把各段的平均再平均一次，误差至多仍是 $h$。

#note[*试算*　若要 $pi/n<0.01$，取 $n=315$ 就能保证。这个数只管够用，实际可能用更少的方向就达标。线长换成 $l$，上面的误差界也乘 $l$。]

若只在前半段添一千个方向，后半段仍只量一次呢？此时每次读数代表的角宽不同。应该让每段读数乘自己的角宽，加起来再除以 $pi$。同一个证明告诉我们，单位线的平均误差至多等于最大那一段的角宽。

#sec("5.5",[凸多边形的投影公式])

给每个钉子的坐标配上非负权重，权重之和为 1。先取加权平均再投影，与先投影再平均结果相同。平均读数一定介于最小和最大读数之间。由第 4.6 节，把钉子补成整个凸包，宽度不变。要从宽度算出周长，先沿图中蓝绿色的上边界走到最右端，再沿橙色的下边界返回。观察投影经过每个刻度几次。

#sketch(292,117,((19,59,86,8),(86,8,201,14),(201,14,268,47),(19,59,104,83,warm),(104,83,228,73,warm),(228,73,268,47,warm),(19,59,19,102,gray),(268,47,268,102,gray),(19,102,268,102)),((19,59),(86,8),(201,14),(268,47),(104,83),(228,73)),((34,1,[去]),(151,82,[回]),(11,106,[$a$]),(263,106,[$b$])))
#figcap("图 5-5")[从左端到右端有两条边界路线。影子沿着尺子从 $a$ 走到 $b$，再走回来。]

沿上边走时，影子会中途折返吗？在 $a,b$ 之间任选一个避开顶点读数的刻度，作一条垂线。凸性保证它在多边形内截出一段，只有两个边界交点。上下两条路线都得经过这个刻度，正好各占一次。若有折返，折返区间里就有刻度被重复经过。垂直于尺子的边影长为零。

所以全部边的影长之和为宽度的两倍。每条边影长每半圈重复，从哪儿开始量半圈都一样。对方向取平均，得

$ 2 times "平均宽度"=2/pi times "凸包周长". $

两边乘 $pi/4$，可见平均宽度乘 $pi/2$ 恰是 $Delta(I)$。凸包退化成一条线段或一个点时，直接量影子也得到同一结果。

#sec("5.6",[切割积分的定义])

现在换上一张任意的非零张量 $T$，地点集叫 $S$。仍用影子在 $1,4,6$ 的那张图，假设第一刀的秩是 4，第二刀是 8。这个方向上要记下

$ (4-1) log 4+(6-4) log 8=12. $

把 4 处的钉子挪到 6，第二段消失。第二次切割的秩即使很大，也要乘以零。投影重合时，先写谁的名字都不会影响结果。

有 $k$ 个地点，就把沿 $u$ 方向的读数从小到大排成 $s_1<=dots<=s_k$。把排在前 $j$ 位的地点与其余地点分开，所得的秩记作 $r_j$。相同读数随意排。定义

$ F_u (T)=sum_(j=1)^(k-1) (s_(j+1)-s_j) log r_j. $

为什么从 1 只加到 $k-1$？三个点只有两个空隙，最后一个用的是 $s_3-s_2$。若只有一个地点，空和算作零。非零张量展平成的矩阵还有非零格子，所以每个 $r_j$ 至少为 1。

#note[取 $u=(cos theta,sin theta)$，让 $theta$ 从 0 变到 $pi$。把 $F_u (T)$ 的平均乘回 $pi/2$，称作本书的*扫描值*，即按各方向的切割秩计算的积分。所以
$ C(T)=pi/2 dot 1/pi integral_0^pi F_u (T) dif theta. $]

#fresh()
#metadata(none)<ix-5.6-1>
#sub[投影的次序改变时，扫描的结果会跳变吗]

$A=(0,0),B=(2,0),C=(0,2)$。让 $A B$ 共享二值号码，$A C$ 共享独立的四值号码。图中从上到下逐次转动投影方向。橙点是 $B$，蓝绿色点是 $C$，左边标方向，中间一行用角度表示。各点下方标出它与 $A$ 的投影距离。请沿三行比较最右端是哪一点。

#sketch(300,147,((70,22,273,22,gray),(70,72,273,72,gray),(70,122,273,122,gray)),((70,22,ink),(250,22,warm),(205,22,sea),(70,72,ink),(229,72,sea),(229,68,warm),(70,122,ink),(205,122,warm),(250,122,sea)),((1,13,[$(4/5,3/5)$]),(1,62,[$45 degree$]),(1,113,[$(3/5,4/5)$]),(65,26,[$A$]),(190,26,[$C:1.2$]),(237,26,[$B:1.6$]),(65,76,[$A$]),(199,76,[$B,C:sqrt(2)$]),(65,126,[$A$]),(190,126,[$B:1.2$]),(237,126,[$C:1.6$])))
#figcap("图 5-6")[第二行两点投影重合，标记略微上下错开。第三行两点互换次序。]

第一行，第一刀隔开 $A$，秩为 8。第二刀只隔开 $B$，秩为 2。所以 $F=1.2 times 3+0.4 times 1=4$。

第三行，第二刀只隔开 $C$，秩变成 4，得 $F=1.2 times 3+0.4 times 2=4.4$。中间一行该用 2 还是 4？

哪个都行。第二段长度是零。两侧逼近时，第一段的贡献都趋于 $3 sqrt(2)$，第二段的贡献都趋于零。切割秩可以跳，加权和却随角度连续变化。

#fresh()
#sub[把刚才的图推广到任意多个点]

先只看这幅图里的三个点。写 $b,c$ 表示两点的影子坐标。仍只在第一象限转动方向。若 $b>c$，刚才的算法给出

$ 3c+(b-c)=b+2c. $

若 $b<c$，则给出 $3b+2(c-b)=b+2c$。两边化成了同一个式子。能不能说一般张量也能写成各条线的贡献之和？这一步要小心。我们还没有把一般张量拆成独立号码的办法。

#sub[刚才的论证用到独立号码了吗]
保留下来的是个更朴素的事实。在固定的一张非零表里，可能的切法只有有限种。所有的 $log r$ 都不会超过其中最大的一个，把它叫作 $K$。

某个角度恰有五个点投在一起。稍微转一点，各点可以按很复杂的顺序分开。只需估计这五个投影*之间*的四个间隔对 $F_u$ 的总贡献。

最左、最右两点之间的长度若为 $h$，中间四条缝的长度总和恰为 $h$，所以这些间隔的总贡献不超过 $K h$。当角度转回时，$h$ 趋于 0。无论这组点内部怎样排序，总贡献都趋于 0。

#note[分属不同组的投影之间原有正的间隔。转角足够小时，各组仍彼此分开，组与组之间的切割秩不变，间隔长度连续变化。结合组内的估计，就证明了 $F_u$ 关于角度的连续性。]

#sec("5.7",[按切口与按号码求和])

现在知道 $F_(u)(T)$ 连续，积分就有了依据。还可以分段求它的平均。两点的投影只在方向垂直于连线时重合，这样的角度只有有限个。在相邻两个角度之间，次序不变，各次切割的秩固定。投影是数量积，因此 $F_u$ 形如 $a cos theta+b sin theta$，其中 $a,b$ 在这一段内不变。

现在把 $T$ 换成一组独立共享号码的积 $Y$。把所有空隙列成行，号码列成列。若某个空隙把一个号码的参与者分到两边，就在对应格子记下空隙长度乘号码容量，其他格子填 0。

用本章开头的三根线试填。先看 $A C$ 一列，再比较按行求和与按列求和分别算出了什么。

#align(center,table(columns:5,stroke:none,inset:4pt,fill:(x,y)=>if y==0 {pale},[区间],[$A B$],[$B C$],[$A C$],[合计],[$0$ 到 $2$],[4],[0],[6],[10],[$2$ 到 $5$],[0],[3],[9],[12],[合计],[4],[3],[15],[22]))

*横着加*　每行剪到的容量之和就是切割秩的对数。乘上空隙长，再合计各行，得到 $F_u (Y)$。

*竖着加*　第 $j$ 列从第一位参与者的影子到最后一位的影子，沿途每个空隙都收费，合计空隙长是 $b_u (I_j)$。两种加法数的是同一张表，所以

$ F_u (Y)=sum_j b_u (I_j) log d_j. $

对有限项逐项平均并校准，利用第 5.5 节，

$ C(Y)=sum_j Delta(I_j) log d_j=w(Y). $

#note[*下界*　若两组独立共享号码的积满足 $X ≼ Y$，每一刀都有目标秩不超过原料秩。对数保序，空隙长非负，取平均仍保序。于是
$ w(X)=C(X)<=C(Y)=w(Y). $]

#sec("5.8",[高斯投影与方向平均])

平面里可以用角度平均。到了三维，只让一个角从 0 变到 $pi$，只能走遍一个半圆，怎样照顾各个方向？文献 \[1\] 第 2 节采用高斯随机向量。先在平面里看它与角度平均的关系。

#sub[先分清概率与概率密度]

抛一枚均匀的骰子，点数 $Z$ 的平均是 $sum_(i=1)^6 i times 1/6=3.5$。若关心 $Z^2$，就在求和前把 $i$ 换成 $i^2$。这种按概率加权的平均叫作*期望*，记为 $EE$。

若数值在直线上连续分布，可以用一条非负曲线 $f$ 表示概率。它与横轴之间的总面积为 1，区间 $[a,b]$ 上的面积是 $Z$ 落入该区间的概率。$f$ 称为*概率密度*。单点概率为零，曲线在该点的高度却可以大于零。

将小区间的代表值乘上该区间的概率再相加，取极限，就把求和换成了积分。例如
$ EE abs(Z)=integral_(-infinity)^infinity abs(t) f(t) dif t. $
本节用到的积分都收敛。若尚未学过无穷区间上的积分，可以先把它理解成在 $[-M,M]$ 上求面积，再令 $M$ 趋向无穷。

#fresh()
#metadata(none)<ix-5.8-1>
#sub[概率密度可以等于 2 吗？]

在 $[-1/4,1/4]$ 内随机取一个数 $Z$，同样长的小区间被选中的机会相同。这叫作在这个区间上*均匀分布*。密度图是一块长方形，底宽只有 $1/2$，要使面积为 1，高就得是 2。区间外的密度是零。

比如 $Z$ 落在 $[0,1/8]$ 的概率等于这小段上的面积，即 $2 times 1/8=1/4$。高可以超过 1，整个长方形里的任何一块面积都不会超过 1。

现在求这个数离原点的平均距离。直接求 $Z$ 的平均会怎样？左右两边恰好抵消，结果为零。距离要用 $abs(Z)$，所以该算

$ EE abs(Z)=integral_(-1/4)^(1/4) 2 abs(t) dif t. $

被积函数的图像在原点处折了一下。两旁各有一个底为 $1/4$、高为 $1/2$ 的直角三角形，合起来的面积是 $1/8$。这也符合直觉，距离在 0 和 $1/4$ 之间均匀分布。

*试一试*　分别取两个这样的数，两个都在右半段的概率一定是 $1/4$ 吗？

若第二次独立重取，答案是 $1/2 times 1/2=1/4$。若第二次直接照抄第一次，两个数各自仍然均匀分布，可它们同时在右半段的概率变成了 $1/2$。所以接下来用两个随机数表示一点时，还得交代这两个数是怎样一起取的。

#fresh()
#metadata(none)<ix-5.8-2>
#sub[为什么高斯向量的方向是均匀的]

取两个独立的标准正态随机变量 $X,Y$，组成向量 $g=(X,Y)$。独立指一坐标落入指定区间，不改变另一坐标的分布。这里指定的区间须有正概率。

把其中一个坐标叫作 $Z$。它的概率密度和绝对值的平均为

$ f(t)=1/sqrt(2pi) e^(-t^2/2), quad EE abs(Z)=sqrt(2/pi). $

后一式的计算见附录 C。独立性使两个坐标同时落入各自区间的概率等于两个概率之积，联合密度就是
$ f(x) f(y)=1/(2 pi) e^(-(x^2+y^2)/2). $
它只与到原点的距离有关。圆环中的一块扇形绕原点旋转，面积和各处的密度都不变。无论先指定哪个半径范围，等角的扇形都一样可能。这说明方向均匀，而且与长度独立。

写 $g=r u$。宽度变成 $r b_u (I)$。固定长度 $r$，先对方向平均，再对长度平均，结果是 $(EE r)(EE b_u (I))$。所以各点集的平均宽度都多乘了同一个因子。只需拿一根水平单位线重新校准。它的两个端点读数之差的绝对值就是 $abs(Z)$，乘 $sqrt(2pi)/2$ 才能让平均值回到 1。故

$ Delta(I)=sqrt(2pi)/2 EE (max_(x in I) g dot x-min_(x in I) g dot x). $

#fresh()
#metadata(none)<ix-5.8-3>
#sub[能不能只看最右端的影子]

两点 $(10,0),(11,0)$ 的横向读数是 10 和 11。宽度是 1。若只看右端，把 11 乘二，会得到 22。怎么办？先把投影方向倒过来，读数成了 $-10,-11$，最右端是 $-10$。把两次的最右端加起来，$11+(-10)=1$，正好找回宽度。

把方向 $g$ 上的最大读数记为 $M(g)$。在相反方向上，原来最靠左的点跑到了最右边。所以

$ M(-g)=-min_(x in I) g dot x. $

原来的宽度就是 $M(g)+M(-g)$。先相加再平均，与各自平均再相加相同。高斯向量取正反两个方向的机会相同，所以

$ EE (M(g)+M(-g))= EE M(g)+EE M(-g)=2 EE M(g). $

相等的是两个平均值。开头的 11 与 $-10$ 提醒我们，固定一个方向时两个数可以差很远。代回上一页得到

$ Delta(I)=sqrt(2pi) EE max_(x in I) g dot x. $

再验一次。把 $(0,0),(1,0)$ 一起向右移 10，若 $g$ 的第一坐标为 $Z$，每个读数都增加 $10Z$。最大值也增加 $10Z$。由于 $Z$ 与 $-Z$ 分布相同，$EE (10Z)=0$，所以平均值不变。

#note[用最大投影的平均值定义宽度，在高维也行。把这个数解释成凸包半周长，才用到了平面多边形的两条边界路线。]

#sec("5.9",[综合练习　共线点集])

一根二值线从原点接到 $(3,4)$。只量水平和竖直两次，得 3 和 4。把平均值乘 $pi/2$，约为 5.50。把两把尺子转到沿线和垂直于线的方向，读数改成 5 和 0，校准后约为 3.93。两把尺子始终互相垂直，图也没变。可见只量两个方向有多不可靠。

但若已知所有点共线，沿这条线扫一遍就够。换个夹角 $theta$，各段空隙都乘 $abs(cos theta)$。即使前后次序反过来，每一刀也只交换了左右两组，秩不变。校准恰好把这个共同因子的平均抵消了。刚才那根线就按 $5 log 2=5$ 计。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s5.3",[5.3–5.4 单位线投影])[影长平均为 $2/pi$，等分半圈取样的误差至多 $pi/n$。面积计算见附录 B。]

#scope("书内证明","s5.5",[5.5 凸多边形])[从两条边界的投影推出平均宽度乘 $pi/2$ 等于半周长，也处理共线点和单点。]

#scope("书内证明","s5.6",[5.6–5.7 切割积分])[证明方向加权和连续。对独立共享号码，扫描值等于几何代价，并给出转换的必要条件。]

#scope("证明思路","s5.8",[5.8 高斯方向])[用旋转对称性解释方向均匀且与长度独立。绝对值的平均见附录 C，未展开一般的多元概率积分理论。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(5,1,false)[把点 $(3,4)$ 投到单位方向 $(4/5,3/5)$ 上。若另一端点在原点，影长是多少？反转方向再做一次。]

#drill(5,2,false)[三个读数是 $-1,1,4$，两刀秩依次为 2、8。求 $F$。若把全部读数加 5 呢？]

#drill(5,3,false)[在数轴 0、2、3、7 四处共享一个四值号码，另有一个独立三值号码只给中间两处。列出三段的秩，先按空隙算 $C$，再按号码算 $w$。]

#sub[概念辨析]

#drill(5,4,false)[三个点中有两个投在同一点。交换这两个点的顺序，哪一项的秩可能改变？哪一项的贡献可能改变？]

#drill(5,5,false)[在一个方向上测到 $F=0$。能断定 $C=0$ 吗？请给出一个坐标例子。]

#drill(5,6,false)[第 5.6 节图中两个号码都改为二值。比较第一行、第三行的切割秩与加权和。]

#sub[方法选择]

#drill(5,7,false)[在单位正方形上画两条对角线，每条各装一个独立的二值号码。沿水平和竖直方向分别算 $F_u$。把这两个数平均再校准会得到多少？与准确的 $C$ 相比是偏大还是偏小？]

#drill(5,8,false)[长 3 的线每半圈等分成 100 段，每段任取一角度读影长。用第 5.4 节的办法估计采样平均与准确平均的差。乘校准系数以后，怎样选段数能保证长度误差小于 0.01？]

#drill(5,9,false)[已知三点构成边长 5、5、6 的三角形，中间再添一个内点。四点共用一个八值号码。求 $C$，解释为什么无需量内点的位置。]

#sub[独立证明]

#drill(5,10,false)[在数轴上将任意非零张量的各个地点都映成 $x mapsto a x+b$，其中 $a!=0$。证明 $C$ 乘上 $abs(a)$，并处理负数情形。]

#drill(5,11,false)[两个邻近的方向使每个地点读数的变化量都不超过 $delta$。若原有连续一团点的读数相同，且转后仍与别团分开，证明团内全部切口的贡献至多为 $2 K delta$，其中 $K$ 是所有切割的最大对数秩。]
#go(5)

#start(6,[张量限制与谱泛函])

第 5 章用切割秩给张量转换的费用作了估计。不过，把两份张量合并时，切割积分是否也容易计算？先退回到矩阵。给单格 1 记 1 分，给两份单格 1 的直和 $I_2$ 记 2 分。把 $I_2$ 和 $I_3$ 拼起来，应该记几分？

得先问清“拼”是什么意思。作直和，分块排开，得到 $I_5$。作张量积，让号码独立配对，得到 $I_6$。第一种拼法要把得分相加，第二种要相乘。我们想把这两条规则用到每一张矩阵上。

还得加一条。若只靠两端各自的线性映射，就能把 $Y$ 变成 $X$，那么 $X$ 的分数不得高于 $Y$。全零矩阵约定得 0 分。试给下面的表打分。

$ M=mat(1,2,3;2,5,8). $

假如从第二行减去第一行的两倍，会扣分吗？这一步可以在管行的地点单独做，所以新分数至多和原来一样高。把第一行的两倍加回第二行，仍在同一地点动手，于是原分数又至多和新分数一样高。

#note[若 $X ≼ Y$ 且 $Y ≼ X$，两个方向各给出一个不等式，合在一起就得到同分。即使两张表大小不同，只要两个方向都能做，结论仍成立。]

这三条要求能否唯一确定 $M$ 的分数？下一节先用不改变分数的操作化简 $M$。

#sec("6.2",[两地点的谱点与矩阵秩])

先做上一页那次减法，再从第二、三列分别减去第一列的 2 倍和 3 倍，

$ mat(1,2,3;2,5,8) -> mat(1,2,3;0,1,2) -> mat(1,0,0;0,1,2). $

最后从第三列减去第二列的 2 倍。第三列全是零，可以删掉。为什么这一步也不扣分？给 $I_2$ 重新添上全零列，恰好能恢复原表。现在剩下两张单格表的直和，$M$ 得 2 分。

*一般的做法*　有非零格子，就交换行和列把它搬到左上角。用这一格的数除第一行，使左上角变成 1。先用第一行清空它的下方，再用第一列清空它的右方。此后只动右下角的小表，每轮至少少管一行一列，迟早停下。

若最后留下 $r$ 个 1，原矩阵与 $I_r$ 彼此都能做出来。两者得分相等，秩也相等。于是非零矩阵只能按秩打分。全零矩阵的情形早已约定好了。

#sub[为什么还要检验乘法]
推导时还没用乘法。秩是否满足乘法规则？把两张非零表分别化成 $I_r,I_s$。前后的操作在积里照样能做，在直和里也能分块做。所以只要检查

$ I_r tensor I_s ≃ I_(r s), quad I_r op I_s ≃ I_(r+s). $

有一张零表时，积是零，直和里也只多出零行零列。三条规矩都满足了。

*试一试*　给矩阵打分时，可以改用秩的平方吗？秩相乘时，平方也相乘。但两张单格的 1 作直和得到 $I_2$，平方给出的分数是 4，两份分数相加却只有 $1+1=2$。检验一条新规则，一项不合就能否定它。

#sec("6.3",[谱点的定义])

把两地换成三地，或者更多。地点的名单 $S$ 先固定好，至少有两个地点。还要固定系数的取值范围，比如始终使用有理数，或者始终使用复数。数学上说选定了一个*域*，可以做加、减、乘，并可除以任何非零数。这里每个地点的向量空间都只有有限维。

我们要的是一条能给这组地点上*所有尺寸*的张量打分的规则。若只收 $2 times 2 times 2$ 的表，两张这样的表作直和就变成了 $4 times 4 times 4$ 的表，超出了规则的适用范围。

#note[*定义　谱点*　把张量 $T$ 送到非负实数 $phi(T)$。规定零张量得 0，所有地点都只有一个坐标、格子里写 1 的表得 1。对任意两张表要求
$ phi(X op Y)&=phi(X)+phi(Y), \
phi(X tensor Y)&=phi(X)phi(Y), \
X ≼ Y &=> phi(X)<=phi(Y). $
满足这些条件的函数 $phi$ 就叫一个谱点。]

直和在 $S$ 的每一个地点都要分块。张量积把同一地点的因子合起来。最后一行的箭头读作“推出”，目标 $X$ 写在左边，允许的线性映射把右边的 $Y$ 送到左边。

若 $T$ 非零，选出一个非零格子，各地把别的号码送到零，再在一处除以留下的数，就得单格 1。所以 $phi(T)>=1$。若 $T$ 本身是非零简单张量，从单格 1 出发，各地把 1 送到各自的向量，便能把 $T$ 做回来。它恰好得 1 分。

为什么要有至少两个地点？在一个地点，单格 1 的两份直和是向量 $(1,1)$，直和规则给 2 分。可复制一个坐标、再读出第一格就能在它与单格 1 之间来回转换，单调性又迫使它得 1 分。

#sec("6.4",[切割秩是谱点])

固定一种把地点分成两个非空组的切法，遇到任何张量都按这一刀的秩打分。这就是谱点。展平后，直和的两块占用不同的行和列，多出来的混合行列全是零。积只须把号码对排好序，就成为两张矩阵的张量积。由第 3.6 节，直和的秩相加，张量积的秩相乘。第 3.7 节又证明了限制不增秩，三条要求都成立。

再看 $A,B,C$ 三个地点。令 $U$ 是 $A,B$ 共享的四值号码，$V$ 是 $B,C$ 共享的四值号码。每个没参加的地点都放一维的 1。请按列计算，先判断指定切割是否把共享号码的两端分开，再核对最后一行。

#align(center,table(columns:4,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[张量],[隔开 $A$],[隔开 $B$],[隔开 $C$],[$U$],[4],[4],[1],[$V$],[1],[4],[4],[$U op V$],[5],[8],[5]))

只看隔开 $A$ 的一刀，$U,V$ 得分为 4、1。改看隔开 $C$ 的一刀，两个分数正好倒过来。三地已经有不同的谱点。

有人提出，只在隔开 $A$ 与隔开 $C$ 两刀中选，每张表都拿较高分，能否得到一个更好用的谱点？照此办法，$U,V$ 各得 4 分，直和却只得 5 分，没达到 $4+4=8$。

#note[两刀各自都合格，逐张表取较大的一个却丢了直和规则。往后每当我们写出一个求最大值的式子，都要重新核对哪些运算还有效。]

#fresh()
#sub[两次切割的秩取平均，能得到谱点吗]

刚才计算最大值时，两张表分别选了不同的切割。改用相同的权重会怎样？记隔开 $A,C$ 的切割秩为 $r,s$，试一试

$ f(T)=(r(T)+s(T))/2. $

原来的直和问题立即消失了。$U,V$ 各得 $5/2$，直和得 5。两种秩都不会在限制时增大，它们的平均自然也不会。还差哪一条？

把 $U$ 和 $V$ 做张量积。两刀的秩分别是 $4 times 1$ 和 $1 times 4$。所以
$ f(U tensor V)=4, quad f(U) f(V)=25/4. $

#sub[哪两张表能检验乘法规则]
把两边的差拆开。若第一张表的两项秩为 $a,b$，第二张为 $c,d$，实际的平均减去希望它等于的乘积为

$ (a c+b d)/2-((a+b)(c+d))/4
=(a-b)(c-d)/4. $

这个分解能帮我们设计更短的测试。若第一张表的两个切割秩相等，换任何一张表来配对，差都是零。应当挑一张切割秩不等的表，第二张仍取它本身。差值就成了严格正的平方除以 4。

#note[试算 $U tensor U$。平均数不满足乘法规则，最大值却通过了这一次检验。另一方面，平均数满足直和规则，最大值在 $U op V$ 上就不满足。]

#sec("6.5",[共享张量的限制])

在全部地点 $S$ 上共享一个 $r$ 值号码。它的 $r$ 个合法格子，各自占用每个地点的一支基向量。因此 $D_S (r)$ 是 $r$ 份单格 1 的直和。每个谱点都必须给它 $r$ 分。

以三地为例，若把目标写成

$ T=sum_(j=1)^r u_j tensor v_j tensor w_j, $

就在三处依次把第 $j$ 支基向量送到 $u_j,v_j,w_j$。这样 $D_S (r)$ 就变成了 $T$。反过来，给 $D_S (r)$ 各处施加任意线性映射，逐项看它们的输出，至多还剩 $r$ 项简单张量。地点再多也一样。

*定义*　把 $T$ 写成简单张量之和所需的最少项数，叫作它的*张量秩* $R(T)$。逐个非零格子展开总能写完，所以对非零张量，

$ 1<=phi(T)<=R(T). $

这里的上界对每个谱点同时有效。两个地点时，张量秩与矩阵秩相等。三地时，一次展平所得的秩只能给 $R(T)$ 一个下界。

#sub[为什么强调全部地点]
第 6.4 节的 $U$ 在 $A,B$ 有四个号码，到 $C$ 却只有一个坐标。若在三处都做四份单格 1 的直和，$C$ 也会得到四个坐标。隔开 $C$ 的秩随即从 1 变成 4。难怪同一个 $U$ 可以得到不同的分数。

// HISTORY 6
#fresh()
#metadata(6)<hist6>
#metadata(6)<strassen>
#story([数学史　·　第 6 章],[少做一次乘法，值得吗],4)

再试试第 3 章那道多项式题。这回要把 $a+b t$ 和 $c+d t$ 相乘，连二次项也要留下。你大概会分别算出 $a c,a d,b c,b d$。可是中间那一项只要 $a d+b c$。既然两头的 $a c,b d$ 已经有了，添一次乘法就够，

$ a d+b c=(a+b)(c+d)-a c-b d. $

多做几次加减，省下一次乘法。对这样小的题，算起来也许还慢了。可要是每次乘法本身都是一道很大的题呢？

1969 年，施特拉森发表了一种矩阵乘法算法。把两张大方阵各切成四块。通常算出积的一块要做两次分块乘法，四块共需八次。他用七次分块乘法配合加减法就能算出全部四块。上面的多项式是体会省工办法的练习，矩阵的七个乘积另有巧妙的安排。

把四阶方阵分块，块里面还是二阶方阵。两层都这么做，乘法数就从 $8 times 8=64$ 降到 $7 times 7=49$。加减也要花钱。原论文把它们也算了进去，证明规模足够大时，总运算量的增长确实能慢下来。

怎样判断还有多少可省？把两张输入表的元素分别作线性组合，相乘，再把乘积按系数分给各个输出格。每个乘积贡献一个简单张量，三处正好记录两份输入的系数和分配系数。整套算法给出了分解的上界。施特拉森在 1988 年发表的论文系统研究了张量的渐近谱。第 6.3 节的谱点能从另一头限制项数。第 8 章再看许多份合做时，这些限制怎样累积。

#cap[#link("https://doi.org/10.1007/BF02165411")[施特拉森　高斯消元并非最优（1969）]　#link("https://doi.org/10.1515/crll.1988.384.102")[施特拉森　张量的渐近谱（1988）]]

#fresh()
#metadata(6)<p6>
#story([人物　·　第 6 章],[想证明七次乘法不够的人],4)

翻开施特拉森那篇论文，你会发现正文还没讲到七个乘积，第一页就已经出现了另外三个人。施特拉森感谢布里林格同他讨论这个问题，又感谢库克和帕利特鼓励他把论文写出来。页脚还有一行小字交代，这些结果是他在加州大学伯克利分校统计系工作时得出的。

这篇从第 354 页印到第 356 页的短文，开头就宣布了结论。可发现它的次序有点出人意料。据数学家兰兹伯格记述，施特拉森当时想逐一排除各种可能，证明用七次乘法做不到。就在这个过程中，他找到了做得到的办法。

要是你也打算证明七次不够，会从哪儿下手？若说每个格子各需两次，四格就得八次，这个推理还隐含了什么假设？

把两张输入表分别写成 $mat(a,b;c,d)$ 和 $mat(e,f;g,h)$。单看积的右上角，通常写成 $a f+b h$。施特拉森用的是论文中编号第三、第五的两个乘积，

$ a(f-h)+(a+b)h. $

展开时两项 $a h$ 正好抵消。算右上角依旧用了两次乘法，究竟省在哪里？

看第二个乘积 $(a+b)h$。算左上角时，论文又把它拿来减了一次。再看第一个乘积 $a(f-h)$，右下角也要用它。一个格子用过的乘积，别的格子还能接着用。估计八次时，恰恰忽略了这种共用的可能。

所以，逐项算出的乘法次数可以给整个算法一个上界。要证明下界，还得考虑不同输出能否共用中间结果。

#cap[#link("https://deltadbu.github.io/UCAS_algorithm_course/Lectures/Lec5-Matrix-Multiplication-Strassen1969.pdf")[施特拉森　论文第 354、355 页]　#link("https://carmamaths.org/resources/jon/Preprints/Books/MbyE/Second-Ed/Material/matrix-multiplication.pdf#page=2")[兰兹伯格　注 1.1.1]]
// ENDHISTORY

#sec("6.6",[从谱点到谱泛函])

一根四值线长 5 米。两地谱点给它打 4 分，加权线长却是 $5 log 4=10$。要从分数算出几何代价，得先取对数，再乘一个长度。在有至少两个地点的名单 $S$ 上，选一个谱点 $phi_S$，再选一个正数 $c(S)$ 作*尺度*。用它们定义*谱泛函*

$ H(T)=c(S) log phi_S (T). $

两地之间一根二值线得 2 分，要让读数等于线长，尺度只好等于两地距离。多于两点时，先试用凸包半周长 $Delta(S)$ 做尺度，第 6.8 节再问这样选有何根据。乘积的分数相乘，因此 $H$ 在乘积上相加。约定 $H(0)=-infinity$，$2^(-infinity)=0$。若只有一个地点，所有非零张量的 $H$ 都取 0。

*试一试*　在边长为 1 的正三角形底边 $A B$ 上放一根二值线。只列 $A,B$，读数是 1。把没有参与的 $C$ 也列进去，在那里放一维的 1。若要求读数仍为 1，三点的尺度却已经变成 $3/2$，该怎么打分？

$ 3/2 log phi_S (D_(A B)(2))=1, quad phi_S (D_(A B)(2))=2^(2/3). $

这个数严格介于 1 与 2 之间。换任何一刀都只能读出整数。我们需要的是能给出非整数分数的谱点。

#note[*相容性*　增删只放一维的 1 的地点，$H$ 保持不变。若 $I$ 含至少两个地点，$T$ 原在 $I$ 上，添足到 $S$ 后叫 $T'$。在试用的半周长尺度下，这要求
$ phi_S (T')=phi_I (T)^(Delta(I)/Delta(S)). $]

#fresh()
#metadata(none)<ix-6.6-1>
#sub[连续添两个空地点会不会自相矛盾]

继续试用半周长尺度。在数轴上依次标出 0、2、3、6。开头只列 0 和 2，让它们共享八值号码。$H=2 log 8=6$。现在给名单添上 3 和 6，在新位置都放 1。

先猜一个省事的规则。由两点变三点时把分数开平方，再添一点再开一次平方。这样从 8 出发，最后得到 $8^(1/4)$。可四点名单的尺度为 6，读数成了 $6 times 3/4=4.5$，凭空少掉了 1.5。

#sub[倒过来算指数]
若每次把旧分数 $x$ 改作 $x^t$，原尺度为 $a$，新尺度为 $b$，就要有 $b t log x=a log x$。用任意一次 $x>1$ 的实验就能定出 $t=a/b$。分数恰为 1 的实验无法帮我们选指数。下表中请把第二列乘上第三列的二进制对数，逐行核对结果。

#align(center,table(columns:3,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[名单],[尺度],[分数],
[$0,2$],[2],[8],
[$0,2,3$],[3],[$8^(2/3)=4$],
[$0,2,3,6$],[6],[$4^(3/6)=2$]))
#figcap("表 6-1")[读数始终是 6。直接走最后一步也有 $8^(2/6)=2$。]

一般地，经过中间尺度 $b$ 到达尺度 $c$，最终指数是 $(a/b)(b/c)=a/c$。它与中间挑了哪一点无关。但怎样给一般的表打出非整数分数？

#fresh()
#sub[三次切割的几何平均满足哪些条件]

刚才在正三角形上需要的分数是 $2^(2/3)$。把这个数写成 $(2 times 2 times 1)^(1/3)$。三个因子正好是那根二值线的三次切割秩！

试着对任意三地张量，把三刀的秩相乘，再开立方。这种平均叫作几何平均。每一刀在限制下都不会增大，又都能把张量积变成乘积，所以这两条检验能过。还有直和。

拿第 6.4 节的两张表再来试试。$U$ 只让 $A,B$ 共享四值号码，$V$ 只让 $B,C$ 共享四值号码。按隔开 $A,B,C$ 的次序排列，

$ U: (4,4,1), quad V: (1,4,4), quad U op V: (5,8,5). $

若几何平均记作 $f$，则 $f(U)=f(V)=16^(1/3)$。比较直和时，先把两边都立方，避开小数。

$ (f(U)+f(V))^3=8 times 16=128, $
$ f(U op V)^3=5 times 8 times 5=200. $

两边不同。即使在独立号码上得到所需的值，仍可能不满足直和规则。下一步我们需要一条存在性定理，保证有规则能同时应付全部张量。

#sec("6.7",[共享号码的定价])

先固定一个地点集 $S$ 和一个谱泛函，取 $S$ 的非空子集 $I$。设它给参与者 $I$ 共享的二值号码读出 $a$，给同一批人共享的三值号码读出 $b$。已知 $a$，能确定 $b$ 吗？

三个号码中删掉一种，余下的两种就能重新编号。各处把不需要的基向量送到零就行。因此取值数越大，$H$ 不会越小。第四章算过 $2^15<3^10<2^16$。十个独立的三值号码能给出十五个二值号码，又可以用十六个二值号码造出来。由乘积的加法规则，

$ 15a<=10b<=16a. $

把十份换成任意正整数 $n$ 份，选整数 $k$ 满足 $2^k<=3^n<2^(k+1)$。同一推理给出

$ k/n a<=b<=(k+1)/n a. $

而 $log 3$ 也夹在 $k/n$ 与 $(k+1)/n$ 之间。于是 $b$ 与 $a log 3$ 都在同一个宽为 $a/n$ 的区间里。若两数真有正的间距，只要把 $n$ 取得足够大，区间就装不下它们。故 $b=a log 3$。

把 3 换成任意正整数 $d$，这个证明逐字可用，得到

$ H(D_I (d))=H(D_I (2)) log d. $

剩下的问题很具体。怎样在整个平面上同时选取相容的谱泛函，使二值线的读数恰是两端的距离？

#sec("6.8",[整平面上的谱系统])

同一个点可以同时属于许多有限点集。先把第 6.6 节试用的尺度放在一边。给每个至少含两点的集合选一个正尺度，只要求相容，并让二值线的读数等于长度。这里说的“普通”指以第 2.13 节的精确限制为比较规则。从这里起，除非另作说明，整平面系统和 $P$ 都在复数上讨论。

#note[*引用　平面谱系统*　文献 [1] 定理 1.1 第一部分及文献 [2] 定理 1.1、5.3。在复数上，能给欧氏平面的每个非空有限点集同时配备相容的普通谱泛函，使每根二值线的读数等于长度。凡是这样的整平面系统，对任意非空参与者集合 $I$ 都有
$ H(D_I (d))=Delta(I) log d. $]

来看这条定理怎样确定尺度。让至少有两点的 $S$ 上所有人共享一比特。第 6.5 节告诉我们，所有谱点都给它 2 分。于是它的读数正是 $c(S) log 2=c(S)$。上面的定理却算出同一读数为 $Delta(S)$。因此 $c(S)$ 已由点的位置唯一确定。对独立共享号码的积 $Y$，读数逐项相加就得到 $w(Y)$。

对一般张量 $T$，定理没有说不同系统一定给出相同的值。若要同时利用每个系统的下界，可以取

$ P(T)=sup_H H(T). $

$sup$ 读作*上确界*，就是所有上界中最小的一个。比如 $1/2,2/3,3/4,...$ 哪一项也没达到 1，任何小于 1 的数却迟早会被超过。对非零 $T$，第 6.5 节保证 $Delta(S) log R(T)$ 是一个上界。

这里取遍上述整平面系统。若另要求把各点位置放大 $t>0$ 倍时读数也乘 $t$，就得到文献所称的几何张量泛函。定义 $P$ 时没有加这条要求。

#fresh()
#metadata(none)<ix-6.8-1>
#sub[不用存在性定理，能推到哪一步]

假设已经有一套相容的系统，且线的读数等于长度。先不引用半周长公式。三个地点 $A,B,C$ 共享一个比特，记其读数为 $h$。能从三人共享得到两人共享吗？在第三处把 $e_0,e_1$ 都送到 1 即可。因此
$ max(A B,B C,C A)≤h. $
反过来，只用 $A B,B C$ 两条二值线，让 $B$ 核对两个号码，就能得到三人共享。轮换三人，得
$ h≤min(A B+B C,B C+C A,C A+A B). $
若 $B$ 在线段 $A C$ 上，上下界都是 $A C$，所以这时不借助半周长公式也能确定 $h$。若是单位正三角形，两式只给出 $1≤h≤2$，还推不出 $h=3/2$。

#note[*这里引用了什么*　文献 [2] 定理 1.1、5.3 解决整平面上的存在性和共享张量取值问题。困难在于，要让所有有限点集上的选择彼此相容，且对所有张量都满足直和与乘积的要求。原文还用到渐近谱理论及度量几何。第 5 章的切割积分只确定了独立共享号码的几何代价，第 7 章会说明它为什么不能直接充当这里的谱泛函。]

#fresh()
#metadata(none)<ix-6.8-2>
#sub[取上确界时，究竟能换几次规则？]

固定一套系统，张量积的读数就是两个读数相加。那么对非零的 $X,Y$，能不能立刻写出 $P(X tensor Y)=P(X)+P(Y)$？

先做一道普通的算术题。甲、乙两人各做两次测验。甲的成绩是 9 分、2 分，乙的成绩是 3 分、8 分。两次测验加起来，得分最高的人得了多少分？两人都得了 11 分。如果每次单取最高分再相加，就得到 $9+8=17$ 分。没有一个人得过这个总分。

这里借成绩说明两种取最大值的次序，并没有断言存在给出这四个读数的谱系统。回到张量，对同一套系统 $H$ 我们有

$ H(X tensor Y)=H(X)+H(Y)<=P(X)+P(Y). $

最右边的数跟选了哪套系统无关，因而它是左边所有读数的一个上界。最小的上界至多也就这么大，故

$ P(X tensor Y)<=P(X)+P(Y). $

若想倒过来证，得设法找到同一套系统，使两项读数能同时任意接近各自的上确界。光知道每一项可以分别逼近，还少了“同时”这一点。

*试一试*　若 $Y$ 是一根二值线，长度为 $b$，能取等号吗？每套系统给第二项的读数都是 $b$。第一项的所有可能读数一律加上 $b$，最小上界也加上 $b$，所以这次确有 $P(X tensor Y)=P(X)+b$。

#sec("6.9",[综合练习　移动下标])

把一个有 $d$ 种取值的下标从 $A$ 搬到 $B$，其余下标保持原位。这样的下标连同它所在的向量空间，常被叫作张量的一条腿。设移动前后的非零张量分别为 $T,T'$。

先添一根 $A B$ 之间的 $d$ 值线。旧下标记为 $i$，线上的号码记为 $j$。在 $A$ 把两个号码收缩成一个数 $[i=j]$。每个 $i$ 只留下一项，$B$ 端的 $j$ 正好接替了旧下标。新旧地点若已有其他下标，只在本地把它们并在一起。

固定任意一个整平面系统。添加这条线使读数增加 $A B log d$，收缩不会增大读数。把同一下标移回原处，再用一次这个估计，得到

$ abs(H(T')-H(T))<=A B log d. $

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s6.2",[6.2–6.5 谱点])[两地点的谱点只能是矩阵秩。证明切割秩是谱点，且非零张量的每个谱点值都介于 1 与张量秩之间。]

#scope("书内证明","s6.6",[6.6–6.7 相容性与容量])[从读数不变推出添点时的指数，由二进制夹逼证明任意取值数的公式。]

#scope("引用","s6.8",[6.8 整平面谱系统])[相容系统的存在与共享张量的精确读数见文献 [2] 定理 1.1、5.3。书内证明了三点上下界及共线时的取值。]

#scope("书内证明","s6.9",[6.9 移动下标])[对任意给定的系统，添加共享线并双向收缩，得到移动一个下标引起的变化上界。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(6,1,false)[用两地点谱点给三阶单位矩阵、它的两份直和、它的两份张量积打分。再求尺度为 2 时的三个 $H$。]

#drill(6,2,false)[有三个地点。$X$ 是 $A B$ 上的三值线，$Y$ 是 $B C$ 上的五值线，空地点均放 1。分别求隔开 $A$ 和隔开 $B$ 的谱点给 $X op Y$、$X tensor Y$ 打的分数。]

#drill(6,3,false)[$A B=3,B C=4,C A=5$。一个四值号码只由 $A,B$ 共享。分别在两点名单和三点名单上算平面系统的 $H$ 与相应的 $phi$。]

#sub[概念辨析]

#drill(6,4,false)[单格写 7 与单格写 1 的得分能否不同？假设用有理数运算。若写 0 呢？]

#drill(6,5,false)[给每张表打“非零为 1，零为 0”的分。它违反谱点的哪一条要求？]

#drill(6,6,false)[用第 6.4 节的 $U$ 检验平均数规则对张量平方是否成立。]

#sub[方法选择]

#drill(6,7,false)[一张非零表添空地点，尺度由 3 变成 5，再变成 12。起初得 16 分。求最后的分数，至少用两种途径核对。]

#drill(6,8,false)[两个候选谱点对 $X,Y$ 分别打出 $(2,8)$ 与 $(8,2)$。逐表取较大值，用直和检验。为什么只测 $X tensor X$ 找不出破绽？]

#drill(6,9,false)[把非零张量的四值下标移 3 米，再把九值下标移 2 米。证明两次移动下标前后 $P$ 的差的绝对值至多为 $6+4 log 3$。证明时需要假定同一个系统同时取到两个上确界吗？为什么？]

#sub[独立证明]

#drill(6,10,false)[固定一个谱点。若 $X$ 能由 $Y$ 限制而来，且 $Y$ 也能由 $X$ 限制而来，证明两者同分。再证明给某一维添全零的坐标不改分。]

#drill(6,11,false)[令 $r,s$ 为两种切割秩，$0<t<1$。证明只要存在一张表使两者不同，规则 $f=t r+(1-t)s$ 就不满足积的要求。]

#drill(6,12,false)[把 $k$ 个单格 1 作直和，各地都保留块号。证明任意谱点都给它 $k$ 分，继而证明任意非零表若能从这样的表得到，得分就在 1 和 $k$ 之间。]
#go(6)

#start(7,[直和与求和不等式])

两家车行开出两段路的报价。第一家前段收 30 元，后段收 10 元。第二家正好反过来。若规定中途不能换车，最贵的一趟多少钱？

两家全程都是 40 元。若每段各选较高的报价，会得到 60 元。这个数能给全程费用作上界，却不是一家车行的实际报价。用切割秩估计张量时也有类似的问题。

在数轴 0、1、2 三个地点做两张表。$U$ 是前两点间的一根八值线，$V$ 是后两点间的一根八值线。各自空着的地点放一维的 1。下图中蓝绿色线段表示实际连接，灰段只标出间隔。橙线表示切割。请先按行读两张表各自的秩，再按列看哪一张的秩较大。

#sketch(280,106,((24,23,139,23),(139,23,254,23,gray),(24,78,139,78,gray),(139,78,254,78),(81,4,81,96,warm),(197,4,197,96,warm)),((24,23),(139,23),(254,23),(24,78),(139,78),(254,78)),((0,18,[$U$]),(0,73,[$V$]),(43,5,[8]),(226,5,[1]),(43,60,[1]),(226,60,[8]),(19,94,[$0$]),(135,94,[$1$]),(251,94,[$2$])))
#figcap("图 7-1")[左侧切割中 $U$ 的秩较大，右侧切割中 $V$ 的秩较大。]

沿数轴扫一遍，$U$ 得 $log 8+log 1=3$，$V$ 也得 3。若每一刀分别挑大的，两段合计是 $log 8+log 8=6$。这比两个扫描值中较大的一个多出 3。

为什么估计时会出现这样的差别？两张矩阵相加，秩至多为两秩之和。两个正数之和至多是较大者的两倍，取二进制对数后至多多出 1。若每次切割都这样估计，不同位置可能选中不同的表，最后的上界就可能偏大。下一节算一次直和，看看实际差多少。

#sec("7.2",[切割积分与直和的代价])

给 $U,V$ 各自留一块坐标，在三处都做直和。左刀从 $U$ 得到秩 8，从 $V$ 得到秩 1，两个矩阵块分开存放，秩相加得 9。右刀也得 9。三个点共线，直接沿数轴扫就有

$ C(U op V)=log 9+log 9 approx 6.34. $

换用相容的平面谱系统。三处地点合在一起，尺度 $Delta(S)=2$。每根线的 $H$ 都等于 3。注意直和时能相加的量是 $phi_S$ 的值，得把刚才取过的对数还原。

$ phi_S (U)=phi_S (V)=2^(3/2). $

所以每个系统都给出

$ H(U op V)=2 log(2^(3/2)+2^(3/2))=5. $

两种算法怎么会不一致？第五章把扫描值算成几何代价时，逐列统计的是独立共享号码。这里两套号码各在自己的块里，选用第一块时根本不会同时选用第二块。直和已经超出了那条等式的适用范围。因此 $C$ 和 $H$ 在直和上取不同的值并不矛盾。

#sub[把八值换成更大的号码]
把 8 换成 $d$。扫描得到 $2 log(d+1)$，谱泛函得到 $2 log(2 sqrt(d))=2+log d$。取 $d=1024$，第一数超过 20，第二数只有 12。继续把 $d$ 翻倍，差距至少为 $log d-2$，可以超过任意指定的数。

#sec("7.3",[从直和到普通和])

若两个方案各做一张同样大小的表，最后只需要把对应格子相加，留着坐标块还有什么用？试着从下面这张直和表里找出普通和。

$ mat(augment:#(hline:2,vline:2),1,2,0,0;0,3,0,0;0,0,4,0;0,0,1,-3). $

先对行作线性变换，把第一行与第三行加起来当作新第一行，第二行与第四行相加当作新第二行。再对列作同样的变换。

$ mat(1,2,4,0;0,3,1,-3) -> mat(5,2;1,0). $

右下角的 3 和 $-3$ 抵消了。你从最后的表上已经认不出原来两个块分别填了什么。能从直和做出普通和，就足够给普通和找上界。

现在有 $m$ 张同样格式的张量 $T_1,...,T_m$。直和中的一个基向量有两个标签，分别指明它来自第几块、在块里排第几。各处都把“第 $j$ 块的第 $i$ 支”送到同一个 $e_i$，就让所有块的相同格子落到了一起。所以

$ sum_(j=1)^m T_j ≼ T_1 op dots op T_m. $

#note[如果每个方案还用了自己的辅助地点，先在各自的方案里完成收缩，把只剩一维的 1 的地点移走。相容性保证读数不变。等各张表的输出地点和尺寸一致，再做这里的直和。]

#fresh()
#metadata(none)<ix-7.3-1>
#sub[先用两个地点算一遍]

两地相距 2。两地的非零矩阵若有秩 $r$，读数就是 $2 log r$。取两张表

$ A=mat(1,0,0;0,1,0;0,0,0), quad B=mat(0,0,0;0,0,0;0,0,1). $

它们的秩分别是 2 和 1，读数分别是 2 和 0。普通和 $A+B=I_3$ 的读数却是 $2 log 3$，比两个读数的和还大。上一节明明说普通和可以从直和得到，哪里出了问题？

直和时相加的是取对数*以前*的分数。这里要把读数先除以距离 2，再以 2 为底取指数，恢复成原来的秩。于是

$ H(A op B)=2 log(2^(2/2)+2^(0/2))=2 log 3. $

普通和的读数至多有这么大。这一回恰好达到上界。若只知道两份读数都不超过 2，把右边的 $2^(0/2)$ 也换成 $2^(2/2)$，上界就放宽到 $2 log(2+2)=4$。这样估计损失了一点精度，好处是只须知道最高的读数和项数。

*试一试*　把 $B$ 的右下角的 1 擦掉，在左上角填入 $-1$。两份读数都不变，普通和的读数呢？

相加时左上角正好抵消，只剩一个 1，秩是 1，读数降为 0。直和里这两个格子分属不同的块，无法抵消。改过以后上界仍成立，只是取不到等号了。

#sec("7.4",[多项求和的谱值上界])

输出地点为 $S$，设 $a=Delta(S)>0$。固定一个整平面系统，先把第 $j$ 份输出的 $H$ 还原到分数 $2^(H(T_j)/a)$。第 7.3 节的限制关系和直和规则给出

$ H(sum_j T_j)<=a log(sum_j 2^(H(T_j)/a)). $

假定至少有一项非零。把最高的读数记作 $M=max_j H(T_j)$。括号里至多有 $m$ 项，每项都不超过 $2^(M/a)$。把它们统统换成这个数，上式右边至多是

$ a log(m dot 2^(M/a))=M+a log m. $

能否把 $H$ 换成 $P$？先估计右边。每个 $H(T_j)$ 都不超过 $P(T_j)$，所以 $M<=max_j P(T_j)$。新的右边与选了哪个系统无关。它是左边各个读数的公共上界，所以也不小于这些读数的上确界。

#note[*求和法则*　在同一组输出地点上，有 $m>=1$ 个同格式的张量，就有
$ P(sum_j T_j)<=max_j P(T_j)+Delta(S) log m. $]

若各项全零，左边和最大读数同为 $-infinity$。若只有一个地点，非零表读数全是 0，直接检查也成立。这样就不用在公式里除以零。

多出的 $Delta(S) log m$ 等于让所有输出地点共享一个 $m$ 值号码的代价。它表示从 $m$ 项中指出同一项所需的额外费用上界。

#sec("7.5",[切割条件为何不充分])

目标是三人共享一个 $d$ 值号码 $Y=D_(A B C)(d)$。把三人放在边长为 1 的正三角形上。若能找到一张表 $U$，每次展平的秩都至少为 $d$，却有 $P(U)<3/2 log d$，就找到了反例。前一个要求让每一刀都查不出问题，后一个要求排除 $Y ≼ U$。

先试最熟悉的原料。在 $A B$ 和 $B C$ 上各放一根 $d$ 值线。三次秩是 $d,d^2,d$。都够，但两根线花了 $2 log d$。更糟的是，第 2.13 节教过我们怎么核对号码，真的能做出目标。换个办法。

#sub[把两根线改成两张相加的表]
一张表只让 $B,C$ 共享号码，$A$ 固定为 0。另一张只让 $A,C$ 共享，$B$ 固定为 0。这样每张表只含一个共享号码，而两张表能分别增大不同切割的秩。

若共享的号码也用 0，两张表里的 $000$ 就会叠起来。为让各项看得清楚，暂把共享号码限定为 $1,...,d-1$，把 0 专门留给旁观者。取 $d=3$，现在有四个格子，

$ 011, quad 022, quad 101, quad 202. $

隔开 $C$ 试试。它只有 1、2 两种号码。第 0 行全空，秩至多为 2。缺了一行，怎样补？

#note[请试着添一个 $C=0$ 的非零格，再检验新的第 0 行能否由原来的两行表示。下一页采用对称的补法，题 11 只补一格。]

#fresh()
#metadata(none)<ix-7.5-1>
#sub[第三张表是怎样找到的]

前两组分别固定了 $A,B$，第三组可以固定 $C=0$。让 $A,B$ 共享 $1,...,d-1$ 中的一个号码，就补入了所有 $(j,j,0)$。令 $U$ 在以下格子填 1，其余填 0。

$ (0,j,j), quad (j,0,j), quad (j,j,0), quad 1<=j<=d-1. $

取 $d=3$，按行查看新添的格子。尤其要看新增格子的最后一个数字，它决定展平中的行号。

#align(center,table(columns:4,align:center,stroke:0.4pt+gray,inset:6pt,[已加入],[新增的格子],[$C$ 可用行],[$r_C$],
[第一组],[$011,022$],[$1,2$],[2],
[前两组],[$101,202$],[$1,2$],[2],
[全部三组],[$110,220$],[$0,1,2$],[3]))
#figcap("表 7-1")[先看空行有没有补上，再查补上的行是否独立。]

检查最后一行的秩。隔开 $C$，用 $A B$ 作列号，去掉全零列，把列按 $11,22,01,10,02,20$ 排好，得到

$ mat(1,1,0,0,0,0;0,0,1,1,0,0;0,0,0,0,1,1). $

取列号 $11,01,02$。三列分别只有第 0、1、2 行是 1，抽出来正好是单位阵。只看没有空行并不够，这一步才排除了行与行之间的依赖关系。

对于任意 $d>=2$，同样取 $11$ 和所有 $0j$，就得到 $I_d$。由于恰有 $d$ 行，秩正好为 $d$。三种切割完全对称，各自的秩都是 $d$。还需检验 $P(U)<P(Y)$。

#fresh()
#sub[先看看小例子为什么不够用]

每一组格子只花 $log(d-1)$。理由是先让两人共享一个 $(d-1)$ 值号码，空着的一人只写 0，再把未使用的行列补齐。反向删去不用的坐标就能还原。第 7.4 节给出

$ P(U)<=underbrace(log(d-1)+3/2 log 3,B(d)), $
$ P(Y)=3/2 log d. $

刚才取 $d=3$，上界 $B(3)$ 恰好比目标大 1。能断言转换成功吗？不能。我们只知道 $P(U)$ 不超过某个数，这个数太大，就挡不住转换。

#sub[改哪一个量有希望]
三张表相加的额外费用 $3/2 log 3$ 不随 $d$ 增长。把 $d$ 翻倍，目标提高 $3/2$，单张表的费用大约只提高 1。下表将 $d$ 逐次翻倍。请比较中间两列，找出 $B(d)$ 首次低于目标的那一行。

#align(center,table(columns:4,inset:5pt,stroke:none,align:center,fill:(x,y)=>if y==0 {pale},[$d$],[$B(d)$ 约为],[$P(Y)$],[能否排除],
[4],[3.96],[3],[暂不能],
[8],[5.18],[4.5],[暂不能],
[16],[6.28],[6],[暂不能],
[32],[7.33],[7.5],[能]))
#figcap("表 7-2")[小数帮助选方向。要把最后一行写成证明，再做一次精确比较。]

表中的 32 提供了一个候选值。若没有计算器，怎样直接找出一个可用的整数？

#fresh()
#metadata(none)<ix-7.5-3>
#sub[用放缩挑一个肯定够大的数]

要找反例，只需有一个 $d$ 让 $B(d)<P(Y)$。不必先解出全部整数解。左右两边的对数真数不同，难以合并。试把左边的 $log(d-1)$ 换成稍大的 $log d$。

若连更大的左边也能小于右边，原来的不等式当然成立。因而只要

$ log d+3/2 log 3 < 3/2 log d. $

两边减去 $log d$，再乘 2，得到

$ 3 log 3 < log d. $

左边是 $log 27$。于是得出一条方便的充分条件。

#result("选数办法")[取任何整数 $d>27$，三次切割秩都合格，却不能从 $U$ 做出 $Y$。]

$32=2^5$ 就够了。若喜欢让目标值也成为整数，选 $64=2^6$，于是 $P(Y)=9$。由于 $27<64$，有 $3/2 log 3<3$，根本不用求 $log 63$ 的小数值就知道

$ P(U)<=log 63+3/2 log 3<6+3=9. $

#sub[再看一眼严格不等号]
取 $d=27$，放大后的两边刚好相等。可原来的 $log 26$ 严格小于 $log 27$，所以 27 也行。这提醒我们，方便挑数的条件可能留有余量。

这个对称构造来自文献 \[1\] 引言。下一页把问题改成，靠这条估计，最小究竟能取到多少？

#fresh()
#metadata(none)<ix-7.5-4>
#sub[如果真要最小值，放大的那一步要撤回]

回到 $B(d)<3/2 log d$。两边乘 2，把对数的和改成积，再利用对数的严格递增性。现在每一步都能倒着走，得到等价条件

$ 27(d-1)^2<d^3. $

从 27 往下试。26 也满足条件，$27 times 25^2=16875<17576=26^3$。再看表中的 24、25，比较第二、三列。

#align(center,table(columns:4,inset:6pt,align:center,stroke:0.35pt+gray,[$d$],[$27(d-1)^2$],[$d^3$],[判定],[24],[14283],[13824],[未通过],[25],[15552],[15625],[通过]))

24 不满足、25 满足，还不能排除 12 也满足。若能证明右端与 $(d-1)^2$ 的比值随 $d$ 递增，就能一次排除前面的一批整数。令 $f(d)=d^3/(d-1)^2$，则

$ f(d+1)-f(d)=(d^4-2d^3-2d^2+d+1)/(d^(2)(d-1)^2). $

通分后的分子是 $(d+1)^(3)(d-1)^2-d^5$，展开合并可整理成 $d^(2)(d^2-2d-2)+d+1$。当 $d>=3$ 时，$d^2-2d-2=(d-1)^2-3>=1$，所以差为正。还要单查 $f(2)=8$。

这样，$d>=2$ 时使这条上界严格小于目标的最小整数是 25。我们并没有证明 $d<25$ 时就能转换。能不能用别的工具检查先前失败的 $d=3$？

#fresh()
#metadata(none)<ix-7.5-5>
#sub[小尺寸时，找一个切割没有检查的性质]

回到 $d=3$。若三处的映射能把 $U$ 变成 $Y$，它们必须都可逆。比如第一处的矩阵若秩小于 3，隔开它以后，输出的列空间就在这个矩阵的像里，秩绝不可能为 3。另两处同理。

第二章学过用行向量消去一个下标。对目标 $Y$，在第一处只保留 0 号，余下两人得到的表只有左上角为 1，秩为 1。

这个动作若能放在转换之后，也能与第一处原来的矩阵合成一行 $(a,b,c)$，先作用在 $U$ 上。另两处仍做可逆变换，不改变秩。因此我们只要问，在 $U$ 的第一处能不能选一行，让剩下的表秩为 1？

$ M(a,b,c)=mat(0,b,c;b,a,0;c,0,a). $

拿 $011$ 核对，它在 $B C$ 的 $11$ 处写入 $a$。拿 $101$ 核对，它在 $01$ 处写入 $b$。请自己填完余下四项。

若 $b!=0$，第 0 行以 0 开头却含有 $b$，第 1 行以 $b$ 开头，两行独立。若 $c!=0$，同理看第 0 行和第 2 行。两种情形下秩都至少为 2。若 $b=c=0$，对角线是 $0,a,a$，秩只能是 0 或 2。无论怎样也做不到秩 1。

#note[这就用另一种方法解决了 $d=3$。上页的 25 回答的是“某条上界何时有用”。这里考察了再消去一个指标以后可能得到哪些秩，得到了更强的结论。]

#fresh()
#sub[如果原料真的是三根线呢]

上一例的三张表是相加的。回到第 4 章第 5 题，如果三条线同时工作，三个号码相互独立，会不会只要切割秩够大就能做成目标？

在三角形的 $A B,A C,B C$ 边分别写上独立的二值号码 $i,j,k$。三人各看见一对号码。每一刀都剪到两条线，秩恰为 4。三人共享一个四值号码的目标也恰好是这三个秩。

再试 $P$。仍用边长为 1 的正三角形。原料读数为 $1+1+1=3$，目标读数为 $3/2 log 4=3$。这次连 $P$ 也打平了。还有办法吗？

把上一页的方法搬过来。每处都由四维到四维，若能转换，三个矩阵都必须可逆。对目标只保留第一处的一个号码，就能让另两处得到秩 1。试试手上的原料。

在 $A$ 处对四种 $(i,j)$ 分别给系数 $c_(i j)$。$B$ 看见 $(i,k)$，$C$ 看见 $(j,k')$。表里哪几格能留下来？两人读的是同一条边，必须有 $k=k'$。所以把 $k$ 相同的行排在一起，把 $k'$ 相同的列排在一起，余下的矩阵就成了

$ mat(W,0;0,W), quad W=mat(c_(0 0),c_(0 1);c_(1 0),c_(1 1)). $

两块完全相同，秩只能是 0、2 或 4。另两处可逆的操作改变不了这个数。三刀都刚好够，仍然做不出一份四值共享号码。

#note[第 20 章会把平均费用逼近这条下界。那里允许成批制造，份数越来越多。这里排除的是恰好用这三根二值线做成一次指定的转换。]

#sec("7.6",[综合练习　方案数的下界])

三人站在单位正三角形的顶点。每张备选表都从一组线做出来，每组的加权线长不超过 24。要靠若干张表的普通和，精确做出三人共享的 20 比特。需要多少张？

单张表经过各地点的线性映射，$P$ 至多是原料的代价。目标的 $P$ 是 $3/2 times 20=30$。所以若用了 $m$ 张，必须有

$ 30<=24+3/2 log m. $

移项得 $log m>=4$，也就是 $m>=16$。这排除了 15 张以及更少的方案。至于 16 张究竟够不够，仍得给出构造或改进下界。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s7.2",[7.2 扫描值与谱泛函])[两种计算在直和上可以不同。谱泛函的数值使用第 6.8 节引用的平面谱系统定理。]

#scope("书内证明","s7.3",[7.3–7.4 求和法则])[把各块的对应基向量映到同一位置，证明普通和可由直和得到。先在给定系统中估计，再取上确界。]

#scope("书内证明","s7.5",[7.5 切割条件的反例])[由求和法则证明对称构造在 $d≥25$ 时不能转换。25 只是这条估计的临界值。另用收缩证明 $d=3$ 及三根独立二值线的反例，均不依赖谱系统的存在性。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(7,1,false)[两张非零表在同一系统中 $H$ 分别为 2、4，尺度为 2。求直和与张量积的 $H$。]

#drill(7,2,false)[本章开头的两根线改成九值和十六值。按前两点、后两点的顺序放好，求直和的扫描值 $C$ 和上确界 $P$，保留对数形式。]

#drill(7,3,false)[对第 7.5 节的对称构造取 $d=4$。写出隔开 $C$ 时能抽出单位阵的四个列号，按 $C=0,1,2,3$ 排列。]

#sub[概念辨析]

#drill(7,4,false)[仍用第 7.3 节的四阶矩阵，在复数上计算，两地相距 2。求两个对角块、直和与普通和各自的 $H$。若把第二块换成第一块的相反数，哪些答案改变？]

#drill(7,5,false)[若 $P(U)<=10$ 且 $P(Y)=9$，能否凭此断定 $Y ≼ U$？若把上界改成 8 呢？再构造一例，要求 $P(U)=10$、$P(Y)=9$，却做不出目标。]

#drill(7,6,false)[原式在 $d=27$ 时能排除转换，而书中给的充分条件写成 $d>27$。写出产生余量的那个严格不等号。]

#sub[方法选择]

#drill(7,7,false)[在边长为 2 的正三角形上，让三人共享 12 比特。每张表分别由一组线经局部线性映射做出。若 8 张表相加恰好做成目标，证明至少有一组原料的加权线长不小于 27。再假设其中 7 组各自最多花 24，证明余下一组至少要花 $3 log 2304$。]

#drill(7,8,false)[有人要用对称构造找一个 $d$，让目标值为整数且放大后的不等式严格成立。限 $d$ 为 2 的幂，找出最小可选号。]

#drill(7,9,false)[现知某个目标的 $P$ 为 30，尺度为 3，每个方案的代价最多 21。求至少需要多少个方案相加。若目标的 $P$ 改为 31 呢？]

#sub[独立证明]

#drill(7,10,false)[把 $d=3$ 的收缩证明推广到每个 $d>=3$。提示，消去第一处时系数记为 $a,b_1,...,b_(d-1)$，先看第 0 行，再看以非零数开头的行。]

#drill(7,11,false)[前两组保留，第三组只添 $(1,1,0)$，叫新表 $V$。对所有 $d>=2$ 证明三刀仍满秩。]

#drill(7,12,false)[沿用上题。保留每张表各自的分数，证明只要 $d>=10$ 就能排除目标。提示，取 $x=(d-1)^(1/3)$。]
#go(7)

#start(8,[张量幂与渐近比较])

印刷店做一块印版收 60 元，每印一张再收 2 元。班里要印运动会的海报，班长答应把每张的平均费用压到 2.01 元以下。他至少该订多少张？

印 $n$ 张，平均每张花 $a_n=(60+2n)/n=2+60/n$。要比 2.01 低，就得 $60/n<0.01$，所以 6000 张刚好不行，6001 张才够。印到一万张时，平均每张 2.006 元。你想再多省一位小数，我就把订单放大十倍。

#sub[先辨认谁在重复]
回到三角形上的任务。做两份共享比特时，各人手里的号码可以是 $00,01,10,11$。把同一人手里的两个位置合起来处理，一次映射可以同时用到两位。做 $n$ 份后，每人手里有 $2^n$ 种号码。

同一个目标 $Y$ 独立重复 $n$ 份，记作 $Y^(tensor n)$。我们关心的是总加权线长除以 $n$。目标本身的几何代价怎样变？

对每个系统 $H$，乘积变成和，所以 $H(Y^(tensor n))=n H(Y)$。把一列读数全部乘同一个正数，上确界也乘这个数，于是

$ P(Y^(tensor n))=n P(Y). $

若把两个非零目标 $X,Y$ 放在不同地点，先补一维的 1，使地点相同。每个系统都有 $H(X)+H(Y)<=P(X)+P(Y)$。两种不同的目标却可能由不同系统给出较高读数。按同一推理只能保证 $P(X tensor Y)<=P(X)+P(Y)$。

#sec("8.2",[数列极限的定义])

把印刷店的每张平均费用按份数列成 $a_1,a_2,...$，这样按次序排起来的一列数叫*数列*。我们说 $a_n$ 趋于 2，写作 $lim_(n->infinity) a_n=2$。要是店里每逢偶数张就免掉制版费，奇数张却总收每张 3 元呢？

新数列在无穷多项上等于 2。但若要求差额小于半元，无论从哪一项开始，后面总有奇数项与 2 相差 1 元。可见，数列趋于 2 要对足够靠后的每一项提出要求。

#note[*极限的定义*　对于任意 $epsilon>0$，都能找到一个正整数 $N$，使每个满足 $n>=N$ 的整数 $n$ 都有
$ abs(a_n-L)<epsilon, $
就称数列 $a_n$ 收敛到 $L$。这句话里的“任意”“能找到”“每个”叫作量词，次序决定了谁先做选择。]

用第一页原来的报价验一遍。给出 $epsilon$ 后，取

$ N=floor(60/epsilon)+1. $

这里 $floor(x)$ 是不超过 $x$ 的最大整数。于是 $N>60/epsilon$，只要 $n>=N$，就有 $abs(a_n-2)=60/n<=60/N<epsilon$。我们一次管住了后面全部的订单。

反过来，要推翻收敛到 $L$ 的说法，只需指定某个固定的正误差。对任意正整数 $N$，都能找到 $n≥N$，使 $abs(a_n-L)≥epsilon$。这里 $epsilon$ 必须事先选定。

#fresh()
#metadata(none)<ix-8.2-1>
#sub[先移动横线，再移动竖线]

横坐标是印刷张数 $n$，纵坐标是超出底价的费用 $60/n$。橙色横线依次表示容许误差 10、5、3。点恰好在线上不算合格。三幅图比例相同，请找出每一行第一个低于横线的点，核对蓝绿色竖线的位置。

#for (j,eps) in (10,5,3).enumerate(){
  let m = int(60/eps)+1
  sketch(303,80,((9,65,223,65,gray),(9,65-4*eps,223,65-4*eps,warm),(9+8*m,3,9+8*m,65,sea)),(..range(4,27).map(i=>(9+8*i,65-240/i,if i < m {warm} else {sea})),),((0,0,[$n>=4$]),(230,12,[$epsilon=#eps$]),(230,36,[$N=#m$]),(8+8*m,65,[#m])))
}
#figcap("图 8-1")[从第 4 项画到第 26 项。容许误差越小，满足要求的起点越靠右。]

第一行的第 6 项恰好等于 10，故从第 7 项起合格。第二行从第 13 项起，第三行从第 21 项起。第 27 点往后不必再画，因为分母继续增大，正的分数只会更小。

把问题反过来。若印刷店要你先确定 $N$，再让顾客任意挑误差，店家能保证成功吗？无论 $N$ 多大，取 $epsilon=60/N$，第 $N$ 项就恰好等于容许误差，不满足严格不等式。由此能看出为什么极限定义里不能交换那两个量词。

#fresh()
#metadata(none)<ix-8.2-2>
#sub[为什么不能先任取 $x$，再找 $M$]

极限中碰到的量词次序也会影响函数的有界性。考虑 $f(x)=1/x$，定义域为 $0<x≤1$。如果先指定一个 $x$，能否找出正数 $M$，使 $f(x)≤M$？

取 $x=1/2$ 时可取 $M=2$，取 $x=1/100$ 时可取 $M=100$。一般地，选 $M=1/x$ 就行。用 $forall$ 表示“对所有”，$exists$ 表示“存在”，可以写成

$ forall x in (0,1], quad exists M>0, quad f(x)<=M. $

如果先指定 $M$，同一条横线能否盖住整条曲线？图中橙线是 $M=4$。请先找到交点，再把横坐标减半，观察曲线与横线的位置。

#sketch(276,115,((19,99,258,99,gray),(19,99,19,4,gray),(19,59,242,59,warm),..range(5,44).map(i=>(19+5*i,99-440/i,24+5*i,99-440/(i+1)))),((46.5,19,sea),(74,59,warm)),((61,10,[$(1/8,8)$]),(82,44,[$(1/4,4)$]),(200,43,[$M=4$]),(246,83,[$x$]),(233,103,[$1$])))
#figcap("图 8-2")[交点横坐标为 $1/4$。取 $x=1/8$ 时，函数值已超过 4。]

同样的办法能排除任意 $M>0$。取 $x=1/(M+1)$。它在允许的范围内，且 $f(x)=M+1>M$。因此下式不成立。

$ exists M>0, quad forall x in (0,1], quad f(x)<=M. $

#note[怎样想到这个 $x$？先写出要破坏的式子 $1/x>M$。比 $M$ 大的数很好找，先写 $M+1$，再倒算 $x$。第 11.2 节会把横线换成系数高度的界，仍要问能不能每个批量各换一条线。]

#fresh()
#metadata(none)<ix-8.2-3>
#sub[为什么两边取极限，严格不等号会多出一横]

看两列单价 $a_n=2-1/n$ 和 $b_n=2+1/n$。每一次都是前者便宜。若两边都取极限，难道能写 $2<2$ 吗？

差额 $2/n$ 始终为正，却趋于 0，因而两个极限可能相等。原来较小的那一列，极限有可能反而较大吗？

#result("保序性")[若 $a_n$ 趋于 $A$，$b_n$ 趋于 $B$，且从某一项起总有 $a_n<=b_n$，则 $A<=B$。]

用反证法。假设 $A>B$。要让这件事和原来的次序冲突，只需找一条横线，让后面的 $a_n$ 全在线上方，$b_n$ 全在线下方。取两者的中点，就能用同一个误差控制两列。

$ c=(A+B)/2, quad epsilon=(A-B)/2. $

由极限定义，过了第一道门槛有 $a_n>A-epsilon=c$。过了第二道门槛有 $b_n<B+epsilon=c$。把这两道门槛和原不等式生效的门槛中最大的记作 $N$。第 $N$ 项便同时满足 $a_N>c>b_N$ 和 $a_N<=b_N$。矛盾。

#sub[怎样才能保住严格不等号]

假如前一列从某项起每件至少便宜三角，即 $a_n+0.3<=b_n$，对这两边用刚才的结论，得到 $A+0.3<=B$，这就能肯定 $A<B$。给每项都加 0.3 不会改变离新极限的距离。

#note[把 0.3 换成 $1/n$，还能断定 $A<B$ 吗？本页开头的两列已经给了一个反例。]

#fresh()
#metadata(none)<ix-8.2-4>
#sub[两列数一起算，怎样选门槛]

设 $a_n -> A,b_n -> B$，两个极限都是有限实数。想让和离 $A+B$ 不到一分钱，先让每一项离自己的极限不到半分钱。取两个门槛中较大的一个，此后便有

$ abs((a_n+b_n)-(A+B))<=abs(a_n-A)+abs(b_n-B). $

把一分钱换成任意 $epsilon>0$，便证明和的极限是 $A+B$。减法同理。误差乘固定常数 $c$ 后，大小只乘 $abs(c)$，故 $c a_n -> c A$。

乘法要多想一步。把 $a_n b_n-A B$ 拆成两段，每段只让一个因子改变。先把 $b_n$ 换成 $B$，再把 $a_n$ 换成 $A$，得到

$ abs(a_n b_n-A B)<=abs(a_n)abs(b_n-B)+abs(B)abs(a_n-A). $

等到 $abs(a_n-A)<1$，第一项里的 $abs(a_n)$ 就有固定上界 $abs(A)+1$。此后只要两个误差都小于 $epsilon/(abs(A)+1+abs(B))$，就能让右边小于 $epsilon$。

若 $B!=0$，等到 $abs(b_n-B)<abs(B)/2$，便有 $abs(b_n)>abs(B)/2$。于是

$ abs(1/b_n-1/B)=abs(b_n-B)/abs(b_n B)<=2 abs(b_n-B)/abs(B)^2. $

这就证出了倒数的极限，再用乘法便有 $a_n/b_n -> A/B$。

#note[*夹逼*　若从某项起 $a_n<=x_n<=b_n$，且 $A=B$，只要两端都已进入离 $A$ 不到 $epsilon$ 的区间，夹在中间的 $x_n$ 也一定进去了。因此 $x_n -> A$。]

#sec("8.3",[大写与小写的渐近记号])

在一张 $n$ 份的账单上多收 $sqrt(n)$ 元。印一百份要多付 10 元，一万份要多付 100 元。可每份分到的费用从 0.1 元降到 0.01 元。因为 $sqrt(n)/n=1/sqrt(n)$，只要 $n>1/epsilon^2$，每份就不到 $epsilon$ 元。

*小写的 o*　若 $a_n/n$ 趋于 0，写作 $a_n=o(n)$。这个记号描述一整列数的增长。$60$、$sqrt(n)$、$-sqrt(n)$ 都行。若多收的是 $n/1000000$，除完永远剩百万分之一，反倒不行。

#sub[怎样证明对数项是 $o(n)$]
找整数 $k$ 使 $2^k<=n<2^(k+1)$。分子往大里估，分母往小里估，得到

$ 0<=(log n)/n<(k+1)/2^k. $

当 $k>=1$，最右边相邻两项的比是 $(k+2)/(2k+2)<=3/4$。从 $k=1$ 的值 1 开始，每走一步最多剩四分之三。这样真的能任意小吗？把 $(4/3)^j=(1+1/3)^j$ 乘开，光取常数项和一次项就有 $1+j/3$。取倒数可知 $(3/4)^j$ 趋于零。随 $n$ 增大，$k$ 也不断增大，所以 $log n=o(n)$。

#note[大写的 $O(n)$ 要求存在常数 $K>0$ 和正整数 $N$，使每个 $n>=N$ 都满足 $abs(a_n)<=K n$。$7n+3$ 就可以取 $K=10$。$O(1)$ 表示有界，$o(1)$ 表示趋于零。]

#fresh()
#metadata(none)<ix-8.3-1>
#sub[两个小写的 o 可以相消吗？]

若 $r_n=o(n)$，又有 $s_n=o(n)$，能推出 $r_n=s_n$ 吗？试取 $r_n=1$ 和 $s_n=sqrt(n)$。两列数除以 $n$ 以后都趋于零，可它们的差的绝对值还会越来越大。

在 $r_n=o(n)$ 里，等号右边只说明左边的数列有怎样的性质。读到这里，把整句还原成“$r_n$ 除以 $n$ 趋于零”。遇到两处 $o(n)$，可以先分别给它们起名，再做运算。

例如已知 $u_n=3n+o(n)$ 和 $v_n=3n+o(n)$。写成 $u_n=3n+r_n$ 和 $v_n=3n+s_n$，就知道相减时能消掉的是 $3n$。余下的部分满足

$ abs((u_n-v_n)/n)<=abs(r_n/n)+abs(s_n/n). $

给定 $epsilon>0$，在两项各自小于 $epsilon/2$ 所需的起点中取较大的一个。此后左边就小于 $epsilon$。所以可以断定 $u_n-v_n=o(n)$。

*试一试*　若 $m_n=2^sqrt(n)$，写 $m_n=2^(o(n))$ 是说 $m_n$ 趋于 1 吗？

取二进制对数，$(log m_n)/n=1/sqrt(n)$ 趋于零，这才是这个记号的含义。$m_n$ 本身仍会任意大。若要表示方案的个数，可以把指数换成不超过 $sqrt(n)$ 的最大整数，比值依然趋于零。

#sec("8.4",[次指数个方案的求和代价])

把 $m_n$ 张表相加，求和法则的上界中多出 $Delta(S) log m_n$。地点固定，摊到每份多出来的费用只看 $(log m_n)/n$。表中从左向右看，先取二进制对数，再除以 $n$。哪一行的平均费用没有趋于零？

#align(center,table(columns:3,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[方案数 $m_n$],[每份的选择位数],[极限],[$n^5$],[$(5 log n)/n$],[$0$],[$2^floor(sqrt(n))$],[$floor(sqrt(n))/n$],[$0$],[$2^floor(n/100)$],[$floor(n/100)/n$],[$1/100$]))

第一行用到了第 8.3 节的结论。第二行把分子放大到 $sqrt(n)$ 就能判断。第三行的读数离 $1/100$ 不到 $1/n$，去掉的小数部分影响越来越小。

若正整数列 $m_n$ 满足 $log m_n=o(n)$，就称方案数是*次指数*的，也写作 $m_n=2^(o(n))$。把极限定义拆开，这就是说不论你给出多小的常数 $c>0$，总有一个门槛，过了它就一直有 $m_n<2^(c n)$。

#sub[第二行到底有多大]
令 $k=floor(sqrt(n))$，则 $n<(k+1)^2$。对任何固定的正数 $p$，

$ log(n^p)<2p log(k+1). $

因为 $(log(k+1))/(k+1)$ 趋于 0，右边最终小于 $(k+1)/2<=k$。取回二的幂，第二行的方案数最终超过 $n^p$。可见每份选择费趋于零，仍容得下比任何固定次幂都多的方案。

#sec("8.5",[上极限与下极限])

如果批量为奇数时每件 3 元，偶数时每件 5 元，这列报价没有极限。若只关心买得足够多以后，单价还能低到哪里去，就得换个问法。

先略去前 $N-1$ 项，给余下的数找一条水平线，使每项都在这条线上或上方。这样的高度叫作下界。所有下界中最大的叫*下确界*，记作 $inf$。例如 $3+1/n$ 每一项都大于 3，但给定 $c>3$，只要 $n>1/(c-3)$ 就有 $3+1/n<c$。它的下确界是 3。

把第 $N$ 项起的下确界记作 $b_N$。再略去一项，原来的下界仍是下界，所以 $b_N$ 只能增大或不动。让 $N$ 越来越大，$b_N$ 的极限叫作原数列的*下极限*。

$ b_N=inf_(n>=N) a_n, quad liminf_(n->infinity) a_n=lim_(N->infinity)b_N. $

这里用了实数的单调有界收敛定理，下一页用上确界说明理由。若 $b_N$ 无上界，记下极限为 $+infinity$。若每个尾部都没有有限下界，记为 $-infinity$。

把下确界换成上确界，同样得到*上极限* $limsup$。刚才的奇偶报价，从任意一项起的尾部都同时出现 3 和 5，故下极限为 3，上极限为 5。

#note[*试一试*　让头一万份全部免费，两个极限会变吗？从第 10001 项起，各个尾部都不受影响。]

#fresh()
#metadata(none)<ix-8.5-1>
#sub[为什么尾部下确界有极限]

先用一列数试验。若 $a_n=3-1/n$，任意一个尾部的最小值就是它的第一项。所以 $b_1=2$，$b_2=2.5$，$b_3=3-1/3$。这些下确界逐渐增大，从未达到 3，却越来越接近 3。一般情形中，谁来代替 3？

假设 $b_N$ 都是实数，且这列数有上界。我们使用实数的基本性质，即*非空且有上界的实数集合一定有上确界*。取
$ L=sup {b_N:N=1,2,…}. $
给定 $epsilon>0$。$L-epsilon$ 比最小的上界还小，不可能是上界。因此存在某个 $N_0$ 满足 $b_(N_0)>L-epsilon$。这只找到了合格的一项。要说明以后的项全合格，正好用到单调性。对每个 $N≥N_0$，
$ L-epsilon<b_(N_0)≤b_N≤L. $
因此 $abs(b_N-L)<epsilon$，即 $b_N$ 趋于 $L$。

若没有上界，给定任意实数 $M$，总能找到 $b_(N_0)>M$。以后的每一项都大于 $M$，这就是趋向 $+infinity$ 的含义。对 $-a_n$ 使用同一论证，可以处理上极限。

#note[这里单调的是 $b_N$。原来的 $a_n$ 可以一直上下交替。]

#sec("8.6",[从极限不等式到具体费用])

有人证明每份造价 $a_n$ 满足 $liminf a_n>=3/2$。你给他看一张一万份的账单，每份只花 1.49。这能推翻他的结论吗？

看一列假想的价格 $a_n=3/2-1/sqrt(n)$。第 10000 项恰好是 1.49，每一项甚至都低于一块半。可任意指定一条低一点的线 $3/2-epsilon$，只要 $n>1/epsilon^2$，后面所有项就都在这条线之上。于是下极限仍是 $3/2$。图中蓝绿色横线是 1.50，橙线是 1.25。沿点列往右看，注意越过橙线后是否还会返回。

#sketch(287,79,((6,4,284,4,sea),(6,21,284,21,warm),(6,5,6,75,gray),(207,21,207,74,gray)),(..range(1,23).map(i=>(15+12*i,4+68/calc.sqrt(i),sea)),),((12,24,[$1.25$]),(57,7,[$1.50$]),(212,60,[$n=16$])))
#figcap("图 8-3")[第 16 项正好碰到 1.25。此后的点都在这条橙线上方。]

#note[*一般说法*　$liminf a_n>=c$ 等价于对每个 $epsilon>0$，都存在门槛 $N$，让所有 $n>=N$ 满足 $a_n>=c-epsilon$。]

为什么两个方向都行？若下极限至少是 $c$，总能找到某个尾部，其下确界超过 $c-epsilon$，否则连它的极限也不超过这条线。反过来，若有这样的门槛，往后的每个尾部都以 $c-epsilon$ 为下界，所以下极限至少是 $c-epsilon$。若下极限还小于 $c$，选更小的正误差便得矛盾。

把每项取相反数，每个尾部的上确界变成原下确界的相反数。同理，$limsup a_n<=c$ 恰好表示对每个 $epsilon>0$，都有门槛 $N$，使 $n>=N$ 时总有 $a_n<=c+epsilon$。

#fresh()
#metadata(none)<ix-8.6-1>
#sub[为什么有限份数与极限给出不同的下界]

设三个人在单位正三角形的顶点。要做 $n$ 份三人共享的二值号码，允许准备 $n$ 张表，最后把它们按对应格子相加。若最贵的一张表所用的线总费用为 $M_n$，第 7 章的求和法则给出
$ 3/2 n≤M_n+3/2 log n. $
例如 $n=16$，费用下界为 $24-6=18$，平均每份只有 $18/16=1.125$。$n=1024$ 时，平均下界变为 $1.5-15/1024$。可见，即使下界的极限是 1.5，在有限批量中仍要扣除一项。

#sub[推广到任意独立共享号码]
设 $Y$ 是独立共享号码的积。用 $m_n$ 组线各做一张表，相加恰好得到 $Y^(tensor n)$。最大的加权线长记为 $M_n$。第 7.4 节给出 $n w(Y)≤M_n+Delta(S) log m_n$。移项并除以 $n$，得

$ M_n/n>=w(Y)-Delta(S)(log m_n)/n. $

若 $S$ 固定且 $m_n$ 为次指数，扣除项趋于零。对任意 $epsilon>0$，从某项起扣除项恒小于 $epsilon$，故 $liminf M_n/n>=w(Y)$。

#note[这里限制的是所有方案中最大的费用。它不要求每一张表都同样昂贵，也没有保证存在恰好达到下界的构造。]

#fresh()
#metadata(none)<ix-8.6-2>
#sub[只有整箱优惠，零头怎么办]

知道某个批量的平均费用很低，能否保证所有大订单也都做得便宜？假设每 12 份合起来做，平均每份花 1.6 元，单独做一份花 2 元。现在要 125 份，不能整除怎么办？

一个办法是做 11 箱，再丢掉 7 份。可丢弃成品在题目里一定允许吗？我们换一种算法，只假定不同批次可以并排完成，费用相加。

$ 125=10 times 12+5. $

先做十箱，再逐份补上五份。总费用至多 $120 times 1.6+5 times 2=202$。平均 $202/125=1.616$。多出的 0.016 怎么来的？那五份各贵 0.4，总共多花 2，摊给了 125 份。

#sub[不指定余数时，怎样估计总费用]
若 $n=12q+r$，$0<=r<12$，按此法估计总费用 $L_n$，

$ L_n<=1.6(n-r)+2r=1.6n+0.4r. $

现在想把每份费用压到 1.61 以下。无需知道 $n$ 除以 12 的余数。利用 $r<=11$，只要 $4.4/n<0.01$，即 $n>=441$，就稳妥了。

#note[最后一步是在找统一的门槛。某个特别合适的批量能做得好，配合补零头的办法，才变成所有足够大的批量都能做得好。]

#fresh()
#metadata(none)<ix-8.6-3>
#sub[一箱到底该装多少份]

假定每份单独做要花 $B$，每个正整数 $k$ 都有一种做 $k$ 份的方案，总费用为 $L_k$，取 $L_1=B$。若一切费用非负，所有平均价就有下确界，记作 $a$。

能否直接取平均价格最低的一箱？如果 $L_k=k+1$，每箱的平均价都是 $1+1/k$，总可以找到更便宜的批量。

给定容许误差 $epsilon>0$。超过下确界的部分有两个来源。一是所选批量的平均价可能稍高，二是零头要单独做。为使两项之和小于 $epsilon$，分别控制在 $epsilon/2$ 以内就够了。

#sub[先挑箱子，再等订单足够大]
由下确界的定义，可固定一个 $k$，使 $L_k/k<a+epsilon/2$。否则 $a+epsilon/2$ 也会是下界。按 $n=q k+r$ 做，$0<=r<k$。由 $q k≤n$ 得 $q/n≤1/k$，再由 $r<k$ 得平均费用满足

$ (q L_k+r B)/n<=L_k/k+(k B)/n. $

现在 $k$ 已经固定。取 $n>2 k B/epsilon$，最后一项就小于 $epsilon/2$。于是每个这样大的订单，都有一个平均价低于 $a+epsilon$ 的做法。

#note[若另有 $L_(m+n)<=L_m+L_n$，可反复用这条不等式得到 $L_n<=q L_k+r B$。再用 $L_n/n>=a$，便证明 $L_n/n$ 趋于 $a$。若没有这条假设，上面的论证只替新拼出的方案作了保证。]

#sec("8.7",[近似对下界的影响])

在相距 1 的两点间做 $n$ 份二值线，目标矩阵是 $I_(2^n)$。若把最后一个对角元改成零，秩少了 1，代价少了

$ log(2^n)-log(2^n-1)=log(1+1/(2^n-1)). $

取 $n=10$，损失不到 0.002。若把一半对角元改成零呢？剩下的秩是 $2^(n-1)$，代价由 $n$ 降至 $n-1$。损失整整 1，摊到每份也只有 $1/n$。这两次都说明丢掉多少秩和丢掉多少对数秩，得分开问。

再把表恢复成单位矩阵。现在准许每格随意加上一个偶数。两行两列时，对角元仍为奇数，另外两格仍为偶数。行列式是奇数减去偶数，绝不可能为零。

对任意阶单位矩阵也可用奇偶性判断。行列式的展开式从每行每列各选一格相乘，再按规定带上正负号。只有选中整条主对角线的一项是奇数，其余每项都有偶因子。比如三阶时，第一行有三种选法，第二行还剩两种，第三行只剩一种。六项里一奇五偶。无论多少阶，正负号都不改奇偶，一项奇数加减若干偶数仍是奇数，绝不会为零。第 10 章会说明为什么这保证了满秩。

#sub[同时允许两种改动呢]
给原矩阵加一张数值很小的误差表，再给每格加任意偶数。误差只要带上小数，奇偶性就没法照搬了。任加偶数又能使最后的表离原表任意远。下一章要先弄清一件事，一张有许多格子的误差表，多小才算小？

#sec("8.8",[综合练习　渐近费用])

固定的地点尺度为 4，目标每份的几何代价为 6。若用 $n^2$ 张表相加，精确做成 $n$ 份目标，最贵的一组原料每份至少花多少？

按第 8.6 节，$M_n/n>=6-(8 log n)/n$。取 $n=16$，下界是 4。取 $n=1024$，变成 $6-80/1024$，约为 5.922。能否说从此再也买不到每份 5.9 的价格？

只算一个位置还不够。取 $2^k<=n<2^(k+1)$。当 $n>=1024$，就有 $k>=10$。由第 8.3 节的估计，

$ (8 log n)/n<8 (k+1)/2^k<=88/1024<0.1. $

现在可以肯定，从 1024 份起，每个批量都至少有一组原料的加权线长超过 $5.9n$。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","c8",[8.1 张量幂])[固定系统逐项相加，再取上确界。题 13 给出两侧估计，不要求上确界能取到。]

#scope("书内证明","s8.2",[8.2 数列极限])[由定义证明保序性、四则运算与夹逼。取倒数时要求极限非零。]

#scope("书内证明","s8.3",[8.3–8.4 增长速度])[二进制分段证明对数为低阶项，说明次指数个方案的额外费用平均趋于零。]

#scope("书内证明","s8.5",[8.5–8.6 上、下极限])[从实数的上确界性质推出单调有界收敛，再证明下极限判据及非负次可加数列的平均极限。]

#scope("书内证明","s8.7",[8.7 偶数扰动])[证明单位矩阵加任意偶数矩阵后行列式仍为奇数。由此推出满秩须用第 10 章的行列式判据。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(8,1,false)[按本章开头的报价，若要保证每张的平均费用与 2 元之差严格小于 0.002 元，最小门槛 $N$ 是多少？若把严格小于换成不超过呢？]

#drill(8,2,false)[三人每人各有一个三值下标。独立重复四份，在同一人手中合并下标。每人有多少种选择？若原来三人共享的是同一个号码，有多少个非零格？]

#drill(8,3,false)[按第 8.6 节整箱与零头的报价做 131 份，求总费用和比整箱均价多付的总额。]

#sub[概念辨析]

#drill(8,4,false)[逐一判断 $3n, sqrt(n), (-1)^n$ 是否为 $O(n)$，是否为 $o(n)$。]

#drill(8,5,false)[若有无穷多项满足 $abs(a_n-2)<0.001$，数列必收敛到 2 吗？把 0.001 换成任意正误差再判断。]

#drill(8,6,false)[若 $a_n=4+(-1)^n-1/n$，求上、下极限。有人说只要 $a_n<3$ 出现无穷多次，下极限就一定小于 3。用这列数说明缺了什么条件。]

#sub[方法选择]

#drill(8,7,false)[判定 $m_n=n^2 2^floor(sqrt(n))$ 是否为次指数。再把平方根换成 $n/8$，设地点尺度为 4，目标每份代价为 6，按第 8.6 节精确制造。求和法则对最贵一组原料的每份费用的下极限给出什么下界？]

#drill(8,8,false)[取 $m_n=2^floor(sqrt(n))$，尺度为 4。哪一个门槛能保证每份选择费用严格小于 0.04？不必最小。]

#drill(8,9,false)[有人给出前一万项恰好等于 2 的价格表。构造两种后续报价，使下极限分别为 1、3。]

#drill(8,10,false)[只会按 $2^k$ 份成批做，$k$ 可取任意非负整数，每一批的总费用都等于份数加 1。允许任意并排组合。如何让每份费用趋于 1？]

#sub[独立证明]

#drill(8,11,false)[证明两个正整数次指数序列的乘积和它们的和仍是次指数。]

#drill(8,12,false)[已知 $L_n>=0$ 且 $L_(m+n)<=L_m+L_n$。不用下确界，先固定 $k$，证明 $limsup L_n/n<=L_k/k$。]

#drill(8,13,false)[若非零张量 $T$ 的每份代价为 $P(T)$，证明 $P(T^(tensor n))=n P(T)$ 时为何不必假设某个系统正好给出最大值？]
#go(8)

// VOL2
#fresh()
#(head.update)("卷首问题")
= 第二卷　算术张量几何 <vol2>
#sub[改动多少才能降低秩]
二阶单位矩阵的两列线性无关。要是允许每个格子改动一点点，能不能把它改成一个秩为 1 的矩阵？只把右下角的 1 擦掉倒是立刻就行。可这一下改动了整整 1。

再给你一种免费操作，每格都可加上 8 的整数倍。把左上角改成 $1+8m$，再把两个非对角格都改成 8。要使第二行是第一行的倍数，比较第一列，倍数只能是 $8/(1+8m)$。再把右上角的 8 乘上它，右下角就必须是

$ 64/(1+8m). $

请先试 $m=8$。得到 $64/65$，离 1 只有 $1/65$。改用 $m=800$ 呢？那个分数反而快到 0 了。原来使某一个数很大可以制造小分数，却未必能制造*靠近目标*的小误差。

#sub[怎样让右下角趋近于 1]
把两个非对角格都改成 $8k$，左上角改成 $64k^2+1$。右下角应填 $64k^2/(64k^2+1)$。现在差额为 $1/(64k^2+1)$，而另三格的改动全部是 8 的倍数。核对一下行列式，它确实是零。

第 9 至 13 章追查右下角的分母要付出多少代价。第 13A 至 13E 章接着试改条件，算几何下界能否达到。第 14 至 17 章换一种衡量大小的方法。第 18 至 20 章可以选读。

#note[若从这一卷开始，请先确认能用 $a d-b c$ 判断二阶矩阵的秩是否为 2。切割与极限分别在第一卷第 3.7、8.2、8.5 节。]

#start(9,[整除误差与数值误差])

一只转盘沿圆周均匀刻了 8 格，指针停在 0。现在请你把它顺时针拨到第 1 格。小林一口气拨了 $25+1/16$ 格。你会在记录纸上给他记多大的误差？

若记录的是手指带着指针走过的路程，小林多走了 $24+1/16$ 格。若只检查指针最后停在哪儿，他只偏了 $1/16$ 格。多转的三圈，最后根本看不出来。

多走的部分里，有多少整圈？把起点 0 到各位置的路程沿直线量。在下图从 1 出发，每遇到一个与目标重合的位置就停一下。

#sketch(294,73,((13,32,283,32,gray),(21,32,261,32),(261,32,276,32,warm)),((21,32),(101,32),(181,32),(261,32),(276,32)),((18,41,[1]),(98,41,[9]),(175,41,[17]),(254,41,[25]),(270,10,[$Z$]),(106,10,[每段一圈])))
#figcap("图 9-1")[青线从 1 到 25，分成三段，每段长 8。橙线从 25 到 $Z$，长 $1/16$，图中特意放大。]

把目标记作 $Y$，实际给出的答案记作 $Z$。要从答案回到目标，我们可以分两次修正。

$ 1=(25+1/16)+(-24)+(-1/16). $

沿图从右往左读，先退三圈，取 $G=-24$。再退一小段，取 $L=-1/16$。只要 $G$ 是 8 的整数倍，大小不限。我们希望余下的修正量 $L$ 的绝对值尽量小。

#note[把答案改成 5，试着补回 1。退 4 格，或先退一整圈再前进 4 格，都免不了半圈的偏差。这说明即使允许随便加减整圈，仍有些答案怎么也不合格。]

#fresh()
#sub[要求更高，答案反而更容易找吗]

有个看似简单的办法。无论答案 $Z$ 是多少，都取 $G=Y-Z$，再令 $L=0$。这样问题岂不是结束了？

拿刚才的转盘试一试。$Y-Z=-24-1/16$。把它当成整圈修正，指针就要转过三整圈又多一点。这就不符合约定，因为 $G$ 必须是 8 的整数倍。

把余下的小数归入 $L$ 就解决了这个问题。可是，为什么还要限制 $Z$ 的写法？试比较两张写给转盘操作员的纸条。

$ Z_1=25+1/16, quad Z_2=25+1/1024. $

只看最终偏差，第二张更准。若操作员只能对准尺上已有的刻度，哪张能照做？两把尺都从 25 量到 26。沿上、下两排分别找出 25 右边的第一条刻度。

#sketch(291,81,((14,23,274,23),(14,58,274,58),..range(5).map(i=>(14+65*i,18,14+65*i,28,gray)),..range(17).map(i=>(14+16.25*i,53,14+16.25*i,63,gray))),((30.25,58),(14,23,sea),(79,23,sea)),((8,0,[25]),(61,0,[$25+1/4$]),(268,0,[26]),(24,66,[$Z_1$])))
#figcap("图 9-2")[上排每小格长 $1/4$，下排长 $1/16$。橙点是 $Z_1$。$Z_2$ 离 25 更近，落在下排第一小格内。]

第一张用下排的尺子就够了。要量出第二张指明的位置，还得把下排第一小格再平分成 64 份，因为 $1/1024=(1/16)/64$。因此，写出答案所需的位数和答案的误差要分开考虑。

这里有三个可以分别调整的要求。隔多少格才算一整圈？最后允许偏多少？手里最细的尺子能读到哪一位？以后每碰到一张近似表，我们都会问这三个问题。

#sec("9.2",[二进有理数与双误差分解])

两个人都说“精确到三位”，一个指可以写三位二进制小数，另一个指两整数相差 $2^3$ 的倍数。试把允许的数分别列出来。

$ …,-1/8,0,1/8,2/8,… quad "和" quad …,-8,0,8,16,… $

第一列相邻两数的间隔是 $1/8$，第二列是 8。两者相除，$(1/8)/8=1/64$。要把这两种约定分清，我们给它们各起一个名字。

分母能写成 2 的非负整数次幂的有理数，称为*二进有理数*。例如 $3/8=0.011$（二进制），整数也都合格。$1/3$ 不合格，因为任何 2 的幂都不能被 3 整除。写 $2^k ZZ$ 表示一切形如 $2^k j$ 的数，其中 $j$ 遍取整数，$k$ 可以为负。

#note[*两种误差*　取整数 $b≥0,q≥1$。给定由若干独立共享号码取张量积得到的目标张量 $Y$。它的每个分量都是 0 或 1。近似张量 $Z$、整除误差 $G$ 和数值误差 $L$ 都与 $Y$ 形状相同。我们要求
$ Y=Z+G+L, quad Z_i in 2^(-b) ZZ, quad G_i in 2^q ZZ. $
下标 $i$ 指任意一格。称 $b$ 为分母位数的上限，$q$ 为整除位数的下限。]

章首 $Z=25+1/16$ 的例子可取 $b=4,q=3$。提高 $b$，准许的答案更多。提高 $q$，准许的整圈修正更少。能否在固定 $b$ 时把非零误差取得任意小？将每个分量乘以 $2^b$，得到

$ 2^b L_i=2^b Y_i-2^b Z_i-2^b G_i. $

右边三项都是整数。所以每个非零的 $L_i$ 至少有 $2^(-b)$ 的绝对值。这就是限制分母的一个直接后果。

#fresh()
#metadata(none)<ix-9.2-1>
#sub[下标只有一个，怎样指出矩阵的某一格]

取 $b=2,q=3$。有两张表，请先检查 $Z$ 的每格是否都属于 $2^(-2) ZZ$，再找一张合适的 $G$。

$ Y=mat(1,0;0,1), quad Z=mat(9,1/2;-1/4,1). $

双线体的 $ZZ$ 表示全体整数，普通斜体的 $Z$ 是这道题给的矩阵。$2^(-2) ZZ$ 是把每个整数乘 $1/4$ 得到的集合。怎样检查一个数是否在里面？反过来乘 4，看结果是不是整数即可。这里 $4Z$ 的四格依次为 $36,2,-1,4$，都合格。

等式 $Y=Z+G+L$ 要在每一格成立。写成 $Y_i=Z_i+G_i+L_i$ 时，一个 $i$ 可以代表一对行列号。譬如 $i=(1,1)$ 时，等式要求

$ 1=9+G_(1,1)+L_(1,1). $

要让最后一项尽量小，能否把前面多出来的 8 全部抵消？可以。$-8$ 属于 $2^3 ZZ$。再看 $i=(1,2)$，须有 $0=1/2+G_(1,2)+L_(1,2)$。这次 $-1/2$ 不在 $8 ZZ$ 里，最接近它的 8 的倍数是 0。照这样逐格做，得到

$ G=mat(-8,0;0,0), quad L=mat(0,-1/2;1/4,0). $

请回到原式，尤其核对左下角的正负号。换成三阶张量时，$i$ 就可以代表三个号码。每次仍只比较同一位置上的四个数。

#sec("9.3",[逐格选取整除误差])

先只看一个格子。目标与答案相差 $x=Y-Z$，整除要求是 $q=3$。若 $x=13$，你会选 $G=8$ 还是 $G=16$？前者要补上 5，后者只需减去 3。要是 $x=-13$ 呢？选 $G=-16$，剩下 $L=3$。

把 8 换成 $m=2^q$。在数轴上，$x$ 总会落在两个相邻的倍数之间。找出整数 $k$，使

$ k m≤x<(k+1)m, quad r=x-k m. $

左端点距它 $r$，右端点距它 $m-r$。左端点再往左，距离只会增加，右边也一样。因此所有容许的拆法中，能做到的最小误差恰好是

$ min_(G in m ZZ) abs(x-G)=min(r,m-r). $

如果 $r=m/2$，两头一样近。此时 $L$ 可以取 $m/2$，也可以取 $-m/2$。比如 12 距 8 和 16 都是 4。

#sub[一张表怎样办]
给每一格各选一个最近的倍数，就把每个 $abs(L_i)$ 都压到了最小。由于这些选择互不牵制，最大的那一个误差也随之最小，所有误差的平方和也最小。

#note[*试一下*　若还要求 $abs(L)<m/2$，一个格子能有两种合格拆法吗？两个不同倍数至少相距 $m$，而两段都短于 $m/2$ 的距离加起来仍不到 $m$。因此至多一种。]

#fresh()
#metadata(none)<ix-9.3-1>
#sub[最小的每一格与最小的整张表]

先看四个分量。目标是 $(1,1,1,1)$，答案是 $(9,9,9,8)$。另一位同学交的是 $(9.5,9.5,9.5,9.5)$。仍然每 8 格算一圈。请独立算出两份答案的最后一格分别要补多少。

核对时从上往下读每一列。两份答案都退一整圈，剩下的偏差集中在一格，还是分散到四格？

#align(center,table(columns:3,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[修正],[第一份答案],[第二份答案],[$G$],[$(-8,-8,-8,-8)$],[$(-8,-8,-8,-8)$],[$L$],[$(0,0,0,1)$],[$(-1/2,-1/2,-1/2,-1/2)$]))
#figcap("表 9-1")[第一列答案只需在末格加 1，第二列答案每格都要减 $1/2$。]

我们已经知道怎样选每一格的 $G$。可要评出哪份答案更好，还得有办法把一整行的偏差化成一个数。

试把 $L$ 的各格直接相加。第一份合计为 1，第二份合计为 $-2$。那若第三份的 $L$ 等于 $(2,-2,2,-2)$ 呢？总和为零，四项却都非零。正负抵消后，单看总和就会漏掉这些误差。

再试两种办法。若每个零件都要装进一个大小固定的槽里，最偏的那个决定能否装上。第二份每个偏差都只有一半，更合用。若关心的是偏差向量的长度，想想直角三角形，两个方向的偏差得先平方再相加。第一份的平方和为 1，第二份也是 1。

#note[把“差得最多的是哪一格”和“全部偏差合起来有多长”各写成一个算式。下一节会给这两个数命名，还要找出能从其中一个推出另一个的最强保证。]

#sec("9.4",[矩阵范数与相对误差])

同一张百格表上，甲只在一格少写了 1，乙在每一格都少写了 $1/10$。若只看最糟的一格，乙好得多。若把一百个偏差当成一个向量的分量，两人却打了个平手。因为

$ 1^2+0^2+…+0^2=100 times (1/10)^2. $

把这两种比较方法写成公式。对至少有一个分量的有限数组 $T$，下面分别定义*逐项最大范数*和*弗罗贝尼乌斯范数*（简称 F 范数）。本章把矩阵的所有元素排成一个向量，所以这里的最大范数只取单个元素绝对值的最大值。

$ norm(T)_∞=max_i abs(T_i), quad norm(T)_F=sqrt(sum_i abs(T_i)^2). $

若数组有 $D$ 格，平方和至少包含最大那一格的平方，至多为它的 $D$ 倍。开方得

$ norm(T)_∞≤norm(T)_F≤sqrt(D) norm(T)_∞. $

甲只有一格非零，左边取等号。乙每一格的绝对值都一样，右边取等号。这说明两个界对一般数组都不能再改进。

在两张非零表上各改错一个格子，偏差都是 1。原来一张只有两个 1，另一张却有一百个 1，能说损失一样大吗？试用目标 $Y$ 的长度作单位，对固定的分解 $Y=Z+G+L$，定义*相对误差* $ε=norm(L)_F/norm(Y)_F$。抹去 $I_4$ 的一个 1，误差长度为 1，目标长度为 2，故 $ε=1/2$。同样抹去 $I_(100)$ 的一个 1，$ε$ 只有 $1/10$。

#fresh()
#metadata(none)<ix-9.4-1>
#sub[两种长度都能叫作范数吗？]
“范数”有三条要求。长度非负，且只在零向量上等于零。把向量乘以数 $c$，长度乘以 $abs(c)$。两个向量相加后的长度不超过各自长度之和。前两条可直接代入上面的定义检查。第三条叫作三角不等式。

最大范数的情形，逐格都有

$ abs(A_i+B_i)<=abs(A_i)+abs(B_i)<=norm(A)_∞+norm(B)_∞. $

右边与 $i$ 无关，左边取最大值仍满足不等式。F 范数的情形，先把每个和的绝对值用两项绝对值之和估计。展开平方，得到

$ norm(A+B)_F^2 <= norm(A)_F^2+2sum_i abs(A_i) abs(B_i)+norm(B)_F^2. $

由柯西不等式，$sum_i abs(A_i) abs(B_i)$ 至多是 $norm(A)_F norm(B)_F$。代回去正好凑成 $(norm(A)_F+norm(B)_F)^2$，开方即得。

#sub[把两张表做张量积]
若要同时完成两次任务，目标会从 $A,B$ 变成 $A tensor B$。此时相对误差的分母怎样变？积的格子按 $(i,j)$ 编号，把平方和先对 $j$ 求，再对 $i$ 求，

$ sum_(i,j) abs(a_i b_j)^2=(sum_i abs(a_i)^2)(sum_j abs(b_j)^2). $

因此 $norm(A tensor B)_F=norm(A)_F norm(B)_F$。做 $n$ 份目标时，相对误差的分母就是 $norm(Y)_F^n$。

*换成普通矩阵乘法呢？* $I_2 I_2=I_2$，左边的范数是 $sqrt(2)$，两个范数相乘却是 2。上面算的是 $I_2 tensor I_2=I_4$，四个 1 都留下来了。

#fresh()
#metadata(none)<ix-9.4-2>
#sub[该除以格子数，还是除以目标的长度]

同样抹去一个 1，请在两张表里各试一次。

$ A=mat(1,0;0,1), quad B=mat(1,1;1,1). $

两张表都是四格，改动的长度都等于 1。若除以格子数，两次都得到 $1/4$。但 $A$ 的两个非零格已经少了一半，$B$ 的四个非零格只少了四分之一。

换成长度之比，前者是 $1/sqrt(2)$，后者是 $1/2$。再把相对误差平方，正好得到上面两种比例。这是 0、1 表中只擦去若干个 1 时特有的简便读法。

#sub[多添几列零会不会白捡精度]
给 $A$ 右边添一百列零，近似表也在相应位置补零。两表的差仍只有一个 1。按格子数平均，结果一下子缩小到 $1/204$。用相对误差，目标长度与改动长度都没有改变，仍得 $1/sqrt(2)$。

再试一种改变。把所有数都改成原来的十倍，连偏差也乘十。分子和分母各多出一个 10，相对误差仍然不动。

#note[*把问题倒过来*　若一个 $r$ 阶单位矩阵的每一格都允许偏 $δ$，能保证相对误差至多多少？这里有 $r^2$ 格，故偏差长度至多为 $r δ$。目标长度是 $sqrt(r)$，相除得 $sqrt(r)δ$。所有格子的偏差都等于 $δ$ 时取到这个界。]

#sec("9.5",[单位矩阵的秩一近似])

目标是 $I_3$。如果只准写一个简单张量 $u tensor v$，能否至少把三个对角格写对？可以。先挑三个非零数作 $u$ 的分量，再把各自的倒数写进 $v$。先看一种选法，下一页再倒推这些数是怎么挑出来的。

$ vec(1,8,64) tensor vec(1,1/8,1/64)=mat(1,1/8,1/64;8,1,1/8;64,8,1)=Z. $

请遮住主对角线。下三角的三个数都是 8 的倍数，可以用 $G$ 消去。上三角的三个数都不超过 $1/8$，用 $L$ 消去。取

$ G=mat(0,0,0;-8,0,0;-64,-8,0), quad
L=mat(0,-1/8,-1/64;0,0,-1/8;0,0,0). $

这样 $Z+G+L=I_3$。$G$ 满足 $q=3$，而小误差只有

$ ε=sqrt((2/64+1/4096)/3)≈0.10246. $

把 8 改成 1024，64 随之改成 $1024^2$。秩始终只有 1，整除位数从 3 提到了 10，相对误差还不到千分之一。会不会只用一个简单张量，什么单位矩阵都能逼近？

#note[*先看代价*　若前三个数是 $1,2^q,2^(2q)$，右上角必为 $2^(-2q)$，单这一格就要求 $b≥2q$。把它舍入成零试试。四角组成的小方阵的行列式（下章叫二阶子式），原来等于 0，现在等于多少？]

#fresh()
#metadata(none)<ix-9.5-1>
#sub[为什么会选 1、8、64]

假如还没见过刚才的表，只要求两个对角格等于 1。试在纸上写

$ Z=mat(1,x;y,1). $

它要有秩 1。用第一章的二阶判据，$1-x y=0$，所以 $x y=1$。若两个数的绝对值都想小于 1，立刻遇到矛盾。我们得利用还允许有一笔整除误差这个条件。

令 $y$ 交给 $G$ 去抵消。最小的正的合格数是 8，那么 $x$ 就是 $1/8$。反过来看，放得越大的那个数越容易把另一边压小。代价是另一边的分母也越大。

现在往右下角再添一个 1。为让右下角重现相同的二阶小表，先填离对角线最近的四格。

$ mat(1,1/8,?;8,1,1/8;?,8,1)
 quad → quad mat(1,1/8,1/64;8,1,1/8;64,8,1). $

左上角的 1 已经决定了第一列与第二列的比例。第二列又决定了第三列要比它小 8 倍。两个问号都没有选择的余地。

*停一下。* 若把右上角的 $1/64$ 舍入为 0，分母要求立刻降低。可四角组成的二阶方块变成 $mat(1,0;64,1)$，行列式是 1。只改了这么小的一个数，秩至少回到了 2。

秩一矩阵的每个二阶子式都必须为零。下一章将利用这种约束，研究限制分母以后还能把秩降到多低。

#sec("9.6",[综合练习　推广到任意阶])

对 $I_3$，从第一行往下每走一步，数值乘 $2^q$。往右每走一步，数值除以 $2^q$。要逼近任意正整数阶的 $I_r$，保留这个规律。取正整数 $q$，行列都从 1 编号。在第 $i$ 行、第 $j$ 列写

$ Z_(i j)=2^(q(i-j))=2^(q i)2^(-q j). $

右边的两个因子分别只看行号和列号，故 $Z$ 的秩为 1。用 $G$ 消去下三角，$L$ 消去上三角。怎样逐项计算误差？先固定 $k=j-i>0$。列号 $j=i+k$ 不能超过 $r$，所以行号 $i$ 只能从 1 取到 $r-k$。这 $r-k$ 格的数都等于 $2^(-q k)$。将平方和除以 $norm(I_r)_F^2=r$，得到

$ ε^2= sum_(k=1)^(r-1) (r-k)/r 2^(-2q k) ≤ 1/(2^(2q)-1). $

最后一步，令 $x=2^(-2q)$。把每个系数放大到 1，得到 $x+…+x^(r-1)=(x-x^r)/(1-x)≤x/(1-x)$。

上界里已经找不到 $r$。可右上角的分母是 $2^((r-1)q)$，其余格子的分母都整除它。所需最小的 $b$ 恰为 $(r-1)q$。把阶数翻倍，所需位数增加 $(2r-1)q-(r-1)q=r q$。所以这个构造虽然把相对误差控制在与阶数无关的范围内，分母位数却随阶数增加。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s9.3",[9.3 选择整除误差])[逐格选最近的整倍数即可使数值误差的绝对值最小。若恰在两个倍数中间，取法不唯一。]

#scope("书内证明","s9.4",[9.4 两种范数])[由平方和比较最大偏差和弗罗贝尼乌斯范数，给出可取等的界，并说明张量积的范数怎样计算。]

#scope("书内证明","s9.5",[9.5–9.6 秩一构造])[逐条平行于主对角线的斜线求和，得到与阶数无关的相对误差上界。该构造所需分母位数恰为 $(r-1)q$。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(9,1,false)[取 $Y=1,Z=10+3/8,q=3$。求最小的 $b$，再求使 $abs(L)$ 最小的两笔修正。]
#drill(9,2,false)[令 $q=2$。把 $x=-7,6,19/4$ 分别写成 $G+L$，其中 $G$ 是 4 的倍数，$abs(L)$ 最小。有并列的答案要写全。]
#drill(9,3,false)[按第 9.6 节的秩一构造，取 $r=3,q=2$。算出 $ε^2$ 和最小的 $b$。若坚持 $b≤10$，最多能将 $q$ 提到多少？]

#sub[概念辨析]
#drill(9,4,false)[设 $b=4$，$Z=3/8$ 是否合格？把 $b$ 改成 2 呢？若 $G=16$，分别取 $q=3$ 和 $q=5$，结果怎样？固定 $Z,G$，怎样调整 $b,q$ 能保证原来合格的数仍然合格？]
#drill(9,5,false)[一张表只有一格偏差为 1，其余全为零。若允许再添零行零列，最大范数、F 范数和每格平方的平均数各怎样变化？]

#sub[方法选择]
#drill(9,6,false)[目标为 $I_(100)$。甲抹去一个 1，乙在每个格子上加 $1/64$。两人均取 $G=0$，允许的分母位数 $b>=6$。若验收要求每格偏差不超过 $1/10$，谁通过？若改成相对误差不超过 $1/10$ 呢？]
#drill(9,7,false)[给定 $I_r$，有人要求 $q=5$，同时只给 $b=12$。按第 9.6 节的秩一办法，最大能做到几阶？若要求四阶，改哪一项能满足？]

#sub[独立证明]
#drill(9,8,false)[$Y$ 为非零的 0、1 数组，$Z=0$，$q≥1$。证明 $ε≥1$，并举出取等号的拆法。]
#drill(9,9,false)[给一个非零的 0、1 表 $Y$。若只把其中的 $k$ 个 1 改成 0，$G=0$，证明 $ε^2$ 恰是擦掉的 1 占原有 1 的比例。]
#drill(9,10,false)[设一张 $r$ 阶秩一方阵的对角格都是 1，紧贴对角线下方的每一格都是 $2^q$ 的非零整数倍。证明若它的各格都能写成分母为 $2^b$ 的分数，必有 $b≥(r-1)q$。提示　先试三阶。把第 2 行第 1 列与第 3 行第 2 列相乘，再看它与右上角的关系。]
#go(9)

#start(10,[行列式与矩阵秩下界])

上章用秩一矩阵近似 $I_3$，最细要用到 $1/64$。若把分母限制为 8 的约数，同时要求 $G$ 逐格被 8 整除，还能用秩一矩阵使相对误差不超过 $1/4$ 吗？本章所有矩阵都取实数作系数，秩也在实数域上计算。

先拆开来看。去掉 $L$，设 $Y=I_2$。这时 $Z=I_2-G$ 的对角格都是奇数，另外两格都是偶数。行列式中，奇数乘奇数，减去偶数乘偶数，结果只能是奇数。因此秩为 2，损失为零。

反过来去掉 $G$。拿 $I_2$ 和下面这张秩一表比一比。

$ Z=1/2 mat(1,1;1,1), quad L=1/2 mat(1,-1;-1,1). $

四个格子各错一半，误差平方和为 1。直接擦掉单位阵右下角的 1，秩同样降到 1，误差平方和也为 1。还有更省的做法吗？稍后会证明，少一个独立方向至少要付出这么多。

#sub[两种误差同时出现时，先估计哪个矩阵]
把 $I_r=Z+G+L$ 中的 $L$ 移到左边。给中间的量取个名字。

$ I_r-L=B=Z+G. $

从左边看，小误差保证 $B$ 的秩很高。从右边看，如果 $Z$ 的秩太低，大块行列式里就不得不大量使用 $G$ 提供的因子 2。我们要对同一个非零行列式求上界和下界，再比较这两个界。

#fresh()
#sub[为什么单独检查每个元素不够]

只看 $I_r$ 中的一个 1。要拿 $Z$ 的一个格子去逼近它，很容易，直接填 1 就行。甚至把所有对角线位置都填对，仍没有阻止第九章的秩一表。秩牵涉几行怎样互相依赖，最好同时看几行。

先试 $r=2$。如果 $Z$ 是秩一表，我们知道 $det Z=0$。这条等式比较沿两条对角线的乘积，可以把“相互依赖”翻译成一个数。可把 $I_2-G-L$ 代进 $det Z$，会遇到怎样的乘积？

$ Z=mat(1,-1/8;-8,1), quad det Z=1-(-1/8)(-8)=0. $

这里 $G$ 的左下格是 8，$L$ 的右上格是 $1/8$。两数相乘刚好得到 1。你既不能用“一个因子很小”断言乘积很小，也不能用“另一个因子被 8 整除”断言乘积被 8 整除。

#sub[能让两种修正永不相乘吗]
在两条等式 $B=I_2-L$ 和 $B=Z+G$ 中，各自只出现一种修正。只要两边都算 $det B$，左式给出数值估计，右式给出整除条件。右式仍有 $G$ 与 $Z$ 的元素相乘，但现在 $Z$ 的每个分母都整除 $2^b$，每项最多能约去几个因子 2 是可以估计的。

#note[现在还有一个严重的缺口。若 $det B=0$，无论它该被多大的数整除、绝对值又该多小，都不会矛盾。下一页只研究一件事，怎样找到一个肯定不为零的数。]

#fresh()
#sub[如果整个行列式恰好为零]

假设目标是 $I_3$。先别求一般公式，试着观察两次擦除。

请从左到右数一数各矩阵还剩几个非零对角元。先计算三阶行列式，再只看各自左上角的两行两列。

#align(center,table(columns:3,stroke:none,inset:4pt,fill:(x,y)=>if y==0 {pale},[原表],[擦去右下角],[再擦去中间],[$mat(1,0,0;0,1,0;0,0,1)$],[$mat(1,0,0;0,1,0;0,0,0)$],[$mat(1,0,0;0,0,0;0,0,0)$],[秩为 3],[秩为 2],[秩为 1]))
#figcap("表 10-1")[后两个三阶行列式都为零，左上角的二阶行列式却一个为 1，一个为 0。]

即使矩阵的行列式为零，仍可能找到一个小些的方阵，其行列式不为零。

那么一直看左上角行不行？若擦去的是中间那个 1，第二张表就换成了

$ mat(1,0,0;0,0,0;0,0,1). $

这次得盖住第 2 行和第 2 列。再把剩下的 1 随列交换搬走，就连选取的行号和列号也可能互不相同。值得寻找的量渐渐清楚了。

#result("接下来的计划")[先找尽可能大的方阵，使它的行列式非零。再从 $I_r-L$ 证明这样的方阵足够大，从 $Z+G$ 证明它的行列式至少含有多少个因子 2。]

要把这条路走通，先得给三阶、四阶直至任意阶的行列式下定义。希望定义保留二阶行列式的两条性质。行的和可以逐行拆开，有相同的两行时行列式等于零。

#sec("10.2",[行列式的排列定义])

二阶行列式 $a d-b c$ 中，两个乘积都从每行、每列各选了一格。三阶时第一行有三种选择，第二行只剩两种，第三行只剩一种。一共六种。按行记下选中的列号，分成两组。

$ (+) quad 123,231,312 quad quad (-) quad 132,213,321. $

怎样决定符号？看一对数，若较大的数排在前面，就叫一个*逆序*。例如 231 中，2 和 3 都排在 1 前面，有两个逆序。逆序数为偶数时取正号，奇数时取负号。把六个乘积带上符号相加，定义

$ det mat(a,b,c;d,e,f;g,h,i)
 = a e i+b f g+c d h-a f h-b d i-c e g. $

对 $s$ 阶方阵，照这个规则把 $1,…,s$ 的全部排列都用一次，得到它的*行列式*。每个乘积恰含第一行一格，因此把第一行写成两个向量的和，就能用分配律把整个行列式拆成两个。同样，第一行乘 $c$，每个乘积都只多一个因子 $c$，行列式也只乘 $c$。任一行都如此，这两条合称*逐行线性*。整张表乘 $c$ 呢？每行都要提出一次，故 $det(c A)=c^s det A$。

交换相邻两行，对应的排列只颠倒了相邻两个数，逆序数的奇偶改变，故行列式变号。隔着 $k$ 行交换要做 $2k+1$ 次相邻交换，仍然变号。

#note[把同一组选格从按行读改成按列读，左下和右上这类颠倒顺序的格子对仍是原来那些。故转置不改变行列式，关于行的规则也适用于列。]

#fresh()
#metadata(none)<ix-10.2-1>
#sub[行列式中为什么要有正负号]

一个同学提出，六种选法都是从每行每列各取一格，干脆全部用正号。拿两行相同的表试一试。

$ mat(1,1,0;1,1,0;0,0,1). $

选 123 有一个乘积 1，选 213 又得一个 1。其余乘积都为 0。若全部取正，结果是 2，没能检出两行相同。可见交换前两行以后，同样大小的两个乘积应该带相反的符号。

从 123 取正号开始，每次只换两个相邻位置，沿两条路走到 321。

上下两条路径各经过哪些排列？请沿每条线检查交换的位置。数字前的正负号表示这一项在行列式中的符号。

#sketch(300,97,((40,48,97,15),(138,15,182,15),(220,15,260,48),(40,48,97,79),(138,79,182,79),(220,79,260,48)),(),((5,42,[$+123$]),(101,9,[$-213$]),(186,9,[$+231$]),(264,42,[$-321$]),(101,73,[$-132$]),(186,73,[$+312$])))
#figcap("图 10-1")[从 123 到 321，沿两条路径都交换了三次，所以 321 对应的乘积取负号。]

你可能会担心，换另外一条路走到同一排列会不会得到相反的答案？数逆序就解决了。交换相邻两数，除此二者之间的先后改变，任何第三个数仍在它们的同一侧。逆序数只会增加或减少 1。走过的步数和最终逆序数奇偶性必然相同。

反过来，只要排列没有从小到大排好，就一定有一对相邻数前大后小。交换这一对，逆序数减少 1。有限次之后回到顺序排列。这说明每个排列都能用图中的走法到达，而且符号始终自洽。

#sec("10.3",[非零子式与秩])

行列式有个方便之处。两行相同，交换它们使 $det M=-det M$，于是 $2 det M=0$。在实数域中可以除以 2，故 $det M=0$。若某行是其余行的线性组合，逐行线性把行列式展开后，每一项都有重复行，结果也为零。

因此给一行加上另一行的倍数，行列式不变。在展开后多出来的一项中，先把倍数提出，剩下的行列式恰好有两行相同。

从任意矩阵里保留 $s$ 行、$s$ 列，所得方阵的行列式叫作一个 $s$ 阶*子式*。挑出的行号与列号可以不同。例如

$ M=mat(1,2,0;2,4,0;0,0,3). $

左上角的二阶子式为零。改取第 1、3 行和第 2、3 列，得到 $2 times 3-0=6$。这就证实有两行独立。

#sub[只知道秩能省掉多少尝试]
若 $rk M=s>0$，选取超过 $s$ 行必然相关。删去某些列，原有的线性关系仍成立。故超过 $s$ 阶的子式全为零。

例如上面的 $M$ 秩为 2，所以唯一的三阶子式必为零。还剩一个方向要证。秩是 $s$，上哪儿找一个非零的 $s$ 阶子式？

#fresh()
#metadata(none)<ix-10.3-1>
#sub[要找到非零子式，难道要挨个尝试]

给你两行四列。只许保留两列，怎样找出一个非零的二阶子式？

$ A=mat(0,2,4,1;0,6,12,5). $

按顺序取前两列，行列式为零。改取第 2、3 列，算出 $24-24=0$。与其继续猜，试着消一次元。第 1 列全零，跳过。第 2 列的 2 可以做主元。用第二行减去第一行的三倍，得到

$ A'=mat(0,2,4,1;0,0,0,2). $

第 3 列虽然有个 4，下面已经是零，给不出第二个主元。现在答案很明白了，取第 2、4 列。消元前后分别有

$ det mat(2,1;6,5)=10-6=4, quad det mat(2,1;0,2)=4. $

#sub[该保留消元前的哪部分]
刚才对两行做的减法，只看第 2、4 列也能原样做。先截取再消元，与先消元再截取，给出同样的结果。因此我们找回了原表中的一个非零子式。

这里用了一个容易忽略的条件。做减法的两行都留在了小表里。若你先对整张大表消元，让没选中的一行加到选中的行上，截取后就缺了那一行，不能再照原样撤销。所以接下来我们先选独立的行，接着只在它们中间消元。

#fresh()
#metadata(none)<ix-10.3-2>
#sub[把选列的办法用到任意大小的表上]

取 $s$ 个独立行。若前几列都是零，怎么办？和刚才一样，跳过它们。只在还没做过主元的那些行中，从左往右找第一个含非零数的列。把含这个非零数的行换到这些行的最上方，圈出这个数作为主元，用它把下方同一列消成零。

第一步之后，余下的行在第一个主元处以及它左边全为零。因此下一个圈一定比上一个圈靠右。若在行还没用完时找不到新主元，余下的行必全为零。可是每步都可逆，原来的 $s$ 行彼此独立，不可能出现零行。

现在只保留圈过的 $s$ 列，按原顺序排。圈出的数恰好落在对角线上，其下方全为零。最后一行只能选最后一格，倒数第二行只能选倒数第二格，依此类推。行列式正好是这些主元的乘积，非零。

倒着撤销行变换，最多改变符号。这样就证明了，非零矩阵的秩等于所有非零子式中最大的阶数。

#note[*自己挑一次*　把前例的第四列改成 $(1,3)^T$。消元后第二行全零。这和上面哪句话有冲突？没有。改完以后第二行恰为第一行的三倍，一开始就挑不出两个独立行。]

#fresh()
#metadata(none)<ix-10.3-3>
#sub[沿两个不同方向量长度，平方能直接相加吗]

用矩阵近似单位矩阵时，某些方向可能完全被压成零。要把几个方向上的损失加起来，先来看一个平面问题。

向量 $v=(1,0)$ 长为 1。取两支长度都是 1 的向量 $u=(1,0)$ 和 $w=(3/5,4/5)$。它们不平行，可以作平面的一组基。沿这两个方向，$v$ 的投影长度的平方和是多少？

$ (v dot u)^2+(v dot w)^2=1+9/25. $

比 $v$ 本身的长度平方还大。为什么会多出 $9/25$？$v$ 沿第一支向量的投影已经是它的全长，第二支向量向右倾斜，又把它的一部分算了一次。

如果第一支仍取 $u$，第二支改为竖直方向就好了。到了高维，怎样算出这个方向？试从 $w$ 中减去沿 $u$ 方向的一段 $t u$。剩下的向量要与 $u$ 垂直，这个要求给出

$ 0=(w-t u) dot u=w dot u-t, $

其中用到了 $u dot u=1$。于是 $t=3/5$，剩下 $(0,4/5)$。除以它的长度，就得到 $(0,1)$。

#note[这一改动没有缩小两支向量张成的空间。把减去的那部分加回来，就能还原 $w$。如果两支向量原先都在某个矩阵的核里，作它们的线性组合仍在核里。这样一来，既能保留被压成零的方向所张成的空间，又可以用勾股定理计算长度。]

#sec("10.4",[核的维数与误差平方和])

假如 $B=I_r-E$，且 $B u=0$，那么 $E u=u$。例如 $B=mat(1,0;0,0)$ 把单位向量 $(0,1)^T$ 映为零，$E$ 就把它映到自身。我们想把核中这些方向上的误差换算成所有矩阵元素的误差平方和。

若 $B$ 的秩为 $s$，它的核有 $r-s$ 维。怎样把各方向上的误差平方加起来，又保证没有重复计数？要用彼此垂直的单位向量。

从核的一组基出发，先把第一支除以自身长度，记作 $u_1$。第二支 $v$ 先减掉投影 $(v dot u_1)u_1$，再除以剩余长度。以后每次都减去在已有各单位方向上的投影。与 $u_j$ 点乘时只剩 $v dot u_j-(v dot u_j)=0$。所得向量也不为零，否则原来的基就相关了。这样得到核的一组标准正交基。再添入原先拼不出的方向，照样处理，直到凑齐整个空间的基 $u_1,…,u_r$。

为什么还要凑齐？想把每一行的长度都算足，只看核里的投影可能漏掉一截。设 $E$ 的第 $i$ 行是 $v_i$，现在有 $v_i=sum_(j=1)^r (v_i dot u_j) u_j$。由勾股定理，换序求和得

$ sum_(j=1)^r norm(E u_j)^2
= sum_i sum_(j=1)^r (v_i dot u_j)^2=norm(E)_F^2. $

前 $r-s$ 个方向在核里，每一项恰为 1。其余项非负，于是

#note[$ r-rk B ≤ norm(I_r-B)_F^2. $
当 $B$ 为对角阵，对角线上恰有 $s$ 个 1，其余为 0 时，等号成立。把误差分散给更多格子也无法低于这个数。]

#fresh()
#metadata(none)<ix-10.4-1>
#sub[为什么计算误差时要用正交基]

回到章首的二阶例子。把 $Z$ 记作 $B$，$L$ 记作 $E$。在通常的两条坐标轴上，$E$ 的两列都只有 $1/sqrt(2)$ 那么长。能不能换一组基，使其中一个单位方向的误差正好是 1？

$ u=1/sqrt(2) vec(1,-1), quad v=1/sqrt(2) vec(1,1). $

直接做乘法，$B u=0$，$B v=v$。所以 $E u=u$，$E v=0$。顺着这两支互相垂直的向量看，误差全部集中在第一支上。

灰线为坐标轴。先找左图中代表 $u,v$ 的橙色和青色线段，再看右图中各自的端点经 $E$ 作用后落在哪里。

#sketch(300,108,((10,54,126,54,gray),(68,102,68,7,gray),(68,54,111,97,warm),(68,54,111,11),(176,54,292,54,gray),(234,102,234,7,gray),(234,54,277,97,warm),(131,54,169,54),(163,49,169,54),(163,59,169,54)),((111,97),(111,11,sea),(277,97),(234,54,sea)),((116,89,[$u$]),(116,5,[$v$]),(144,34,[$E$]),(244,41,[$E v=0$]),(194,87,[$E u=u$])))
#figcap("图 10-2")[$u$ 保持不变，$v$ 的端点落在原点。两个方向的误差平方和为 $1+0=1$。]

假若方向不垂直，分别量它们的误差就可能重复。比如再添一个靠近 $u$ 的单位向量 $w=(3,-1)/sqrt(10)$。有 $E w=(2,-2)^T/sqrt(10)$，故 $norm(E w)^2=(4+4)/10=4/5$。于是 $u,w$ 虽然独立，两个误差平方相加却是 $1+4/5$，超过整张表的平方和 1。

上页选基时减掉投影，就是为了让每一个方向只算一次。

#sec("10.5",[矩阵乘积的行列式])

接下来要从矩阵的长度推测行列式的大小。先证明一条乘法公式。设 $U,V$ 都是二阶方阵，$V$ 的两行叫 $v_1,v_2$，$U$ 的两行分别是 $(a,b),(c,d)$。那么 $U V$ 的两行就是

$ a v_1+b v_2, quad c v_1+d v_2. $

把两行的和分别拆开，行列式共有四项。两次都取 $v_1$ 或都取 $v_2$，就有重复行。剩下的两项，一项给出 $a d det V$，另一项交换了行，给出 $-b c det V$。

任意阶时也这样算。每行从 $V$ 里挑出一个行向量，前面乘上 $U$ 中相应的系数。挑到相同行的项全为零。剩下的选择恰好对应行号的各个排列。

按相邻交换把一个排列恢复为顺序，每次交换一对前大后小的相邻数，逆序数恰少 1。于是这项的行列式等于 $det V$ 乘上该排列的符号。把 $det V$ 提出来，余下那些系数连同符号恰好拼成 $det U$。因此

$ det(U V)=(det U)(det V). $

#sub[一个有用的特例]
令 $V=U^T$。若 $U$ 各行两两垂直，长度分别为 $a_1,…,a_s$，那么 $U U^T$ 各格是行与行的点积，只在对角线上留下长度平方。再用转置不变性，

$ (det U)^2=det(U U^T)=a_1^2 ⋯ a_s^2. $

所以垂直各行的行列式绝对值等于行长之积。

#sec("10.6",[长度对行列式的限制])

两条长度分别为 3 和 4 的边围成平行四边形，面积最多是 12。若两条边不垂直，可以把第二条边沿底边方向的分量去掉。底和高都不变，第二条边却短了。

要从斜边的长求面积上界，去掉哪段投影才合适？比较两幅示意图的水平底边和橙色竖线。

#sketch(278,72,((12,63,96,63),(12,63,49,9),(49,9,133,9),(96,63,133,9),(49,9,49,63,warm),(180,63,264,63),(180,9,264,9),(180,63,180,9,warm),(264,63,264,9)),(),((56,32,[高]),(200,31,[底 × 高])))
#figcap("图 10-3")[橙线是高。将左图上边平移到右图的位置，底和高均不变，斜边变短。]

将一行中平行于另一行的分量减掉，行列式也保持不变。这个代数事实使上述平面方法可以推广到任意维数。

设 $s$ 阶方阵 $C$ 的行长为 $a_1,…,a_s$。若行相关，行列式已经为零。否则按第 10.4 节的办法逐行减去投影，暂时不要除以长度。每次只减去前面各行的线性组合，行列式不变。新行彼此垂直，长度都没有增加。由上节可知 $abs(det C)≤a_1 ⋯ a_s$。

#sub[把平方和用进去]
第 9 章给我们的误差界只能控制所有元素的平方和。怎样用和来限制积？令 $m=(a_1^2+…+a_s^2)/s=norm(C)_F^2/s$，即各行长度平方的平均数。若这些平方不全相等，选其中两个 $x<m<y$，把它们换成 $m$ 与 $x+y-m$。总和不变，两个数的乘积增加了

$ m(x+y-m)-x y=(m-x)(y-m)>0. $

其余数非负，总乘积不会减小。每换一次，至少多一个数等于 $m$，有限次后各数全相等。故所有平方的乘积至多为 $m^s$。开方得到

#note[$ abs(det C)≤(norm(C)_F/sqrt(s))^s. $]

#sec("10.7",[从展平表中选取子矩阵])

第 10.4 节的估计以单位阵为目标，可一次切割常常得到长方形的表。既然秩为 $r$ 的矩阵可以用行列变换化成单位块，能否直接化简？要小心。为了消元而把某行除以 3，整除误差就可能带上分母。把一行的 100 倍加到另一行，又会放大普通误差。

我们需要一种既不引入分母，又不放大平方和的操作。交换两行、删掉一行都行。只用这些操作和相应的列操作，能找到单位阵吗？

设切口左侧有一个内部二值号码 $u$，跨过切口的号码 $v$ 也取 0、1，右侧还有一个内部二值号码 $w$。先删去一侧内把同一号码写成两个不同数的行或列。留下的行按 $(u,v)$、列按 $(w,v)$ 排序，两边都用 $00,01,10,11$ 的次序。

先遮住各行号和列号的第一位，只比较第二位。两个第二位相等时填 1，否则填 0。能从这张表中找出几块互不重叠的二阶单位阵？

#align(center,table(columns:5,inset:6pt,stroke:0.4pt+gray,fill:(x,y)=>if x==0 or y==0 {pale},[行　列],[00],[01],[10],[11],[00],[1],[0],[1],[0],[01],[0],[1],[0],[1],[10],[1],[0],[1],[0],[11],[0],[1],[0],[1]))
#figcap("表 10-2")[把行、列分别每两个分成一组。四个小方块都有相同的对角线。]

只有 $v$ 需要隔着切口对上。左边把 $u$ 从 0 改为 1，右边的合格填法没有改变，于是下半张表和上半张相同。右边改动 $w$ 也一样。所以共有四个互不重叠的 $I_2$。

#fresh()
#sub[跨过切口的号码，在同一侧也要相等吗]

让甲乙丙三人共享一个 0 或 1，把甲乙放左边，丙放右边。只有一个号码，它还跨过了切口。左边没有内部号码可查，我们能把四行全留下吗？

请只看左边的两位行号。哪些行号已经违反了三个人共享同一号码的条件？再沿浅橙色的两行检查。

#align(center,table(columns:3,inset:(x:13pt,y:5pt),stroke:0.4pt+gray,fill:(x,y)=>if x==0 or y==0 {pale} else if y==2 or y==3 {rgb("#fceae1")},[甲乙　丙],[0],[1],[00],[1],[0],[01],[0],[0],[10],[0],[0],[11],[0],[1]))
#figcap("表 10-3")[01、10 都让甲乙的号码不同，无论丙取哪一列，这两行都只能填零。]

删掉 01、10 两行，剩下的才是 $I_2$。试想有人只查完全落在左侧的号码。他会把一个四行两列的矩阵原封不动地交回来。秩倒也等于 2，可是下面要用到的两行单位阵还没有被选出来。

#note[检查时用手遮住另一侧。光凭眼前这一侧，你能断定这行绝不可能出现 1 吗？同一号码若出现几次，就要逐一比对。]

#fresh()
#metadata(none)<ix-10.7-2>
#sub[四块单位阵，误差集中在哪一块]

现在固定一次切割，把独立共享号码的积 $Y$ 展平，秩记为 $r$。只要同一侧把同一个号码写成几个不同值，就删掉这一行或这一列。跨过切口的号码也要检查。先按各自一侧的内部号码分组，再把跨过切口的号码串按相同顺序排好。设跨过切口的号码串有 $d$ 种可能。每一对行组与列组的交叉处都是 $I_d$，因为行列的号码串相等时，那个位置才填 1。各行组只是同一组 $d$ 行的重复，而只取一块就已经有 $d$ 个独立行。故总秩恰为 $d$，即 $d=r$。

回到有三个二值号码 $u,v,w$ 的例子，留下的部分就是

$ mat(I_2,I_2;I_2,I_2). $

四块占据不同格子。若 $L$ 落在这四块上的平方和分别为 $0.1,0.2,0.3,0.4$，总共为 1，就至少能挑出一块不超过 $1/4$。别处即使还有误差，也不妨碍用总平方和来估计。

一般有 $m$ 块时，$norm(Y)_F^2=m r$。若 $norm(L)_F≤ε norm(Y)_F$ 且 $0≤ε<1$，则这 $m$ 块分到的误差平方和总共至多是 $ε^2 m r$。必有一块不超过 $ε^2 r$，否则相加就会超出。

用下标 0 表示在同一位置取出的方块。令

$ B=I_r-L_0=Z_0+G_0, quad s=rk B. $

由第 10.4 节，$r-s≤norm(L_0)_F^2≤ε^2 r$。所以

$ s≥(1-ε^2)r>0. $

我们要估计的是整个 $Z$ 的秩 $R$。眼前的 $s$ 还包含 $G_0$ 的贡献。下一步挑出 $B$ 的一个非零 $s$ 阶子式，看看其中有多少行非从 $G_0$ 取不可。

#sec("10.8",[按行展开两项之和])

回到第九章的三阶例子，先取左上角的二阶方块。

$ B=underbrace(mat(1,1/8;8,1),Z_0)+underbrace(mat(0,0;-8,0),G_0)
 =mat(1,1/8;0,1). $

右边直接算出 $det B=1$。左边两张表的行列式却都是 0。为什么两个行列式之和与答案不同？第 10.2 节的线性规则每次只许拆开一行。两行都要拆，就有四项。

把 $Z_0$ 的两行记作 $z_1,z_2$，$G_0$ 的两行记作 $g_1,g_2$。用 $D(u,v)$ 表示第一行为 $u$、第二行为 $v$ 的行列式。逐行展开，

$ det B &= D(z_1,z_2)+D(z_1,g_2) \
 &quad +D(g_1,z_2)+D(g_1,g_2). $

第一项为零，因为两行成比例。后两项也为零，因为 $g_1$ 是零行。答案全在第二项里。

$ D(z_1,g_2)=1 times 0-1/8 times (-8)=1. $

取自 $G_0$ 的一行带来 3 个因子 2，取自 $Z_0$ 的一行恰好用分母抵消了它们。

#note[*改一个条件*　假设 $G_0$ 逐格被 16 整除，$Z_0$ 的秩至多为 1，分母仍只许用到 8。全取 $Z_0$ 的那项仍为零，其余每项至少留一个因子 2。这样的两张表还能加出右边那个 $B$ 吗？]

#sec("10.9",[同一子式的上下界])

回到第 10.7 节。取 $B$ 的一个非零 $s$ 阶子式 $D$。暂设 $R≤s$。用 $B=Z_0+G_0$ 逐行拆开，共有 $2^s$ 项。

其中一项从 $Z_0$ 取了 $j$ 行。若 $j>R$，光这几行就已经相关，因为删行删列不会使 $Z$ 的秩上升。于是该项等于零。

若 $j≤R$，从这 $j$ 行各提出 $2^(-b)$，从另 $s-j$ 行各提出 $2^q$，余下是整数行列式。提出的总因子为

$ 2^(q(s-j)-b j)=2^(q s-(q+b)j). $

指数随 $j$ 增大而减小。故每项都是 $2^(q s-(q+b)R)$ 的整数倍。即使指数为负也无妨，譬如 $2^(-2)$ 仍是 $2^(-5)$ 的 8 倍。相加可能出现抵消，但 $D≠0$，所以

$ abs(D)≥2^(q s-(q+b)R). $

#sub[再读一遍同一个子式]
这次用 $B=I_r-L_0$。取出的行号和列号未必相同，所以单位阵留下的方块里至多有 $s$ 个 1。它的 F 范数至多为 $sqrt(s)$。误差方块的 F 范数至多为 $ε sqrt(r)$。

由向量长度的三角不等式，两个方块之差的长度至多是这两个数相加。用第 10.6 节便有

$ abs(D)≤((sqrt(s)+ε sqrt(r))/sqrt(s))^s
=(1+ε sqrt(r/s))^s. $

若一开始选的是零子式，第二个估计仍成立，第一个却无从谈起。

#fresh()
#metadata(none)<ix-10.9-1>
#sub[假设近似矩阵的秩是 1]

现在有办法精确回答章首的问题了。给 $I_3$ 做一张近似表。整除位数为 3，分母最多 3 位，$ε≤1/4$。不妨先猜能用一项，即 $R=1$，看会在哪里碰壁。

因为目标本身就是一个单位阵，不必挑块。由第 10.4 节，

$ 3-s≤norm(L)_F^2≤3 times (1/4)^2=3/16. $

左边是非负整数，只能等于 0。于是 $s=3$。这一回整个行列式 $D=det B$ 就能用，不必去挑更小的子式。

从 $Z+G$ 一边来看，逐行拆开的八项中，凡用了两行或三行 $Z$ 的项都为零。还没消失的项，最少也有两行从 $G$ 来，贡献六个因子 2。即使另一行用分母抵消三位，至少还留三位。故 $abs(D)≥8$。

从 $I_3-L$ 一边来看，$norm(B)_F≤sqrt(3)(1+1/4)$，所以

$ abs(D)≤(1+1/4)^3=125/64<2. $

同一个数大于等于 8 又小于 2。于是 $R=1$ 行不通。$R=0$ 时整除的要求更强，更行不通。

#note[整个反证只需要 $D$ 的两个界。要证明一种做法不可能，两个不相容的估计已经足够。下一节把猜定的 $R=1$ 换成未知数 $R$，直接解出它能有多小。]

#sec("10.10",[切割秩的定量下界])

第 10.9 节的两个一般界都是正数，取以 2 为底的对数，再把含 $R$ 的项移到右边，便得到

$ q s-(q+b)R &≤ s log_2 (1+ε sqrt(r/s)), \
R &≥ s/(q+b) (q-log_2 (1+ε sqrt(r/s))). $

这里还有一个未知数 $s$。因为 $s≥(1-ε^2)r$，所以 $sqrt(r/s)≤1/sqrt(1-ε^2)$。用这个上界替换根号，减掉的数变大，右端只会变小。

若新括号为正，再把它前面的 $s$ 换成下界。若新括号非正，下面的结论由 $R≥0$ 直接得到。

#note[*双误差下的切割秩*　设 $Y$ 是独立共享号码的积，$Y=Z+G+L$，其中 $Z,G$ 逐格满足第 9.2 节的分母与整除条件，$norm(L)_F≤ε norm(Y)_F$，$0≤ε<1$。任取切割，记 $Y,Z$ 的切割秩分别为 $r,R$，则
$ R≥(1-ε^2)r (q-log_2 (1+ε/sqrt(1-ε^2)))/(q+b). $]

还剩 $R>s$ 的情况。框内分式至多为 1，整个右端至多为 $(1-ε^2)r≤s<R$。*书内证明*　文献 [1] 定理 2.1 的这一结论已经证完。原文用奇异值控制行列式，这里用第 10.6 节的正交化和均值不等式代替。

*回看开头的问题。* 取 $r=3,b=q=3$。取 $ε=1/4$，分式里的对数小于 1，因为 $1+1/sqrt(15)<2$。若粗略换成 1，只得到 $R>15/16$。想从通式再看出 $R≥2$，可用 $1+1/sqrt(15)<sqrt(2)$，把对数压到 $1/2$ 以下。这样 $R>3 times (15/16) times (5/2)/6=75/64>1$。秩是整数，故 $R>=2$。

#sec("10.11",[综合练习　整数取整])

假设 $r=100$，$b=2$，$q=18$，$ε≤1/10$。直接用 $1/10$ 当误差上限，得到

$ R≥99 (18-log_2 (1+1/sqrt(99)))/20≈88.42. $

因此至少保住 89 个独立方向。若只需证明这一点，可以不用小数近似。因为 $1+1/sqrt(99)<9/8$ 且 $(9/8)^5<2$，对数小于 $1/5$，故 $R>99 times 17.8/20=88.11$。

若再知道 $L=0$，则 $Z=Y-G$ 已经逐格是整数。题目允许两位二进制小数，我们可以主动改取 $b=0$。此时估计给出 $R≥100$。

#note[*留意取整的时机*　先把 $s≥(1-ε^2)r$ 向上取整，再用第 10.9 节两个界，有时比最后才取整更有效。若已经知道 $s$ 的精确值，就无须在公式里把它换成下界。]

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s10.2",[10.2–10.3 行列式和秩])[从排列定义证明行列式按行线性，结合消元证明非零矩阵的秩等于非零子式的最大阶数。]

#scope("书内证明","s10.4",[10.4–10.6 两个估计])[用核的标准正交基估计损失的秩，证明行列式乘法公式，再由正交化与均值不等式给出行列式上界。]

#scope("书内证明","s10.7",[10.7–10.10 双误差下的切割秩])[在展平表中选出相对误差受控的子矩阵。比较同一个非零子式的整除下界和长度上界，得到文献 [1] 定理 2.1 在本书参数下的结论。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(10,1,false)[排列 3142 有几个逆序？写出它在四阶行列式中对应的带符号乘积，行列均从 1 编号。]
#drill(10,2,false)[矩阵 $mat(0,1,2;0,2,4;0,1,3)$ 的左上二阶子式为零。找一个非零的二阶子式，并确定秩。]
#drill(10,3,false)[取 $B=1/3 mat(1,1,1;1,1,1;1,1,1)$。给出核里两个彼此垂直的单位向量，算 $norm(I_3-B)_F^2$。第 10.4 节的不等式取等号吗？]

#sub[概念辨析]
#drill(10,4,false)[若矩阵有两行相同，行列式为零。反过来，行列式为零就有相同的两行吗？给出一个各行非零、互不成比例的三阶反例。]
#drill(10,5,false)[有人把 $det(U+V)$ 写成 $det U+det V$。用两个对角阵反驳。若只改动第一行，能写出哪条正确的加法公式？]
#drill(10,6,false)[已知 $I_r=Z+G$，$G$ 逐格是偶数。即使题目准许 $Z$ 有一百位小数，怎样直接确定它的秩？]

#fresh()

#sub[方法选择]
#drill(10,7,false)[在第 10.9 节的条件下，取 $s=5,q=4,b=1$。已挑出的非零五阶子式绝对值小于 32。只用整除下界，能断定 $R$ 至少为几？若把小于改成小于等于，这个推理还成立吗？]
#drill(10,8,false)[四阶方阵的 F 范数为 6。请选一条估计求其行列式绝对值的最大可能值，并给出达到它的矩阵。]
#drill(10,9,false)[若只知道 $norm(I_(20)-B)_F=1.5$，能否确定 $B$ 的秩至少为 18？能否保证至少为 19？提示　先试着只改动几个对角元。]

#sub[独立证明]
#drill(10,10,false)[若 $B=I_r-E$ 且 $norm(E)_F<1$，证明 $B$ 可逆。把严格小于改成小于等于，找出最小阶反例。]
#drill(10,11,false)[固定方阵 $C$ 的行长均为正。证明 $abs(det C)$ 等于行长之积的充要条件是各行两两垂直。]
#drill(10,12,false)[让第 10.10 节的分解随 $n$ 变化，且 $q≥1$，$b/q→0$，$ε→0$。先将下界中的分式同除以 $q$，证明 $liminf R/r≥1$。这能推出 $R/r→1$ 吗？试取二阶全 1 矩阵为 $Y$，$G=2^q I_2$，$L=0$，让 $q$ 从 2 开始增大。]
#go(10)

#start(11,[模比较与传递性])

上一章只做一次近似。现在要把上一步的结果送进下一步，两种误差各会怎样变化？先把两个格子 $x,y$ 合成一个数

$ T(x,y)=x/8+16y. $

假设原先两个格子的整除误差都是 $2^9$ 的倍数。做完这一步，还剩几位整除保证？第一项除掉三位，第二项多出四位，所以相加后至少保住 $9-3=6$ 位。

再假设两个小误差各自都不超过 $2^(-9)$。按绝对值估计，输出的小误差至多为

$ (1/8+16)2^(-9)<2^5 2^(-9)=2^(-4). $

对整除误差最不利的是第一项，对偏差大小影响最大的却是第二项。若最后希望保住 9 位，两处输入都留 14 位就够了。整除方面还会多剩两位。

#sub[系数的大小和分母分别影响哪种误差]
设 $z$ 是二进有理数，即能写成整数除以 2 的非负整数次幂的数，若 $abs(z)$ 和它的最简正分母都不超过 $2^h$，本章就说它的*系数高度*至多为 $h$，以下也简称高度。例如 $-13/8$ 可以取 $h=3$，因为 $13/8≤8$，且分母是 8。对于 129，分母虽为 1，若取整数高度仍至少要取 8。

#note[下面限制的是各地点所用线性映射的系数。若一行有很多项，还要另数项数。即使每个系数都是 1，一千个同号小误差相加也会放大一千倍。]

#fresh()
#sub[为什么不能只规定一次精度]

假设先从 $W$ 近似得到 $Y$，再从 $Y$ 近似得到 $X$。两步都能让每格的小误差绝对值不超过 $2^(-9)$，整除误差是 $2^9$ 的倍数。两步接起来，从 $W$ 得到的结果还能满足同一要求吗？

即使第二步只把第一步的结果乘以 1 再加误差，两次小误差若同号相加，就可能达到 $2^(-8)$。若第二步要把输入除以 8，第一步的整除误差就可能只剩 6 位。你也许会想，干脆每一步都多留 10 位。可除数一旦换成 $2^20$，这个约定又不够了。

接下来做 $n$ 份。哪怕第二步在每份中只除一次 8，张量积的某个格子也可能总共除以 $8^n=2^(3n)$。预先多留固定的 10 位，到第四份就不够了。

#sub[从后往前确定所需精度]
若第二步至多损失 $3n$ 位，而最后需要 $9n$ 位，第一步至少应预留 $12n$ 位。两次小误差相加，可能还要再多留一位。如果一开始不知道第二步的损失有多大，该怎样表述第一步的要求？

只要损失不超过 $n$ 的某个固定倍数，就可以要求第一步满足下面的条件。任给一个正整数 $c$，当 $n$ 足够大时，都能达到 $c n$ 位精度。这里的“足够大”允许依赖 $c$。

#note[提高精度往往要用更多份原料。若允许无限制地增加份数，比较两张表的难易就失去了意义。下一节同时规定份数和精度。]

#sec("11.2",[模比较的定义])

目标为 $X$，原料为 $Y$。两者在相同的至少两个地点上，指定基下的各格都是二进有理数。先做 $n$ 份的张量积，记为 $X_n=X^(tensor n)$，$Y_n=Y^(tensor n)$。

原料可以多备几份，按直和分区。譬如 $n=100$，准许 4 份时，原料是 $Y_(100)$ 的四份直和。换成 $Y_(400)$ 就变了题目。若 $Y$ 是二值线，前者秩为 $4 times 2^100$，后者秩为 $2^400$。

#note[*定义　模比较*　任给实数 $η>0$ 和正整数 $c$，若总能找到正整数 $C,n_0$，使每个 $n≥n_0$ 都能完成下面两步，就记 $X≼_"M" Y$。见文献 [1] 定义 5.1。]

#block[*第一步*　取至多 $2^(η n)$ 份 $Y_n$ 的直和，在各地点分别施加线性映射，得到 $A_n$。各映射的系数为二进有理数，系数高度至多 $C n$。]
#block[*第二步*　给出 $X_n=A_n+G_n+L_n$，逐格满足
$ (G_n)_i in 2^(c n) ZZ, quad abs((L_n)_i)≤2^(-c n). $]

$C,n_0$ 可随 $X,Y,η,c$ 改变。它们必须在 $n$ 变化时保持固定。只会做 $n=2,4,8,16,…$ 的题，还不能断定模比较成立。另请留意，这次小误差要逐格达标。第九章已经算过，从逐格估计转到 F 范数，要付出格子数的平方根。

#fresh()
#metadata(none)<ix-11.2-1>
#sub[先指定精度，还是先定起点]

对每一个固定的 $c$，都能等到某个起点。怎样知道这比“有一个共同起点，从此能满足所有 $c$”更宽松？先看一个与张量无关的例子。设某种方法在规模为 $n$ 时最多能给出 $n^2$ 位。

想要 $10n$ 位，从 $n=10$ 起就可以。想要 $1000n$ 位，起点改为 1000。一般要求 $c n$ 位，取 $n_0=c$ 即可。这完全符合定义对精度的先后顺序。

反过来，假如规定从 $n=1000$ 起必须满足一切要求，取 $c=1001$。在 $n=1000$ 处就差了 1000 位。同样，无论先定哪一个 $n_0$，只要取 $c=n_0+1$，要求就无法满足。

#sub[另一个容易看反的地方]
假设某种方法的逐格小误差恰为 $2^(-100n)$。这个量趋于零，是否就满足了定义中的精度要求？取 $c=101$，对任意正整数 $n$ 都有

$ 2^(-100n)>2^(-101n). $

所以这种方法不满足要求。也许换一种方法就行。要否定整个模比较，须说明各种容许的方法都会失败。

#note[*换到份数一边*　若当前方法总要 $2^(n/10)$ 份直和，挑 $η=1/20$ 就能让它失败。若只要 $n^3$ 份，则 $(log_2 (n^3))/n→0$，任何固定的 $η>0$ 到后来都准许这么多份。]

#fresh()
#metadata(none)<ix-11.2-2>
#sub[怎样否定一个带有多个量词的命题]

把 $X,Y$ 固定。用 $R(η,c,C,n)$ 表示在规模 $n$ 时，至少有一种方案同时满足份数、系数高度和两种误差的要求。符号 $∀$ 读作“对任意”，$∃$ 读作“存在”，$¬$ 表示否定。第 11.2 节的定义可以缩写为

$ ∀ η>0, ∀ c, ∃ C,n_0, ∀ n≥n_0, quad R(η,c,C,n). $

除 $η$ 外，各参数取正整数。试从最内层开始否定。要让“从 $n_0$ 起每次都能做到”不成立，找到一个 $n≥n_0$ 使所有方案都失败就够了。可是如果把起点往后移呢？要排除所有起点，就得有任意大的失败规模。再考虑高度常数 $C$，也得允许它任意大。因此模比较的否定是

$ ∃ η>0, ∃ c, ∀ C,n_0, ∃ n≥n_0, quad ¬ R(η,c,C,n). $

请比较前两项。要证明比较成立，必须接受任何给定的 $η,c$。要证明不成立，只须自己选一对。第 11.5 节正要用到这点。

再看最后一项。定义中的方案放在 $R$ 里面，允许随 $n$ 改变。若错误地让 $C$ 也随 $n$ 改变，系数 $2^(n^2)$ 也能取 $C=n$ 满足高度估计。真正的定义不允许这么做，因为固定 $C$ 后，只要 $n>C$，就有 $n^2>C n$。

#sec("11.3",[传递性所需的精度])

若 $X≼_"M" Y$ 且 $Y≼_"M" W$，能否从 $W$ 一路做到 $X$？这叫模比较的*传递性*。计算从左向右做，选择精度却要从右向左。

$ W_n quad → quad Y_n quad → quad X_n. $

每支箭头都允许直和与两种误差。把最后要求的 $η$ 一分为二，给两支箭头各 $η/2$。若外层需要 $m$ 份 $Y_n$，内层每份需要 $k$ 份 $W_n$，总份数至多为

$ m k≤2^(η n/2) 2^(η n/2)=2^(η n). $

现在先选从 $Y_n$ 得到 $X_n$ 的外层操作，精度取 $(c+1)n$ 位，多出的 $n$ 位用于两次小误差相加。把它当成对整张输入表的线性映射 $T$。固定一个输出格子，总能写成 $sum_i a_i y_i$。有一个固定正整数 $K$，使每个这样的输出都满足

$ sum_i abs(a_i)≤2^(K n), quad 2^(K n)a_i in ZZ. $

为什么可以选同一个 $K$？回忆第 2 章，各处矩阵同时作用时，固定一对输入、输出下标，系数由各地的矩阵元相乘得到。若共有 $p$ 个地点，每个块内格子的系数 $a_i$ 是 $p$ 个局部系数的乘积。把高度常数 $C$ 向上取整，则绝对值至多为 $2^(p C n)$，分母也都整除它。若 $Y$ 有 $D$ 格，直和里至多有 $m D^n$ 个块内格子要算，块外格子全是零。故 $sum_i abs(a_i)≤m D^n 2^(p C n)$。只要取

$ K>p C+η/2+log_2 D $

就能同时控制绝对值和与分母。

#fresh()
#sub[已经补回途中损失，为什么还要多留一位]

给一组具体的数字。最后要 $5n$ 位。假设外层操作的每行系数绝对值之和至多为 $2^(3n)$，且分母都整除 $2^(3n)$。这就给出了上一页的 $K=3$。

第一种尝试，让外层做到 $5n$ 位，内层做到 $8n$ 位。内层结果经过外层运算后还有 $5n$ 位，外层自己也有 $5n$ 位。整除误差合在一起没有问题。小误差合在一起却只能保证

$ 2^(-5n)+2^(-5n)=2^(-5n+1). $

还差一位。看下表，先从右向左确定精度，再从左向右检查。右栏是最终要求，中栏把容许的误差分给两步，左栏再补上外层运算可能造成的损失。

#align(center,table(columns:3,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[进入外层前],[经过外层后],[两笔合并后],[$9n$ 位],[$9n-3n=6n$ 位],[$≥5n$ 位],[外层自身],[$6n$ 位],[]))
#figcap("表 11-1")[位数越多，容许的误差越小。中栏两项相加后仍需达到右栏的精度。]

两笔各有 $6n$ 位的数值精度，相加至多损失 1 位。因为 $6n-1≥5n$，这就够了。严格说来，多备一位也够。我们多备 $n$ 位，好处是每次都能直接用正整数 6 和 9 作为定义中的参数。

这里假设外层的 $K=3$。一般情形要先给外层指定 $6n$ 位的精度，再由它的高度常数求出 $K$，最后给内层指定 $(6+K)n$ 位。

#fresh()
#metadata(none)<ix-11.3-2>
#sub[颠倒选择次序会怎样]

假如先要求内层达到 $100n$ 位，再选外层。外层自身能达到 $6n$ 位，可是它的一个系数可能是 $2^(150n)$。仅凭内层的保证，这个系数乘以小误差后，给出的绝对值上界是

$ 2^(150n) 2^(-100n)=2^(50n). $

若事先要求 $1000n$ 位，外层也可能有更大的高度常数。定义只保证存在某个常数，并没有给出所有做法共用的上界。

先把外层定下，情况就不同了。例如 $Y$ 在两个地点上，一份表有 4 格。外层的每个局部系数高度至多 $2n$，直和最多用 $2^n$ 份。算外层一个输出格时，两个局部系数相乘，绝对值至多为 $2^(4n)$，分母整除 $2^(4n)$。最多要加 $2^n times 4^n=2^(3n)$ 项。

相加会放大绝对值，却不用把这么多分母全乘起来。所有分母都整除同一个 $2^(4n)$，直接通分就行。所以绝对值和至多 $2^(7n)$，共同分母至多 $2^(4n)$，取 $K=7$ 两边都够用。

现在可以要求内层达到 $(6+7)n=13n$ 位。内层也许要使用很大的系数，但它作用于已知的原料，不会放大更早一步的误差。还要检查复合映射的系数高度，这一点留到证明的最后。

#sec("11.4",[传递性的证明])

任给 $η>0$ 和正整数 $c$。按上节先选外层并求出 $K$，再选内层。内层精度取 $(c+1+K)n$ 位。两次使用定义得到的起点取较大者，此后两种方案同时可用。设内层由 $k$ 份 $W_n$ 的直和得到 $Q$，则

$ X_n &=T(Y_n^(op m))+G_1+L_1, \
Y_n &=Q+G_2+L_2. $

这里 $V^(op m)$ 表示 $m$ 份 $V$ 的直和。每块都做同一次替换，再用 $T$ 的线性，得到新答案 $T(Q^(op m))$，以及两笔新修正

$ G &=G_1+T(G_2^(op m)), \
L &=L_1+T(L_2^(op m)). $

检查整除性。把内层误差的一项写成 $2^((c+1+K)n)u$，把 $T$ 中对应的系数写成 $v/2^(K n)$，其中 $u,v$ 都是整数。两者相乘得到 $2^((c+1)n)u v$。这些项求和后再加 $G_1$ 的对应项，仍被 $2^((c+1)n)$ 整除。

检查数值误差。每项先取绝对值，再用第 11.3 节的系数绝对值和，得到

$ abs(L_i) &≤2^(-(c+1)n)+2^(K n) 2^(-(c+1+K)n) \
&=2 times 2^(-(c+1)n)≤2^(-c n). $

#fresh()
#metadata(none)<ix-11.4-1>
#sub[复合以后还是各地独立操作吗]
还要证明 $T(Q^(op m))$ 能由规定的局部映射得到。先看一个地点。内层矩阵记为 $B$，外层矩阵记为 $A$。若 $m=2$，就把 $2k$ 份原料分成两组，分别作用 $B$，再作用 $A$。新矩阵为
$ A mat(B,0;0,B). $
分块矩阵中的零保证两组原料不会混在一起。任意 $m$ 时只要在对角线上排 $m$ 个 $B$。各地点都按同一份数分组，且只改变自己的下标。这就给出了所需的局部映射。原料共有 $m k$ 份，上节已经证明它不超过 $2^(η n)$。

#sub[把高度估计中的常数写出来]
设两层局部矩阵的高度分别不超过 $C_1 n,C_2 n$，其中 $C_1,C_2$ 都选为正整数。若 $Y$ 在这个地点有 $d$ 个坐标，分块矩阵有 $m d^n$ 行。新矩阵的每一项是至多 $m d^n$ 个乘积的和。每个乘积的分母整除 $2^((C_1+C_2)n)$，求和时仍可用这个共同分母。绝对值至多为
$ m d^n 2^((C_1+C_2)n) ≤ 2^((η/2+log_2 d+C_1+C_2)n). $
把各地点的 $d$ 换成其中最大的，再把指数中 $n$ 的系数向上取整，就得到统一的高度常数。至此，份数、两种误差和高度都符合定义，故 $X≼_"M" W$。



#sec("11.5",[二值线和三值线的比较])

能把二值线变成三值线吗？若 $I_3≼_"M" I_2$，任给 $η,c$ 都须有方案。为使原料的总秩比 $3^n$ 小，要求 $2^η times 2<3$。取 $η=1/4$ 即可。再取 $c=2$，理由见下式。由份数上限和精确限制下的秩界，

$ (rk A_n)/3^n ≤ (2^(1/4) times 2/3)^n → 0. $

直和的秩相加，局部操作不增加秩，故有上式。另一方面，目标 $I_(3^n)$ 有 $3^(2n)$ 格，F 范数为 $sqrt(3^n)$。逐格小误差至多为 $2^(-c n)$，故相对误差至多为 $(sqrt(3)/2^c)^n$。只须 $2^c>sqrt(3)$。取 $c=2$ 得

$ ε_n=norm(L_n)_F/sqrt(3^n)
 ≤ (sqrt(3)/4)^n →0. $

若局部系数高度至多为 $C n$，取整数 $K≥2C$，则 $2^(K n)A_n$ 已逐格为整数。因为每项只乘左右两个系数，原料格子为整数，求和可用同一分母。

在第 10.10 节取 $q=2n,b=K n$。把分式上下同除以 $n$，得到

$ (rk A_n)/3^n ≥ (1-ε_n^2) (2-(log_2 (1+ε_n/sqrt(1-ε_n^2)))/n)/(2+K). $

右边趋于 $2/(2+K)>0$，与第一行矛盾。即使 $K$ 很大，固定的正数终究会超过趋向零的上界。

#fresh()
#metadata(none)<ix-11.5-1>
#sub[精确限制用到了三分之一怎么办]

上一页只比较了两张单位矩阵。若想把任意矩阵化为单位块，消元时可能要除以 3。定义却只允许二进有理数作系数。先试最小的例子，怎样用 3 得到 1？

当 $n=1,c=4$ 时，取 $k=11$，因为 $3·11=33=1+2·16$。用 33 近似 1 看似相差很大，却可以取 $G=-32,L=0$。一般地，任给奇数 $u$ 和正整数 $s$，把 $0,…,2^s-1$ 乘以 $u$，所得余数两两不同。因为若 $2^s$ 整除 $u(i-j)$，所有因子 2 只能来自 $i-j$，所以 $i=j$。余数恰有 $2^s$ 种，其中必有 1。

设 $X,Y$ 的各项都是二进有理数，且有理系数的局部映射能从 $Y$ 精确得到 $X$。把所有系数分母中的奇数部分相乘，记为 $r$。把每个地点的映射乘以 $r$，系数就都成了二进有理数。若有 $p$ 个地点，结果是 $u X$，其中 $u=r^p$ 为奇数。

取整数 $h≥0$ 使 $2^h X$ 逐项为整数。做 $n$ 份后，先得到 $u^n X_n$，再在一个地点乘以 $k$，其中
$ 0≤k<2^((c+h)n), quad k u^n≡1 quad (mod 2^((c+h)n)). $
于是 $G_n=(1-k u^n)X_n$ 逐项被 $2^(c n)$ 整除，因为 $X_n$ 的分母至多抵消 $h n$ 位。取 $L_n=0$。局部系数取 $n$ 次张量幂后高度至多为原高度的 $n$ 倍，乘 $k$ 最多再加 $(c+h)n$。一份原料就够，故精确有理限制蕴含模比较。

#fresh()
#metadata(none)<ix-11.5-2>
#sub[从单位矩阵推广到任意切割]

固定一个切割，把同一侧的地点合在一起。这样的合并会不会破坏模比较？

先看同侧两个地点。原来各自使用矩阵 $A,B$，合并后每个坐标由两个下标组成，使用的矩阵元是 $A_(i j) B_(k l)$。若每个系数高度至多为 $C n$，乘积高度至多为 $2C n$。原料是若干份直和时，两处必须选中同一份。只保留份号相同的列即可，因为份号不同的输入格子原来就都是零。

同一侧若有 $p$ 个地点，就取 $p$ 个矩阵元的乘积，仍只保留份号相同的列。高度至多为 $p C n$。合并只给输出格子重新编号，两种逐格误差都不变。因此模比较在这个切割的两张展平矩阵之间也成立。

#sub[为什么比较单位矩阵就够了]
有理矩阵经有理行列变换可化成一个单位块和若干零行、零列。添零和删零都能用局部线性映射实现。由上一页的证明，秩为 $a>0$ 的矩阵与 $I_a$ 可沿两个方向作模比较。

若目标秩为 $b$，原料秩为 $a$，且 $b>a≥1$，传递性就给出 $I_b≼_"M" I_a$。把本节开头的两个条件换成 $2^η a<b$ 和 $2^c>sqrt(b)$，同样得到矛盾，详见本章第 8 题。若 $a=0<b$，还可以把目标限制成 1，但零原料只能输出 0，而 1 与任何偶数的差都至少为 1。故每个切割的秩都不会增加。

这证明了文献 [1] 引理 5.2 中所需的切割秩结论。

#fresh()
#metadata(none)<ix-11.5-3>
#sub[多备多少份，平均到每份的代价才会趋于零]

每次处理 $j$ 个目标，须把相应的原料并排备上 $K_j$ 份。假设 $K_j=2^sqrt(j)$，先只取 $j$ 为完全平方数。多备的份数会一直增加。它会不会超过模比较准许的 $2^(η j)$ 份？

取 $η=1/10$ 试算。为免写出很大的数，两边都取以 2 为底的对数。

#tab3(4,[$j$],[$log_2 K_j$],[$η j$],[份数合格吗],[25],[5],[2.5],[否],[100],[10],[10],[是],[400],[20],[40],[是])

若把 $η$ 再缩小十倍，起点也要跟着变。一般地，$sqrt(j)≤η j$ 等价于 $1/sqrt(j)≤η$。只要 $j≥1/η^2$ 就够了。若要求每个正整数 $j$ 都有整份的方案，可改用 $K_j=2^floor(sqrt(j))$，上面的估计仍然成立。

把份数取对数后再除以组长，所得的数正是每个目标平均要多付的比特数。下文的记号

$ log_2 K_j=o(j) quad "表示" quad (log_2 K_j)/j → 0. $

这里的 $o$ 是小写字母。由于 $K_j≥1$，上式就是说，无论给定多小的 $η>0$，从某个组长起，总有 $K_j≤2^(η j)$。

换成 $K_j=2^floor(j/100)$ 试试。平均值趋于 $1/100$，取 $η=1/200$ 就过不了关。这样只能说明这套办法用料过多。要否定模比较，还得排除所有可能的办法。

#sec("11.6",[谱点与模比较])

用第 11.5 节的方法否定一次比较，只需找到一刀。若每一刀都通过，能否保证有做法？第七章已经让我们见过逐刀审查的局限。这次我们把可用的检验扩大。

第六章的谱点 $φ$ 把直和变成加法，张量积变成乘法，保持 0、1，并尊重精确限制。在有理数上，若还满足

$ X≼_"M" Y quad ⇒ quad φ(X)≤φ(Y), $

就称 $φ$ 为*模谱点*。有理张量可先乘非零整数清除分母，再使用第 11.2 节的定义。换一个非零整数清分母，两个结果相差非零有理倍数，因而可以相互精确限制。由第 11.5 节和传递性，选哪个结果都不影响比较。



每一种切割秩都是模谱点。切割秩以外，若能把所有模谱点都检验一遍，会得到什么？

#note[*引用　文献 [1] 引理 5.3*　对同一组至少两个地点上的有理张量，若每个模谱点都满足 $φ(X)≤φ(Y)$，则 $X≼_"M" Y$。]

取逆否命题便知，若模比较失败，一定存在一个模谱点给目标更高的分数。定理只保证这样的点存在。

#fresh()
#metadata(none)<ix-11.6-1>
#sub[谱比较引理怎样处理份数]
先只考虑非零张量。原文借助 Strassen 的渐近谱定理，对组长 $j$ 得到 $X_j≼_"M" Y_j^(op K_j)$，其中$log_2 K_j=o(j)$。固定足够大的 $j$，使 $log_2 K_j<η j/3$。再写 $n=j t+r$，$0≤r<j$，则

$ K_j^t <2^(η j t/3)≤2^(η n/3). $

这是由原料自带的直和产生的份数。对组长为 $j$ 的比较使用定义，还会增加份数。令这次的份数参数为 $η j/3$，增加的倍数最多为 $2^(η j t/3)$。两者相乘，至多为 $2^(2η n/3)$。

剩余 $r$ 份怎么办？$j$ 已经固定，$r$ 只有有限种可能。可把原料乘一个非零有理数，使它有一个格子等于 1。取出这个格子，就能精确得到单位。把目标按单格张量展开，一项用一份单位，在各地分别选定该项的基向量，并在一地乘相应系数。把这些结果相加，就能精确得到剩余的目标。所需份数有一个与 $n$ 无关的上界 $B$。

当 $n≥3(log_2 B)/η$ 时，$B≤2^(η n/3)$。三次相乘便不超过 $2^(η n)$。

#note[这里只验算份数。要让剩余因子的系数也符合要求，原文先选整数代表，再用裴蜀等式从原料分量的整数线性组合得到 1。完整的精度与高度论证见文献 [1] 引理 5.2、5.3。]

#sec("11.7",[模谱平坦空间])

先看数轴上的 0 和 1。给它们之间的二值线打 1 分。现在加入 $1/2$，两根半段各得 $1/2$ 分。再加入 $1/4$ 和 $3/4$。只要会算距离，这些线的分数都好填。

困难在于，每添一个地点，就要给新的点集上的*每一种有理张量*定出相容的谱值。删去没有参与的地点后，旧张量的读数得原样保留。用来定值的谱点还得通过上一节的模比较检验。

若能对 $k$ 维欧氏空间内每个有限点集都这样做，使每根二值线的谱值等于两端的距离，就得到了这里所说的*模谱平坦空间*。和第六章一样，谱值由谱点取对数再乘尺度得到。

#note[*引用　文献 [1] 定理 5.8*　每个正整数维数 $k$ 都有这样的空间。我们将用到 $k=2$。]

#sub[哪一步依靠了哪一步]
原文从线段出发，反复添中点，再补上极限点，得到整条直线。归纳假设是第 $k$ 维的空间存在，待证的是第 $k+1$ 维的空间也存在。先用假设在第 $k$ 维证明高精度下界和双误差下界。再反设第 $k+1$ 维不存在，由此构造出违反第 $k$ 维下界的近似。两次用的是不同维数，所以没有循环论证。

以从直线到平面为例，四个顶点之间有六个距离，四个为 1，两个为 $sqrt(2)$。要求的是这些距离同时实现。把不能同时逼近它们的假设变成违反下界的构造，是文献 [1] 第 9 至 15 节的工作，这里引用其结论。

#sec("11.8",[高精度情形的估计])

设固定地点集 $S$ 上有一批独立共享号码 $Y_m$。各号码的比特数相加至多为常数乘 $m$，简写为 $O(m)$。代价记作 $w_m$。本节先问，当精度与 $m$ 的比值越来越大时，近似 $A_m$ 的谱上界至少有多大？

设 $A,B,C$ 是单位正三角形的顶点。取隔开 $A$ 的切割秩作谱点 $f$。二值线 $A B$ 的秩为 2，$B C$ 的秩为 1。它们一样长，秩的二进制对数却分别是 1、0。用同一个比例把这两个数都换成长度，已经办不到了。

我们只求一个上界。把每个共享号码的对数谱值除以它的几何代价，比较下表的最后一列。若要让一个常数同时控制这三个比值，应该取哪一个？

#align(center,table(columns:4,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[共享一比特],[对数谱值],[几何代价],[比值],[$A B$ 或 $A C$],[1],[1],[1],[$B C$],[0],[1],[0],[$A B C$],[1],[$3/2$],[$2/3$]))

最大比值为 1。因而对这个谱点，每种共享比特的对数谱值都不超过它的几何代价。多个独立号码做积，两边各自相加，不等式仍成立。

若偏偏选最后一行的 $2/3$ 作换算率，只要拿第一行的一根线就会出错。要同时照顾所有可能的原料，就得取最大的比值。

#fresh()
#metadata(none)<ix-11.8-1>
#sub[各个谱点怎样共用一个费用上界]

要报出一个可靠的上界，须对 $S$ 上每个普通谱点 $f$ 做检验。设 $S$ 至少含两点，令

$ t_f=max_(I subset.eq S, abs(I)≥2) (log_2 f(D_I (2)))/Δ(I). $

分子是共享一比特的对数谱值，分母是几何代价。若非负数 $c_m$ 对所有这些 $f$ 满足 $log_2 f(A_m)≤t_f c_m$，就称它为*端点谱上界*。例如，直接在这些点之间放线再做局部操作，线的加权总长就可作上界。注意取 $I=S$ 时，$D_S (2)$ 是两份单位的直和，分子等于 1。因此 $t_f$ 总为正。

#note[*引用　文献 [1] 定理 6.1 的二进制情形*　假设所在维数有模谱平坦空间。写 $Y_m=A_m+G_m+L_m$。若 $λ_m→∞$，逐格有
$ (G_m)_i in 2^(ceil(λ_m m)) ZZ, quad abs((L_m)_i)≤2^(-λ_m m), $
且非负整数 $h_m$ 使 $2^(h_m)L_m$ 逐格为整数，则
$ c_m+Δ(S) log_2 (2+h_m) ≥ w_m-o(m). $]

上式中的 $λ_m$ 允许随 $m$ 增大。也就是说，每个号码比特能分得的精度要超过任何固定的常数。这里的检验要遍及端点上的全部普通谱点。第六章的 $P$ 只考虑能放进整个平面的普通系统。下章还要说明，怎样把两种要求接起来。

#sec("11.9",[综合练习　分母的代价])

两端相距 1，目标为 $I_(2^m)$。用第 9.6 节的秩一表，取 $q=m^2$。每一格小误差都不超过 $2^(-m^2)$，整除位数也有 $m^2$。于是可取 $λ_m=m$，完全满足高精度要求。目标值为 $m$，秩一表只值 0。上节的下界如何容得下它？

检查右上角。在第 9.6 节的构造中，它的绝对值是 $2^(-m^(2)(2^m-1))$，分母最大。要清掉 $L_m$ 的分母，至少须取 $h_m=m^(2)(2^m-1)$。因 $2+h_m≥2^m$，所以 $log_2 (2+h_m)≥m$，足以满足下界。

若能把 $h_m$ 换成 $m^3$，就有 $log_2 (2+h_m)=o(m)$，此时下界迫使 $c_m≥m-o(m)$。文献 [1] 定理 6.1 还证明，若完全没有整除误差，只要求逐格小误差达到上述精度，则可以直接去掉分母费用。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s11.2",[11.2–11.4 传递性])[按文献 [1] 定义 5.1 先定外层，再补内层精度。逐项核对份数、整除性、绝对误差及系数高度。]

#scope("书内证明","s11.5",[11.5 切割秩])[由奇数的模逆证明有理限制可用于模比较，再用合并地点与第 10.10 节证明秩不增。仅涵盖文献 [1] 引理 5.2 的部分结论。]

#scope("证明思路","s11.6",[11.6 谱比较])[文献 [1] 引理 5.3。书中计算分组所需份数，引用渐近谱定理与剩余因子的精度控制。]

#scope("引用","s11.7",[11.7 模谱平坦空间])[文献 [1] 定理 5.8。说明维数归纳，距离实现与反证构造见原文第 9 至 15 节。]

#scope("引用","s11.8",[11.8 高精度下界])[文献 [1] 定理 6.1。只用二进制情形，书中检验分母项不可省。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(11,1,false)[求 $-17/16,65,3/64$ 的最小非负整数高度。]
#drill(11,2,false)[令 $T(x,y)=x/4-8y$。两项的整除误差皆被 $2^12$ 整除，小误差各至多 $2^(-12)$。求输出的两种保证，并说明界能否达到。]
#drill(11,3,false)[设 $η=1/20,n=200,c=3$。最多能用几份原料的直和？若 $Y=I_2$，其总秩是多少？精度要留几位？]

#sub[概念辨析]
#drill(11,4,false)[第 $n$ 次只能保证 $2^(-8n)$ 的逐格误差。它趋于零，能否由此确认模比较的数值要求？能否否定模比较？]
#drill(11,5,false)[只对偶数 $n$ 做出答案够吗？若另外已知每个奇数都能用前一个偶数次的结果，额外把直和份数翻倍，怎样证明份数限制仍可满足？]

#sub[方法选择]
#drill(11,6,false)[最终要求 $4n$ 位。先选出的外层精度为 $5n$，系数共同分母整除 $2^(2n)$，每行绝对值和至多 $2^(6n)$。内层取 $7n$ 位是否足够？按本章办法选多少？]
#drill(11,7,false)[仍取单位距离两点、$m$ 比特目标。给定 $h_m=2^(floor(m/4))$。若两种精度都有 $m^2$ 位，求 $c_m$ 的下界。若只有 $100m$ 位，能套用同一定理吗？]

#sub[独立证明]
#drill(11,8,false)[把第 11.5 节中的二值线和三值线换成 $a$ 值线和 $b$ 值线，$1≤a<b$。怎样选择 $η,c$？]
#drill(11,9,false)[给定二进有理系数的精确限制 $X≼Y$，证明 $X≼_"M" Y$。说明为什么不必使用多份直和。]
#go(11)

#start(12,[张量网络的边界与误差估计])

第 11 章的高精度估计有个限制。若边界的规模是 $N$，要求精度位数除以 $N$ 趋于无穷。现在只知道一份近似有固定的精度。把它重复许多次，有用吗？

先把问题简化到一个数。用 $1+ε$ 近似 1，连乘 $n$ 次，误差是 $(1+ε)^n-1≥n ε$，连小于 1 都未必能保证。再看整除性。若两数都是 $2^q$ 的整数倍，它们的积就是 $2^(2q)$ 的整数倍。若只有一个数含有因子 $2^q$，另一个还带分母呢？

#sub[把要证的结论分成三步]
*已知*　共享张量 $Y=Z+G+L$。给定整数 $b≥0,q≥1$，$2^b Z$ 是整数表，$G$ 的各项是 $2^q$ 的整数倍，$norm(L)_F≤ε norm(Y)_F$。我们想知道，为了这样近似 $Y$，$Z$ 的几何代价至少要有多大。

*构造*　把 $n$ 份 $Y$ 按一定次序相接，所得的边界张量记作 $B$。先研究精确的 $B$，看看能否用较少的边界号码保留原来的几何信息。

*待证*　把每份 $Y$ 换成上面的和，分组写成
$ B=B_0+E_G+E_L. $
要分别证明 $E_G$ 有足够多的因子 2，$E_L$ 的每个数足够小，剩下的 $B_0$ 又主要由 $Z$ 构成。最后才用边界估计反推 $Z$ 的下界。

#fresh()
#sub[怎样让内部的份数比边界的号码增长得快]
在一行格子上再添一行，内部格数和周围的边数会按同样的比例增加吗？请比较下图。每个小方格算一份，沿外框数单位边时，角上的格子有两条边要数。

#sketch(276,102,(
  ..range(5).map(i=>(12,6+i*12,60,6+i*12,gray)),
  ..range(5).map(i=>(12+i*12,6,12+i*12,54,gray)),
  ..range(9).map(i=>(143,6+i*11,231,6+i*11,gray)),
  ..range(9).map(i=>(143+i*11,6,143+i*11,94,gray)),
  (12,6,60,6),(12,54,60,54),(12,6,12,54),(60,6,60,54),
  (143,6,231,6),(143,94,231,94),(143,6,143,94),(231,6,231,94)),
  (),((8,65,[16 格]),(238,43,[64 格])))
#figcap("图 12-1")[边长从 4 增至 8，格数变为四倍，周围的单位边数只变为两倍。]

把边长为 $R$ 的正方形分成单位格，有 $R^2$ 格，周围却只有 $4R$ 条单位边。假使每格能积累一位精度，最终只留下四周的号码，每条边就能分到 $R/4$ 位。把 $R$ 取得够大，这个数就能超过任何预先给定的常数。

接下来每一格要放一份张量，邻近的表接起来，把内部号码求和消去。我们需要证明两件事。第一，边界号码虽然少了，原来的几何代价还能从它们身上算出来。第二，连接表时会出现许多加法和乘法，仍然能把两种精度一起提高。图中的 $4R$ 只用来说明增长的快慢。按下面的接法，实际要数的是通路的入口，第 12.3 节会算出 $2R-1$ 个。

先把误差暂时搁在一旁。即使每一格里放的都是精确的单位矩阵，怎样接线也很有意思。

#fresh()
#sub[能把三张单位矩阵接成一条线吗]

先给一个小目标。用三条长 1 的二值线，只留下一个输入、一个输出，还要从这两个端点读出原来的总长度 3。

让第一条线的右端和第二条线的左端共用一个号码，后两条也这样做。两次把共用的号码求和，算出来的是 $I_2 I_2 I_2=I_2$。端点只剩两个了。线长呢？请先沿上排的点从 0 走三步，比较终点的位置。下排仍然向右走三步，每步长改为 $1/3$。

#sketch(310,100,((15,25,135,25),(170,25,210,25),(210,25,250,25),(250,25,210,25,warm),(250,25,240,19,warm),(250,25,240,31,warm),(210,25,219,19,warm),(210,25,219,31,warm),(170,76,210,76),(210,76,250,76),(250,76,290,76)),((15,25),(55,25),(95,25),(135,25),(170,25),(210,25),(250,25),(170,76),(210,76),(250,76),(290,76)),((12,34,[0]),(53,34,[1]),(93,34,[2]),(133,34,[3]),(167,34,[0]),(207,34,[1]),(247,34,[2]),(27,4,[一直向右]),(179,4,[末段折回]),(12,69,[每段长度改为三分之一]),(168,84,[0]),(201,84,[$1/3$]),(241,84,[$2/3$]),(288,84,[1])))
#figcap("图 12-2")[右上图的橙色线段从 2 返回 1，与第二段重合。]

左上图的端点相距 3。右上图做了同样的乘法，端点却只相距 1。要从两端的距离恢复总长，途中就不能折返。若还要把图放在固定的有界区域内，可以像图中下排那样把三段长度都除以 3。端点距离变为 1，仍等于三段长度之和。

现在把一个号码交给三个人。即使选定了左端和右端，第三个端口要留给谁？再添几组共享号码，怎样让所有端口都接得上，还能按顺序往下算？下面先给线段的两端各配一个坐标，试出一种可以照搬给三个人的接法。

#sec("12.2",[正方形中的校验与收缩])

用 $(i,j)$ 给正方形里的格子编号。先让 $i,j$ 分别取 1 和 2。每格放一份二值线，两个端口叫 $a,b$。格子 $(i,j)$ 的 $a$ 端接到编号 $(i+1,j)$，$b$ 端接到 $(i,j+1)$。左列是格子，右边两列是校验器的编号。要找出相接的两格，请只在右边两列找重复的编号。

$ mat("格子","端口 a","端口 b";
(1,1),(2,1),(1,2);
(1,2),(2,2),(1,3);
(2,1),(3,1),(2,2);
(2,2),(3,2),(2,3)) $

每个被接到的编号都放一个校验器，有 $a,b$ 两个接口，规定它们的数相同。接不到的接口留在外面，供读者填数。

沿着两列端口看，只有 $(2,2)$ 出现两次。左列最后一行也有这个数字对，表示的却是格子。重复的校验编号把第 2 行和第 3 行接起来了。其余六个编号各缺一个接口。原来的四份二值线，其中两份首尾相接，留下三条从外到外的通路。

#sub[数一数有多少种填法]
在每条通路的一端填 0 或 1，沿途所有号码都跟着确定。三条通路互不干涉，所以共有 $2^3=8$ 种合格的边界填法。

接线还有代数含义。两个端口接在一起，就令它们取同一号码，再对这个号码求和。每个内部填法贡献各张表相应格子的乘积。合格时正好有一项为 1，其余为零。若边界填错，所有项都为零。

#fresh()
#metadata(none)<ix-12.2-1>
#sub[从四行表到三条通路]

请用笔沿左图每一段走一次。线段旁的数字是上页的行号。两端记的是校验编号。把写着同一编号的点合在一起，就得到右图。这里只画编号之间的联系，点在纸上的距离还没有意义。

#sketch(324,149,((28,29,53,54),(28,91,53,116,warm),(101,29,126,54,warm),(101,91,126,116),(201,74,243,116),(201,32,243,74,warm),(243,74,285,116,warm),(243,32,285,74)),((28,29),(53,54),(28,91),(53,116),(101,29),(126,54),(101,91),(126,116),(201,74),(243,116),(201,32),(243,74),(285,116),(243,32),(285,74)),((10,10,[$(1,2)$]),(44,59,[$(2,1)$]),(10,74,[$(1,3)$]),(44,121,[$(2,2)$]),(84,10,[$(2,2)$]),(117,59,[$(3,1)$]),(84,74,[$(2,3)$]),(117,121,[$(3,2)$]),(48,31,[1]),(48,92,[2]),(122,31,[3]),(122,92,[4]),(185,14,[$(1,3)$]),(230,14,[$(2,3)$]),(172,78,[$(1,2)$]),(249,58,[$(2,2)$]),(290,77,[$(3,2)$]),(227,121,[$(2,1)$]),(273,121,[$(3,1)$]),(209,97,[1]),(207,53,[2]),(267,86,[3]),(270,43,[4])))
#figcap("图 12-3")[橙色的两段只在编号 $(2,2)$ 处相接。]

中间那条长通路的两个外端填 $u,v$，连接处的号码叫 $s$。记 $[u=s]$ 在等式成立时为 1，否则为 0。整条通路对结果的贡献就是

$ sum_(s=0)^1 [u=s][s=v]=[u=v]. $

为什么新编号要这样写？观察右图，同一通路上两个坐标的和始终不变。每经过一格，一个坐标加 1，另一个减 1。若每步都沿这个方向走，既不会兜回去，又能让内部的大多数点先接到一段，再送出一段。

#sec("12.3",[通路数与边长])

刚才一共有 7 个校验器。若换成 $R times R$ 个格子，$a$ 端接到的编号满足

$ 2≤i≤R+1, quad 1≤j≤R. $

$b$ 端接到的编号则是 $1≤i≤R,2≤j≤R+1$。两份清单都有 $R^2$ 个编号，重叠的有 $(R-1)^2$ 个。故校验器的个数为

$ M=2R^2-(R-1)^2=R^2+2R-1. $

约定每个校验器从 $b$ 接收号码，交给 $a$。每一份二值线恰好供给一个 $b$ 端。于是还缺 $M-R^2=2R-1$ 个输入。这正是边界输入的数目。取 $R=2$，得到第 12.2 节的 3。

换一种算法。格子编号的坐标和从 2 到 $2R$，每个和对应一条通路。譬如 $R=3$，和依次为 2、3、4、5、6，通路依次经过 1、2、3、2、1 格，合计正好是 9 格。只要让每格走同样长的一小段，并且都不折回，通路的总长度就能保住。

#note[试在边长为 3 的盒子里，找出经过 3 格的那条通路。三格依次是 $(1,3),(2,2),(3,1)$。检查相邻两格，一格的 $a$ 端和下一格的 $b$ 端恰好接到同一个校验编号。]

#fresh()
#metadata(none)<ix-12.3-1>
#sub[三个人怎样核对]

换成三个端口，先试试仍让三个数都相等。假设两个邻居各送来一个号码，一个是 2，一个是 4。这时第三个端口该填什么？无论填几都不合格。两个输入已经不能自由指定，每一个输入算一份容量的算法就靠不住了。

若能预先约定由谁输出，可以让第三人把前两人的数相加，再取除以 5 的余数。可是我们将从不同方向看这张图。换一人输出时也要会反推。怎样写才能让三个位置完全对称？

规定三个数之和被 5 整除。任给两个，第三个就能求出。譬如 $u=2,v=4$，第三个必须是 4，因为 $2+4+4=10$。

一般有 $k$ 个端口，号码取 $0,…,d-1$。把满足

$ x_1+…+x_k≡0 quad (mod d) $

的格子填 1，其他填 0，得到*校验张量*。给定其余 $k-1$ 个数，把它们的和取相反数，再取除以 $d$ 的非负余数，就得到唯一的缺数。

所有端口在同一地点，因而可以就地核对。至于哪一个端口算缺数，稍后会随着观察方向改变。

试把模数换成 6。给定 2 和 4 就得到 0。这里没有除法，因而模数不必是素数。若只有两个端口且 $d=2$，和被 2 整除恰好就是两个号码相等，前两节的接法也包括在内。

#sec("12.4",[张量网络的格点编号])

平面上的三个地点记作 $a,b,c$，也用这些字母表示各自的位置向量。我们想把许多份同样的三角形平移后接起来，每个端口都要碰到别的三角形的端口，靠边处可以例外。

先拿方格纸试。若三角形的顶点是 $(0,0),(1,0),(0,sqrt(2))$，要求三点都落在横平竖直的方格纸交点上，边长选多少才行？横边和竖边都得是同一格长的整数倍，它们的比就得是有理数。所以这样的正方形网格不存在。

仔细看两个端口相碰这件事。第一份平移了 $v$，第二份平移了 $v'$。若第一份的 $a$ 端碰到第二份的 $b$ 端，必有

$ v+a=v'+b, quad v'=v+a-b. $

原来只要能记录平移量加了一次 $a$，减了一次 $b$ 就行。准备三栏，依次写明平移量里用了几次 $a,b,c$。譬如

$ 2a+3b+c quad → quad 3a+2b+c $

对应把 $(2,3,1)$ 改为 $(3,2,1)$。这三栏全是整数，哪怕各点的坐标里有根号也无妨。

每栏只许填 1 到 $R$，便得到一个装有 $R^3$ 份表的盒子。所有平移量和三角形都再缩小到原来的 $1/R$，整个图就能留在有界区域。

#fresh()
#metadata(none)<ix-12.4-1>
#sub[在纸上找出相碰的三只端口]

给每个地点分配一个坐标，把 $o=(i,j,k)$ 作为一格的编号，$1≤i,j,k≤R$。令

$ F(o)=i a+j b+k c. $

三维的编号怎样放进平面？把第 $o$ 份共享号码的三个端口分别放在

$ F(o+e_a)/R, quad F(o+e_b)/R, quad F(o+e_c)/R. $

这里 $e_a=(1,0,0)$，其余类推。由于 $F(o+e_a)=F(o)+a$，这一份恰好把原三角形缩小到 $1/R$，再平移到新位置。三个地点的实际坐标可以是任意实数。

在一个端口碰到的编号 $y$ 上，校验的三个邻居应当是 $y-e_a,y-e_b,y-e_c$。比如 $R=3,y=(1,2,2)$，候选格子为

$ (0,2,2), quad (1,1,2), quad (1,2,1). $

第一格超出了盒子，留下一个可从外面填写的端口。另两格都能接上。即使两个编号碰巧落在同一平面位置，也只按编号接线。

#note[*推广*　若有 $r$ 个地点，取 $r$ 个坐标。每格放一整份独立共享号码的积 $Y$。每个共享号码分别按自己涉及的地点设置校验，模数就是这个号码的取值数。若只涉及一地，后面可以先固定那个号码，主线先讨论每个号码至少涉及两地的情形。]

#fresh()
#metadata(none)<ix-12.4-2>
#sub[核对一次实际位置]

令 $R=2$，取 $a=(0,0),b=(2,0),c=(0,2)$。这时 $F(i,j,k)/R=(j,k)$。编号 $y=(2,2,2)$ 的校验在点 $(2,2)$。下图按顺序添进它的三位邻居。每个三角形左下角是 $a$ 端，右下角是 $b$ 端，正上方是 $c$ 端。请盯住标出的点，每加一格，检查到达它的是哪个端口。

#sketch(319,117,((48,55,88,55),(48,55,48,15),(48,15,88,55),
(154,55,194,55),(154,55,154,15),(154,15,194,55),(114,55,154,55,warm),(114,55,114,15,warm),(114,15,154,55,warm),
(264,55,304,55),(264,55,264,15),(264,15,304,55),(224,55,264,55,warm),(224,55,224,15,warm),(224,15,264,55,warm),(264,95,304,95,ink),(264,95,264,55,ink),(264,55,304,95,ink)),((48,55),(154,55),(264,55)),((31,47,[$a$]),(90,51,[$b$]),(45,0,[$c$]),(25,66,[$(2,2)$]),(138,66,[$(2,2)$]),(230,61,[$(2,2)$]),(20,103,[第一格]),(134,103,[再添一格]),(245,103,[接齐三格])))
#figcap("图 12-4")[同一校验处碰到的依次为三份不同表的 $a,b,c$ 端。]

先放 $(1,2,2)$ 那一格，左下角恰在 $(2,2)$。再放 $(2,1,2)$，左下角在 $(1,2)$，横着走 1 正好到达校验。最后一格 $(2,2,1)$ 从 $(2,1)$ 向上走 1，也到这里。每个校验都只须在原地做加法。

若再画 $(1,1,2)$，它会和第二格完全重合。两格的 $b$ 端虽然都在 $(2,2)$，编号却分别为 $(1,2,2)$ 和 $(2,2,2)$。混着接，刚才为每个端口各找一位邻居的工作就白做了。

#fresh()
#metadata(none)<ix-12.4-3>
#sub[三个数的编号，怎样决定平面上的计算次序]

刚才的三个格子都向同一只校验器伸出端口。假如要用 $b,c$ 两端送来的数算出 $a$ 端的数，三个格子中哪一个应该最后算？把图 12-4 的三个编号和它们各自的左下角列在一起。

#tab3(3,[格子编号 $o$],[左下角 $F(o)/2$],[接到校验的端口],[$(1,2,2)$],[$(2,2)$],[$a$],[$(2,1,2)$],[$(1,2)$],[$b$],[$(2,2,1)$],[$(2,1)$],[$c$])

第一格要等另外两格。看左下角的坐标，第一格横坐标最大，却与第三格并列。只看纵坐标又与第二格并列。试把横坐标加上两倍的纵坐标，三格分别得 $6,5,4$。按这个数从小到大算，第一格就排在最后了。

怎样把刚才的算法写成投影？对平面上的点 $p=(x,y)$，取单位向量 $g=1/sqrt(5) (-1,-2)$，则

$ g dot p=-(x+2y)/sqrt(5). $

因此按 $g$ 方向的投影从大到小算，正好就是刚才的次序。负号用来调换顺序，除以 $sqrt(5)$ 只为把方向向量的长度调成 1。

#note[代入原三角形的三个顶点，投影依次为 $0,-2/sqrt(5),-4/sqrt(5)$。最大的是 $a$。把整个三角形平移，三个投影都加上同一个数，大小顺序不变。下面要用这一点，把一只校验器的先后关系推广到整个盒子。]

#sec("12.5",[按投影次序计算])

在一个校验器处，可以任选一个端口作输出。若各处随意选，某格会不会要等自己送出的数回来，才能开始算？我们找一个在整张图上都管用的先后次序。

取单位方向 $g$，使 $g dot a>g dot b>g dot c$。每格的三人共享号码由 $a$ 端读入，再把同一个数交给 $b,c$。校验器恰好反过来，读入 $b,c$ 两端，算出 $a$ 端。下图从左到右读。两个圆点各表示一次运算，线旁的字母是传递的数。

#sketch(294,79,((16,12,88,38),(16,64,88,38),(88,38,204,38),(204,38,274,12),(204,38,274,64)),((88,38),(204,38)),((1,7,[$u$]),(1,59,[$v$]),(77,49,[校验]),(142,21,[$z$]),(194,49,[共享]),(280,7,[$z$]),(280,59,[$z$])))
#figcap("图 12-5")[校验由 $u,v$ 算出 $z$，共享张量再把 $z$ 传给两处。]

看编号 $y$ 的校验。它要给格子 $y-e_a$ 供数，所需的 $b$ 端数据来自 $y-e_b$。计算两格的投影差，

$ g dot F(y-e_b)-g dot F(y-e_a)=g dot (a-b)>0. $

$c$ 端同理。只须按投影从大到小计算，轮到某格时，所需数据已经到齐，或是给定的边界输入。若校验的输出端落在盒外，等输入齐了就直接填到边界。

一般每个共享号码都选自己那组地点中投影最大的一地读入。在平面内排除出现平局的有限个方向后，同一个顺序适用于所有号码。

#note[任给边界输入，就有唯一的内部填法和边界输出。称所有非零格子的集合为张量的*支集*。若输入容量为 $A$ 比特，边界张量的支集便恰有 $2^A$ 个元素。]

#fresh()
#metadata(none)<ix-12.5-1>
#sub[把刚才的次序实际排一遍]
仍取 $a=(0,0),b=(2,0),c=(0,2)$ 和 $R=2$。先选方向。要使 $a$ 投影最大，两个方向分量都得为负。还要 $b$ 在 $c$ 前面，第二个分量就得更小。取
$ g=(-1,-2)/sqrt(5). $
只比较大小时，可以把每个投影都乘 $sqrt(5)/2$，第 $(i,j,k)$ 格的比较值就成了 $-j-2k$。

看 $y=(2,2,2)$ 的三个邻居。按表中从上到下的顺序计算，注意最后一行需要哪些已有的数。

#tab3(3,[格子],[比较值],[在本次校验中的作用],[$y-e_c=(2,2,1)$],[$-4$],[送来 $v$],[$y-e_b=(2,1,2)$],[$-5$],[送来 $u$],[$y-e_a=(1,2,2)$],[$-6$],[接收 $z$])

若用模 5 的校验，前两格传来的数恰好为 4、2，就有 $z=4$。在这个例子里，这两个数是前面的运算结果，不能随意再指定。只有邻居在盒外时，才直接使用边界输入。

比较值相同怎么办？每次从供数的格子走到用数的格子，比较值都严格下降。因此相等的两格不可能互相依赖，先算哪一格都可以。

给定全部边界输入，沿这个次序每一步都有唯一的结果。因此对于相应的边界输出，求和式中恰有一个乘积非零。即使后来给非零项加上正负号，这一项也不会与别的项抵消。

#sec("12.6",[边界的投影通量])

一根二值线从 0 到 1，另一根从 0 到 3。它们都有两个合格填法，占的比特数也一样。怎样让边界上那份输入名单把长度也告诉我们？

先看数轴。沿正方向读入右端号码，记下右端坐标 $t$。反向时由左端输入，记下反向坐标 $-s$。两数之和 $t-s$ 就是长度。若一直选同一端，两数相加只会得到零。

平面里选一对相反的单位方向 $g,-g$。设一份比特在有限点集 $I$ 上共享。每次由投影最大的一端输入，两次的投影相加便是

$ max_(x in I) g dot x+max_(x in I) (-g) dot x
=max_(x in I) g dot x-min_(x in I) g dot x. $

这正是这一方向的投影宽度。回到盒子，假设边界上某个输入端放在点 $x$，能填 $d$ 种号码。它的投影要按容量 $log_2 d$ 加权。把当前方向的所有边界输入加起来，对方向求平均，再乘圆周率 $π$，称为平面上的*边界通量*。

为什么乘 $π$？这里对方向求平均，是让 $g$ 在单位圆上均匀走一圈。由上式，最大投影的方向平均等于宽度平均的一半。按第五章的投影公式，乘 $π$ 后恰得 $Δ(I)$。

#note[拿相距 1 的两点检查这个系数。设第二点在第一点正右方。正反两次相加，得到线段在当前方向上的投影长度，平均为 $2/π$。一次的最大投影平均就是 $1/π$，乘 $π$ 恢复了原长 1。]


#fresh()
#metadata(none)<ix-12.6-1>
#sub[为什么只数边界就能恢复内部的代价]

边界输入只占很小一部分。直接去数各面、棱和角上有多少缺口很费力。我们换个算法。边界输入，恰是全部校验输入扣掉从盒内送来的那些。

先算一个三人共享比特。每个校验器接收两个输入，它的三个端口都在同一个固定地点。即使随 $g$ 改选输出端，两个输入的位置之和也不变。一般的 $k$ 个端口同理，总有 $k-1$ 个输入留在这里。把所有校验输入加起来，每一个地点的贡献都是某个固定向量与 $g$ 的点积，正反方向平均后为零。

但这些输入有一部分来自盒内，要把它们扣掉。若 $a$ 投影最大，第 $o$ 格向外送出 $b,c$。先略去缩放因子 $1/R$，扣掉这两项就增加了

$ -g dot (2F(o)+b+c)
= g dot a-g dot (2F(o)+a+b+c). $

最后一项平均为零。第一项里面的 $a$ 却随方向而变，始终代表三点中的最大投影。它给出了 $Δ({a,b,c})$。

恢复缩放，每格贡献半周长的 $1/R$。若有多个号码，分别乘上各自的比特数再相加，每格贡献 $w(Y)/R$。共用 $n$ 格，通量恰好为 $n w(Y)/R$。

注意写成 $g dot a$ 的那一项为何没有被抵消。把 $g$ 反过来后，最大投影点也要重选。正反两次算到的是两个不同的端点。

#fresh()
#metadata(none)<ix-12.6-2>
#sub[用三条通路验算通量]
把方向为 $g$ 时的边界输入端列成一张表 $I_g$。第 $i$ 个端口位于 $x_i$，可填 $d_i$ 个不同号码。把刚才的算法记作
$ F_B=π EE_g sum_(i in I_g) (g dot x_i) log_2 d_i. $
这里 $EE_g$ 是对方向取平均，即令 $g=(cos θ,sin θ)$，从 $0$ 到 $2π$ 积分后再除以 $2π$。同一位置若有两个输入端，要算两次。

取 $R=2$，两地点 $a=0,b=1$ 在数轴上。按第 12.2 节的四行表，把校验编号 $(i,j)$ 放在 $j/2$。沿每条通路比较最左端和最右端，长度如下。

#tab3(4,[经过的行],[左端],[右端],[长度],[1],[$1/2$],[1],[$1/2$],[2、3],[$1/2$],[$3/2$],[1],[4],[1],[$3/2$],[$1/2$])

每条通路共享一比特。前面算过，一条线在通量中贡献它的长度，三条合计 $1/2+1+1/2=2$。从内部算，共四份，每份长 $1/2$，也得到 2。

这里有三个输入端，通量却是 2。只数端口得到的是容量，再计入位置和方向，才得到几何代价。下一节要分别估计这两个量。

#sec("12.7",[边界恢复与几何代价])

盒内和边界的大小究竟差多少倍？先算一遍。每个编号放 $t$ 份，像把 $t$ 个相同的盒子摞在一起，各接各的线。若编号共有 $r$ 个坐标，记

$ n=t R^r, quad N=t R^(r-1), quad n=R N. $

看一个在 $k$ 地共享的号码。一个盒子有 $M$ 个相应校验器，每个收 $k-1$ 个输入，每格恰向它们送出 $k-1$ 个号码。故边界输入共 $(k-1)(M-R^r)$ 个。只在坐标接近两端时才会缺邻居。更具体地，校验编号各坐标都在 1 与 $R+1$ 之间，因而

$ 0≤M-R^r≤(R+1)^r-R^r. $

展开右端，最高次项消掉，只剩至多 $r-1$ 次。全部 $t$ 份、各个号码合计，输入容量 $A=O(N)$，连同输出也只有 $O(N)$ 比特。上节算出的通量却正好是 $N w(Y)$。故每份表若能积累一个固定的正数位精度，合计就有正比于 $R N$ 的位数，足以在边界上分配。

#note[*引用　文献 [1] 引理 7.1，平面二进制情形*　假设模谱平坦空间存在。有限端点集固定，非零边界张量 $B$ 各项为 $0,±1$，总位数为 $O(N)$。用固定的有限条过原点的直线划分方向，在每个开区间内输入端集合不变，支集到全部输入组合的投影为双射。若 $B_0$ 满足下页的精度条件，统一谱上界为 $M≥0$，则 $M≥F_B-o(N)$。]

#fresh()
#metadata(none)<ix-12.7-1>
#sub[这条引理要我们核对什么]
*先核对精度。* 写 $B=B_0+E_G+E_L$。对某个随 $N$ 趋于无穷的 $λ_N$，要求每个位置 $i$ 都满足
$ (E_G)_i in 2^(ceil(λ_N N)) ZZ, quad abs((E_L)_i)≤2^(-λ_N N). $
还要找非负整数 $h_N$，使 $2^(h_N)E_L$ 逐项为整数，且 $log_(2)(2+h_N)/N→0$。例如 $h_N=N^2$ 可以，$h_N=2^N$ 不行。这里控制的是分母的指数再取一次对数。

*再核对几何条件。* 先固定端点，再让 $N$ 增大。端点间的距离可以缩短。把端点放进任一普通谱空间，只要所有距离都不增加，$B_0$ 在那里得到的值就不得超过同一个 $M$。这叫统一谱上界。第 12.15 节会说明，为什么不能直接代入原平面上的上界。

*结论有多强？* $o(N)$ 表示除以 $N$ 后趋于零的量。引理允许少算 $sqrt(N)$，却不允许在任意大的规模下一直少算 $0.01N$。因此若假定 $Z$ 的代价很低，推出 $M≤F_B-0.01N$，就能得到矛盾。

这里仅引用引理。不同方向的输入端可以不同，某一次展平的秩只反映一个方向。原文第 7 节还要把许多方向的恢复条件结合起来，再用第 6 节的高精度估计。先看接下来的分组怎样保证两类精度。

#fresh()
#sub[多放几层能解决什么问题]

先只放一层，$n/N=R$。放上 $t$ 层，$n/N$ 仍是 $R$。为什么不干脆把 $t$ 固定为 1？

假设每格要在三张表中选用一张，做完还得把每格的选择通知所有边界端点。每格用两比特记下选择，一层就得 $2R^r$ 比特。分摊到 $N=R^(r-1)$ 上，商是 $2R$，比我们想省下的费用还大。

放上许多层，可以把同一编号的各项先在当地相加，最后只报告三张表各用了几次。每个次数在 0 与 $t$ 之间。若按比特容量算，全部记录除以 $N$ 得

$ (3R^r log_2 (t+1))/(t R^(r-1))=(3R log_2 (t+1))/t. $

如果 $t=R$，上界是 $3 log_(2)(R+1)$，还在增大。若取 $t=R^2$，由 $log_(2)(R^2+1)≤1+2 log_2 R$，相除后上界趋于 0。以下沿用原文的 $t=R^3$，也满足要求。这时 $n=R^(r+3),N=R^(r+2)$。

#note[有人会问，知道每种各用了几次，怎么知道哪层用哪张？这一笔挑选次序的费用要另外算。第 12.12 节将说明为什么值得把它留在当地处理。]

#sec("12.8",[两种误差的展开顺序])

若一个格子里出现 $2^100$，另一个格子里出现 $2^(-100)$，相乘只剩 1。这个 1 既没有因子 2，绝对值又不小。若把每份 $Y=Z+G+L$ 全部乘开，遇见 $G$ 和 $L$ 混在一起，就会丢掉两边的好处。

先把含 $L$ 较多的项合并成 $E_L$。要证明它确实小，就得控制与 $L$ 相乘的各因子。单看 $Z,G$，两者都可能很大。先把它们加起来会怎样？

给 $Z+G$ 取名 $U$。因为 $U=Y-L$，三角不等式给出

$ norm(U)_F≤(1+ε)norm(Y)_F. $

此时两个极大的数如果恰好抵消，抵消后的好处已经留在了 $U$ 里。看两份的展开，

$ Y tensor Y &= U tensor U+L tensor U \
&quad + U tensor L+ L tensor L. $

按 $L$ 的个数分组，三组的相对长度上限分别为 $(1+ε)^2$、$2ε(1+ε)$、$ε^2$。中间的 2 来自两种位置。对 $n$ 份，恰有 $j$ 个 $L$ 的一组上限为

$ binom(n,j) ε^j (1+ε)^(n-j). $

#sub[这里有一处缺口]
刚才用的是张量积的长度公式。接线后要把多个数加到同一格里，不能照搬。譬如两项本来都是 1，平方和为 2。加到一起再平方，却变成了 4。

试给其中一项随机加个正号或负号，各占一半。平均的平方变成 $((1+1)^2+(1-1)^2)/2=2$。下一节把这个办法用到整张表。

#fresh()
#metadata(none)<ix-12.8-1>
#sub[四份表怎样分成三组]
暂取 $n=4$。约定一项里至多允许一个 $L$ 和一个 $G$，其余位置都用 $Z$。这个约定只为练习分组，四份还不足以保证精度。

*第一步*　只写 $U$ 和 $L$。四个位置各有两种选择，共 16 项。含两个、三个、四个 $L$ 的项分别有 6、4、1 个，合起来记作 $E_L$。例如 $L U L U$ 就在这里，每个字母表示一份表，次序表示位置。

*第二步*　剩下的是 $U U U U$ 和四个恰含一个 $L$ 的项。只在这五项内用 $Z+G$ 替换 $U$。请按行核对，先数全部展开项，再减去含零个或一个 $G$ 的项。

#tab3(4,[原式中 $L$ 的个数],[展开项数],[留在 $B_0$],[并入 $E_G$],[0],[$2^4=16$],[$1+4=5$],[11],[1],[$4·2^3=32$],[$4(1+3)=16$],[16])

于是 $B_0$ 有 21 个乘积，$E_G$ 有 27 个。为什么 $21+27+11$ 不等于 $3^4$？最后的 11 个还含有 $U$。若也把它们展开，会得到
$ 6·2^2+4·2+1=33 $
个乘积。这时 $21+27+33=81$，没有重算，也没有漏算。保留 $U$ 的好处是估计 $E_L$ 时可以使用 $U=Y-L$。

接线对每份表分别是线性的，所以等式 $B=B_0+E_G+E_L$ 接线后仍成立。还需要证明的是接线后各组的估计。

#sec("12.9",[随机符号与平方和])

这里的随机选择都只有有限多种可能。先做一个两次抛硬币的计算。第一枚的两面分别写 1 和 3，读数叫 $X$。第二枚的两面分别写 0 和 2，读数叫 $V$。两枚都均匀，且第一枚的结果不影响第二枚的机会，称它们*独立*。下表四列因此各有 $1/4$ 的概率。
#tab3(5,[$X$],[1],[1],[3],[3],[$V$],[0],[2],[0],[2],[$(X V)^2$],[0],[4],[0],[36])

把各结果的数值乘以相应概率再相加，叫作*期望*，记为 $EE$。最后一行给出 $EE[(X V)^2]=10$。注意 $EE[X V]=2$，取平方才得 4。正负抵消会掩盖数的大小，下面一直先平方再平均。

还可以先固定 $X$。取 $X=1$ 时，最后一行的平均是 2。取 $X=3$ 时，平均是 18。再按第一枚的概率加权，得到 $(2+18)/2=10$。这就是先求条件平均再求总平均。一般情形也一样，把总和按第一步的结果分组即可。

如果只抛一枚，同时读出 $(1,0)$ 或 $(3,2)$，两个读数各自的取值和概率都没变，乘积的平方平均却变为 18。这解释了下文为什么总要检查新选择是否独立。

#fresh()
#metadata(none)<ix-12.9-1>
#sub[变号和换列分别解决什么问题]

设两列向量是 $u,v$，输入为 $(x,y)$。让第二列等可能地取原号或相反号，平方长度的平均是

$ (norm(x u+y v)^2+norm(x u-y v)^2)/2
= x^2 norm(u)^2+y^2 norm(v)^2. $

再以一半的机会交换两列，两个系数就平分了全部列长的平方和。最终平均为

$ 1/2 (norm(u)^2+norm(v)^2)(x^2+y^2). $

这一步真的需要两种随机选择吗？给你两张表

$ V_1=mat(1,1;0,0), quad V_2=mat(2,0;0,0). $

先把 $(1,1)$ 送进第一张表。怎么换列，输出的平方长度都是 4。我们却希望得到 $2/2 times 2=2$。让第二列变号，输出的平方长度就变成 0。两种符号等可能，才回到了 2。

再把 $(1,0)$ 送进第二张表。怎么变号，平方长度都是 4。我们希望得到 $4/2 times 1=2$。交换两列之后，输入只能碰到全零的那一列，平方长度变成了 0。交换与不交换各占一半，这次也回到了 2。

前一个例子里，两列的贡献总往一处加，得靠变号消去交叉项。后一个例子里，一列总比另一列长，得靠换列让它们机会均等。

#fresh()
#metadata(none)<ix-12.9-2>
#sub[许多端口怎样分别随机选择]

碰到两位输入者，每人各有 0、1 两个号码，合起来有四列。若想只交换 $00,11$ 两列，让另外两列不动，靠两人各自给自己的号码改名做得到吗？把 $00$ 换成 $11$，两人都得把 0 换成 1，结果 $01,10$ 也互换了。

幸好，每一列有同样的机会落到四个位置中的任一个就够了。两人各自独立地抛一枚硬币决定是否交换，这个要求就能达到。

把多个输入号码合起来看成列号，多个输出号码合起来看成行号，得到矩阵 $V$。在每个端口独立地随机排列号码，再给每个号码独立地取正负号，所得矩阵记作 $tilde(V)$。记 $EE$ 为所有等可能选择的平均。若输入共有 $d$ 种，则

$ EE norm(tilde(V)x)^2=(norm(V)_F^2/d) norm(x)^2. $

*证明*　平方展开后，两列若不同，它们至少在一个输入端口的号码不同。只把其中一个号码的符号翻转，交叉项就变号。所有选择两两配对，交叉项抵消。对角项中，每个输入等可能地被换到任一列，所以每列平均分到总平方和的 $1/d$。输出端的换名与变号保持长度不变。证毕。

#note[每份表和每个校验都各选各的变换，连同一根内部线的两端也独立选择。对同一份上的 $Y,U,L$ 则必须用同一套变换，才能保留等式。换名可以反过来读，故理想表仍有唯一填法，非零格只添了正负号。]

#fresh()
#metadata(none)<ix-12.9-3>
#sub[几列数据共用一次抽签，还能把平均值相加吗]

一张表有两个输入号码 $i,h$。眼下只处理第一个号码，第二个照原样保留。把 $i$ 写在行上，$h$ 写在列上。设现有的数据是

$ X=mat(1,3;2,0). $

固定第一列，读到向量 $x_1=(1,2)^T$。固定第二列，读到 $x_2=(3,0)^T$。下文的 $x_h=(X_(i,h))_i$ 就是这样取出一列。括号外的 $i$ 提醒我们，让行号依次取遍所有可能的值。

用前面的 $V_2$ 处理 $X$ 的两列。只抽一次签，决定 $V_2$ 是否交换两列。变号不影响这里的平方长度，可以先略去。请把 $V_2$ 或换列后的矩阵左乘到 $X$ 上，核对下面的数。

#tab3(4,[同一次抽签],[第一列长度的平方],[第二列长度的平方],[合计],[不换],[4],[36],[40],[交换],[16],[0],[16],[平均],[10],[18],[28])

如果已知第一列的平方长度是 4，第二列的就一定是 36。两个结果并不独立。可是把最后一列取平均，仍得到 $28=10+18$。这是因为

$ ((4+36)+(16+0))/2=(4+16)/2+(36+0)/2. $

#note[把和的平均写成平均的和，只用了加法和分配律。下一步遇到独立性时，请留意究竟是哪两次选择要独立。新表的抽签要与先前各表的选择独立，同一张表处理各列却可以共用一次抽签。]

#sec("12.10",[沿计算次序估计平均])

固定一个没有平局的方向。理想校验和理想共享张量的每个输入都只产生一种输出，每列正好有一个 1。因此上节的倍率 $norm(V)_F^2/d$ 等于 1。换成 $L$ 或 $U$ 时，输入种数不变，倍率至多为 $ε^2$ 或 $(1+ε)^2$。

先只算前两张表。取上一节的 $V_1,V_2$ 和输入 $(1,1)$。第一张表的输出平方长度等可能为 4 或 0。把这个结果固定，第二张表的平均倍率是 $4/2=2$，两个条件平均便是 8 和 0。最后平均得 4，与 $2 times 1 times 2=4$ 一致。这里依次乘了初始平方长度和两张表的平均倍率。

#sub[尚未参与计算的号码怎么办]
例如当前只用号码 $i$，其余号码合写为 $h$，现有数据是 $X_(i,h)$。固定前面各张表的选择，再固定 $h$，记 $x_h=(X_(i,h))_i$。新表 $V$ 的排列和符号独立于前面的选择，故对它取平均有
$ EE sum_h norm(tilde(V)x_h)^2
  =sum_h EE norm(tilde(V)x_h)^2
  =(norm(V)_F^2/d) sum_h norm(x_h)^2. $
第一个等号只交换了两个有限求和的次序。不同的 $h$ 可以共用同一张随机表。再对前面的选择取平均，右端的倍率是常数，可以直接提出。

#fresh()
#sub[从一列输入到整个边界张量]

把边界的一种输入写成标准基向量，平方长度为 1。依次乘上各表的平均倍率。若指定的 $j$ 个位置用 $L$，其余位置用 $U$，所得一列的平方长度的期望至多为 $ε^(2j)(1+ε)^(2(n-j))$。共有 $2^A$ 列，求和后开方，这一项的边界张量 $T$ 满足

$ sqrt(EE norm(T)_F^2)≤2^(A/2) ε^j (1+ε)^(n-j). $

把所有随机结果排成一个长向量，再除以结果总数的平方根，左边就是它的长度。因而不同项即使共用同样的随机选择，仍能用三角不等式把上界相加。

试着把所有项都用这个公式估一遍。略去公共因子 $2^(A/2)$，二项式定理给出

$ sum_(j=0)^n binom(n,j) ε^j (1+ε)^(n-j)=(1+2ε)^n. $

只要 $ε>0$，右边就越乘越大。我们得把 $L$ 用得少的项留下。究竟用到多少份以上，才有把握把它们合起来作为小误差？

#fresh()
#metadata(none)<ix-12.10-2>
#sub[怎样找到第一道门槛]

先猜一个比例 $l$。若把 $j>l n$ 的项并入 $E_L$，合计的上界要形如 $c^n$，其中 $c<1$。若直接补齐二项式，会丢掉 $j>l n$ 这条最有用的信息。能不能在补齐以前先把它用上？

由 $j>l n$ 得 $1<2^j/2^(l n)$。每项乘上这个数，只会把上界放宽。好处是分子里的 $2^j$ 能同 $ε^j$ 合并，分母则与 $j$ 无关。于是

$ sum_(j>l n) binom(n,j) ε^j (1+ε)^(n-j)
&≤2^(-l n) sum_(j=0)^n binom(n,j) (2ε)^j (1+ε)^(n-j) \
&=((1+3ε)/2^l)^n. $

现在只需 $2^l>1+3ε$。这就是选

$ l>α, quad α=log_2 (1+3ε) $

的理由。若刚好相等，这个上界只有 1，保证不了精度随份数增加。

记这一组项的和为 $E_L$，暂时简写成 $E$。补回前面略去的因子，有
$ sqrt(EE norm(E)_F^2)≤2^(A/2-(l-α)n). $
至少一套选择使 $norm(E)_F$ 不超过右边，否则每个平方都大于右边的平方，平均后仍大于它。固定这一套，后面一直用它。换个方向只把边界下标重新分组，F 范数不变，无须再抽一次。

#note[乘上 $2^(j-l n)$ 很方便。换个大于 1 的底数，仍然可以试，临界值也会跟着改变。这里求到的是一个充分条件。]

#fresh()
#metadata(none)<ix-12.10-3>
#sub[把一个平均估计变成一次确定的选择]
取 $ε=1/24$，希望把使用 $L$ 超过四分之一的项合并。此时
$ α=log_(2)(9/8)≈0.169925, quad l=1/4. $
记 $γ=l-α$。这点差额每份只有约 $0.080075$，还要减去边界输入带来的影响。为便于计算，假设这个网络满足 $A≤6N$。代入 $n=R N$ 得
$ A/2-γ n ≤ (3-γ R)N. $
若希望每个数的绝对值至多为 $2^(-20N)$，只须 $γ R≥23$。取 $R=288$ 已经够用，因为 $γ>0.08$，而 $288 times 0.08=23.04$。这里的 6 和 20 是算例给的上界与要求，通用证明只需把它们换成固定的常数。

仍有一个问题。我们算出的是所有选择的平方平均，怎么能说有一张表满足要求？

设一共有 $m$ 种等可能的选择，相应的误差长度为 $a_1,…,a_m$。取其中最小的一个，就有
$ min_i a_i^2 ≤ (a_1^2+…+a_m^2)/m ≤ 2^(-40N). $
因此至少有一种选择合用。这个推理证明了存在性，尚未说明怎样迅速找到这种选择。下节估计整除性时，必须对刚才选定的那一种也有效。

#sec("12.11",[提取整除因子])

上节选出的 $E$ 每一格的绝对值都不超过 $2^(A/2-(l-α)n)$。因为 $A≤C N$ 且 $n=R N$，小误差的精度除以 $N$，至少是

$ (l-α)R-C/2. $

当 $R$ 增大，它会超过任何固定的数。这正合边界引理的要求。别忘了分母。$U=Z+G$ 和 $L$ 的分母都整除 $2^b$。每个乘积只用 $n$ 份，校验、换名和变号都用整数。故取 $h_N=b n$ 就能清掉 $E$ 的分母。由于 $n,N$ 都是 $R$ 的固定次幂，$(log_2 (2+b n))/N→0$。

#sub[处理余下的项]
把还留着的每个 $U$ 拆成 $Z+G$。某一项用了 $j$ 份 $G$，至少得到 $q j$ 个因子 2，其余 $n-j$ 处最多用分母抵消 $b(n-j)$ 个。净剩

$ q j-b(n-j)=(q+b)j-b n. $

净剩为正要求 $j/n>b/(q+b)$。只剩 1 位仍然不够。若 $j>u n$，净剩的位数就超过 $((q+b)u-b)n$。只要

$ u>β=b/(q+b), $

括号便是一个正的常数。把这些项合并，仍有相同的整除保证。两种精度都与 $n$ 成正比，除以 $N$ 都趋于无穷，可以取其中较小的作为共同精度。

#fresh()
#metadata(none)<ix-12.11-1>
#sub[两道门槛之间还剩多少位置]

取 $b=2,q=8,n=100$，净剩位数是 $10j-200$。用 20 份 $G$，只够清分母。用 21 份，剩 10 位。若把总份数换成一百万，刚好超过五分之一的那一项仍然只剩 10 位。这就解释了为什么要把 $u$ 往右再挪一个固定距离。

图中横轴表示位置所占的比例。为看清哪一部分一定要用 $Z$，暂把一项中的 $L$ 排在左边，$G$ 排在右边。只在计数时重排，张量网络不动。看两条短竖线之间还有多宽。

#sketch(298,72,((15,31,285,31,gray),(15,31,96,31,warm),(96,31,217,31,sea),(217,31,285,31,warm),(96,20,96,42,ink),(217,20,217,42,ink)),((15,31),(285,31)),((29,7,[$L$ 至多 $l$]),(128,7,[$Z$ 至少 $1-l-u$]),(227,7,[$G$ 至多 $u$]),(12,44,[0]),(94,44,[$l$]),(209,44,[$1-u$]),(282,44,[1])))
#figcap("图 12-6")[图中取 $l=0.30,u=0.25$，中间至少有 $0.45$ 的位置要用 $Z$。]

要让中间还留一段，需 $l+u<1$。两端又得各自超过 $α,β$。合起来必有 $α+β<1$。反过来，假定差额 $1-α-β=θ>0$，把它分成三份，取

$ l=α+θ/3, quad u=β+θ/3. $

这就给 $Z$ 留下了至少 $θ/3$ 的位置。若想留得更多，两边各加 $θ/100$ 也可以。只要增量一经选定就不随 $R$ 缩小，两种精度都赶得上。

#fresh()
#sub[把两个估计放回原来的等式]
仍取 $ε=1/24,b=2,q=8$，现在让 $l=u=1/4$。每个乘积按下列次序处理。这里说的次数都是同一个乘积中的次数。

#tab3(3,[先检查],[再检查],[归入哪一组],[$L$ 超过 $n/4$ 次],[保留 $U$，不再拆开],[$E_L$],[$L$ 不超过 $n/4$ 次],[$G$ 超过 $n/4$ 次],[$E_G$],[$L$ 不超过 $n/4$ 次],[$G$ 不超过 $n/4$ 次],[$B_0$])

同一项不可能既算进 $E_L$ 又算进 $E_G$。因此仍有 $B=B_0+E_G+E_L$。在 $B_0$ 中，至少一半位置用的是 $Z$。

一般地，设 $A≤C N$。小误差和整除误差对每单位 $N$ 分别保证的位数至少为
$ (l-α)R-C/2, quad ((q+b)u-b)R. $
取两式的较小值为 $λ_N$。两条直线的斜率都是正的，所以对于足够大的 $R$，这个数为正，且趋于无穷。整除位数是整数，至少为 $λ_N N$ 就至少为 $ceil(λ_N N)$。这也解释了引理中的上取整。

到这里，我们已经核对了引理的精度要求。余下的问题是估计 $B_0$ 的代价。知道每个乘积里有多少个 $Z$ 还不够，许多乘积相加时，各个地点必须选中同一个乘积。

#sec("12.12",[排列计数与熵])

在同一个编号处摆六份表，其中三份用 $Z$，两份用 $L$，一份用 $G$。先从六个位置里选三个，再从余下三个里选两个，一共有 $20 times 3=60$ 种排法。怎样估计一百万份时的排法数？

试给每个位置三种选择，六份就有 $3^6=729$ 种。这个答案包括了六个字母全是 $G$ 的情形，也包括全是 $Z$ 的情形。若规定前一百万个位置里只有一次用 $G$，其余全用 $Z$，这个算法竟给出 $3^(10^6)$。实际只有一百万种。

上界偏大，原因是没有用到各字母的次数。若让每个位置按指定比例独立抽取字母，符合次数的每种排法都有同样的概率 $p$。它们互不相容，总概率至多为 1，因而至多有 $1/p$ 种。

#sub[先只放两种字母]
给四个位置放三个 $Z$ 和一个 $L$。若每个位置各有一半机会抽到 $L$，某一种指定排法的概率是 $1/16$。我们只得到一个上界 16。现在把抽到 $L$ 的机会减为四分之一，抽到 $Z$ 的机会增加到四分之三。指定排法的概率变为

$ (3/4)^3 times 1/4=27/256. $

上界立刻降到 $256/27<10$。实际只有四种。怎样把这个试法推广给三种字母和任意多的位置？

#fresh()
#metadata(none)<ix-12.12-1>
#sub[让抽签的概率替我们计数]

一般记三种比例为 $p=(p_Z,p_L,p_G)$，总份数为 $t$。这里 $t p_i$ 就是字母 $i$ 的次数，都是整数。各位置独立地按这三个概率抽取字母。每种符合指定次数的排法，出现的概率都相同，等于

$ p_Z^(t p_Z) p_L^(t p_L) p_G^(t p_G). $

若某个比例为零，直接略去该因子。设共有 $M$ 种合格排法，概率相加至多为 1。取对数就有 $log_2 M+sum_i t p_i log_2 p_i≤0$。移项得

#note[$ log_2 M≤t h(p), quad h(p)=-sum_i p_i log_2 p_i. $
这个函数叫作*熵*。约定 $0 log_2 0=0$，下标遍取三种字母。]

刚才六份表的比例为 $(1/2,1/3,1/6)$，每种具体排法的概率为 $1/432$，故 $M≤432$。和 60 相比并不紧，但它只用比例便算出了一个上界。

#sub[为什么先在同一编号处相加]
要让各地一致选中某种排法，可以给它们一个共同的 $M$ 值号码。按第七章，这笔代价至多为 $Δ(S)t h(p)$，这里还没除以 $R$。若把所有不同编号的排法堆到最后一次选，选择号码就必须送到远得多的地方。

#sec("12.13",[局部熵的合并])

每个编号处的比例可能不同。把每一处的比例都记下来，每种字母的次数只能取 $0,…,t$，一共 $R^r$ 处，所以记录所需的比特数至多为

$ log_2 ((t+1)^(3R^r))=3R^r log_2 (t+1). $

除以边界规模 $N=t R^(r-1)$，得 $(3R log_2 (t+1))/t$。这正是第 12.7 节算过的数。取 $t=R^3$，记录费用分摊到边界以后趋于零。

若一半的格子全选 $L$，另一半全选 $Z$，每格只有一种排法。总比例却是各占一半，按它估算，每份得付一比特。看来只看总比例有时会多付。有没有反过来少付的时候？

#sub[证明平均熵不超过总比例的熵]
设总比例为 $p$，某一处的比例为 $v$。若 $p_i=0$，该字母在各处都没有，直接删掉。令 $J$ 为满足 $v_i>0$ 的下标集合。用加权算术平均不小于几何平均（附录 B），

$ product_(i in J) (p_i/v_i)^(v_i)
≤ sum_(i in J) v_i p_i/v_i ≤1. $

取对数，得 $sum_(i in J) v_(i)(log_2 p_i-log_2 v_i)≤0$，移项即 $h(v)≤-sum_i v_i log_2 p_i$。设 $m=R^r$，第 $a$ 处的比例为 $v_(a i)$。各处都有 $t$ 份，故 $p_i=sum_(a=1)^m v_(a i)/m$。于是
$ 1/m sum_a h(v_a) ≤ -sum_i (1/m sum_a v_(a i)) log_2 p_i=h(p). $
这就证明了所需的不等式。

因此，各处在缩放前选择具体排法的费用相加至多为 $n Δ(S)h(p)$，再除以 $R$，就只剩 $N Δ(S)h(p)$。至于上面那笔把各处次数一起记下来的费用，需等移到固定端点后才能按固定的长度计价。

#sec("12.14",[两种误差与最坏分配])

近似中还留下许多项。每个编号用哪几种表、各用几次，都可能改变。哪种安排的代价最大？

先看一份。设目标值为 $w$。若近似表只花 $w-d$，它每用一次就节省 $d>0$。另两张表有的可能比目标便宜。为保险起见，用 $w+K_L,w+K_G$ 作上界，取 $K_L,K_G≥0$。

某一份次数记录里，三种表的总比例分别是 $z,x,y$。先算所有用表的费用，除以份数，再减去 $w$，得到

$ z(w-d)+x(w+K_L)+y(w+K_G)-w
=-z d+x K_L+y K_G. $

还要加上各地选排法的平均费用 $Δ(S)h(z,x,y)$。我们想证明这样算完以后，仍然比 $w$ 便宜。于是要试

$ x K_L+y K_G+Δ(S)h(z,x,y)<z d. $

是否直接代入 $x=l,y=u$ 就行？只看熵，最大值未必在这个角上。比如 $y=0$，从 $x=1/2$ 增到接近 1，熵就从 1 降到接近 0。

右端的 $z d$ 也在减小。把两边同除以正数 $z$，右端固定为 $d$，问题就变成了每次用 $Z$ 要替其他位置支付多少费用。 例如取 $y=0$，$x$ 从 $1/2$ 增到 $3/4$ 时，熵从 1 降到约 $0.811$，但 $h/z$ 从 2 升到约 $3.245$。

#fresh()
#metadata(none)<ix-12.14-1>
#sub[检查哪一种分配就够了]

设每次用 $Z$ 能节省 $d>0$，用 $L,G$ 超出目标的费用至多为 $K_L,K_G$。写 $x=p_L,y=p_G,z=1-x-y>0$。若要把所有费用摊给用 $Z$ 的位置，每个位置要负担

$ (x K_L+y K_G+Δ(S)h(z,x,y))/z. $

固定 $y$，若 $x$ 增加，$z$ 减少，前两项除以 $z$ 后都会增大或保持原值。还得看熵除以 $z$ 后怎样变化。

#sub[会求导的读者可以这样做]
固定 $y$，先取 $x,z>0$。因 $z$ 对 $x$ 的导数为 $-1$，直接求导得到

$ (dif h)/(dif x)=log_2 z-log_2 x. $

用商的求导法则，把导数乘上正数 $z^2$，结果为

$ z^2 (dif (h/z))/(dif x)
&=z(log_2 z-log_2 x)+h \
&=-(1-y)log_2 x-y log_2 y≥0. $

最后一步用到概率至多为 1。若 $x→0^+$，令 $t=1/x$，则 $-x log_2 x=(log_2 t)/t→0$。所以端点可以用连续性补上。交换 $x,y$ 可得另一方向的单调性。

所以只需检查 $x=l,y=u$。若此时左端除以 $z$ 后仍比 $d$ 小 $ρ>0$，其余情形的差额就至少有 $ρ$。

#fresh()
#metadata(none)<ix-12.14-2>
#sub[不求导也能比较这两个费用]

先只增加 $x$，把 $(z,x,y)$ 改成 $(z',x',y)$。想证的式子是

$ h(z',x',y)/z'≥h(z,x,y)/z. $

两边同乘 $z'$。右边出现一个小于 1 的数 $z'/z$。它很像第 12.13 节合并各处比例时用的权重。能把新比例写成两份旧比例的加权平均吗？

令 $a=z'/z$。若第一份取旧比例，权重给 $a$，仅这一份就把 $z'$ 全用完了。第二份只好没有 $Z$。还要保持 $y$ 不动，于是可试

$ (z',x',y)=a(z,x,y)+(1-a)(0,1-y,y). $

核对中间一项，$a x+(1-a)(1-y)=1-y-a z=x'$，确实成立。

第 12.13 节的证明中，最后取平均的一步改成按 $a,1-a$ 加权就行。新比例的熵至少是两份熵的加权平均，因而

$ h(z',x',y)≥a h(z,x,y)+(1-a)h(0,1-y,y)
≥a h(z,x,y). $

这正是所求。若只增加 $y$，把两种修正的地位互换即可。

#sec("12.15",[联合估计的极限])

上一节给出了平面中的估计。要用第 12.7 节的引理，还要对每一个不增加距离的映射都能作同样的估计。这里允许的目标空间有一套相容的普通谱系统。记 $H$ 为映射后在这套系统下的值。只知道整个平面上的 $P(Z)$，为什么还不够？映射可能把两点拉近，新系统未必能按原来的距离放回平面。

#sub[引用　用辅助线检验距离]
设 $Z≠0$ 且 $P(Z)≤b_0$。文献 [1] 引理 8.2 说，任给 $η>0$ 和点 $o$，可取包含 $S$ 和 $o$ 的有限点集 $U$，在其上添加一批二值线 $W$，使上述映射都满足
$ H(Z)+H(W)≤b_0+η+w(W). $

为什么会想到添线？在一对点间加 $j$ 根线。若距离缩短 $τ$，这些线的总值就减少 $j τ$。假定不等式失败，由于把下标集中到 $o$ 的像给出固定上界 $H(Z)≤C$，全部距离损失之和必小于 $C-b_0-η$。故这对点最多只能缩短常数乘 $1/j$。

原证明取逐次增大的有限集，合起来在平面中稠密，每对点都加 $j$ 根线。如果一直失败，每一对固定点的距离最终都恢复原值。把这种逐对收敛转成整张平面上的谱系统，还需原文关于超极限和完备化的结果。这里仅说明选线的理由。

#fresh()
#sub[新加的线会不会改变原来的比较]
对 $Z,L,G$ 各用一次引理，把选出的线合并成 $W$，零项略去。为什么可以合并？其他两组线在映射后的长度至多等于原长，在不等式两侧都加上它们的原长，原来的上界依然成立。

还要估计选择排法的代价。给 $S$ 上的共享二值号码 $J$ 另选一组线 $W_0$，使
$ H(J)+H(W_0)≤Δ(S)+η+w(W_0). $
在同一编号的 $t$ 份中，若有 $M$ 种排法，取 $m=ceil(log_2 M)$ 个二值号码即可。因为 $M≤3^t≤4^t$，有 $m≤2t$。所以每份预先带两组 $W_0$ 就足够。剩下 $2t-m$ 组只按原长估计。

目标每份的代价变为
$ w_*=w+w(W)+2w(W_0). $
在估计近似时，线的原长也恰好增加这么多。额外的 $η$ 每份至多用三次。取整只让每个编号多用不足一比特，缩放后额外代价至多为 $Δ(S) R^r/R$，除以 $N$ 等于 $Δ(S)/t$，趋于零。

实际构造时要先选好这些线，再用扩大后的地点数 $r$ 做盒子。所有新线也参加校验。把 $Y$ 展开时，新线保持不动。实数误差的相对 F 范数因此不变，整除性也不变。

#fresh()
#sub[为什么能把局部上界相加]
把端点映到另一个空间，并没有替内部的点指定去处。要把内部每份的上界加起来，需要先把映射延拓到这些点，且仍不增加任何两点的距离。这样每一次收缩都在同一点完成，不再增加费用。

这一步引用文献 [1] 第 7 节开头的延拓论证。它使用完备测地谱空间的非正曲率性质和 Lang–Schroeder 延拓定理。只会延拓实值函数还不够，此处值域本身是度量空间。

#sub[端点也要固定]
所有端点都在同一有界区域里。若边界总位数至多为 $C N$，把每个端点移到距离不超过 $a$ 的固定网格点，所需连线总费用至多为 $a C N$。通量中每个投影的变化至多为 $a$，由第 12.6 节的公式，总变化至多为 $π a C N$。保留输入端的编号和原先的方向划分，不把重合的端口合并。

设所需容差是 $δ N/4$。取 $a=δ/(4π(C+1))$，上述两个量都满足要求。这个 $a$ 与 $R$ 无关，所以网格可以预先固定。

用一棵固定长度的树连接网格点，传送次数记录的费用至多为树长乘 $3 R^r log_(2)(t+1)$，即 $o(N)$。距离移动只添上传送下标的线，不改变误差的系数。

#fresh()
#sub[把引理的矛盾写成两个数]

最后要确定能选到多大的 $δ$。设两种门槛已经固定，$1-l-u=s>0$，第 12.14 节算出的最大负担比 $d$ 小 $ρ>0$。每一份次数记录里都有 $z≥s$，所以每份表的平均节省至少是 $s ρ$。所有 $n$ 份一起缩小到 $1/R$，合计节省至少是

$ n s ρ/R=N s ρ. $

取 $η=s ρ/6$，每份至多用掉 $3η$，尚余 $δ=s ρ/2$。端点搬到网格后，边界通量至多减少 $δ N/4$，上界至多增加 $δ N/4$。再计入取整和记录次数的费用，得到

$ "通量" &≥N w_*-δ N/4, \
"统一上界" &≤N w_*-3δ N/4+o(N). $

两式相减，再除以 $N$，左边是通量超出上界的平均数，右边给出的下限趋向 $δ/2$。第 12.7 节的引理却说，这个平均数至多为一个趋于 0 的量。矛盾。

因而不能让最大负担严格小于 $d$。对每一组可用的 $l,u$ 都有

$ (1-l-u)d≤l K_L+u K_G+Δ(S)h(1-l-u,l,u). $

让 $l,u$ 从右侧分别趋向 $α,β$。每次先固定两道门槛做完证明，再让它们靠近。若一开始就令它们等于临界值，两种精度的估计都会出问题。

#sec("12.16",[综合练习　估算余量])

取 $ε=1/24,b=2,q=8$。先算

$ α=log_2 (9/8), quad β=2/10. $

能否把两道门槛都设为 $1/4$？因为 $(9/8)^4<2$，所以 $α<1/4$。又因 $β=1/5<1/4$，两道都合格。这样每个留下的乘积至少有一半位置用的是 $Z$。

合并掉的第一批项，其 F 范数至多为 $2^(A/2)((9/8)2^(-1/4))^n$。括号只比 1 小一点，却会连乘 $R N$ 次。第二批项每份平均至少能留下

$ 8 times 1/4-2 times 3/4=1/2 $

个因子 2，整笔至少被 $2^(ceil(n/2))$ 整除。这里所有计数都是整数。若 $n$ 除以 4 除不尽，条件“超过 $n/4$”照样能用，不必把比例改写成恰好取到的次数。

#sub[两道门槛能不能一同降低]
若为多留一点给 $Z$，试把两道门槛一同降到 $1/5$，会怎样？第一道仍行，因为 $(9/8)^5<2$。第二道却出了问题。用 $1/5$ 代入 $10u-2$，恰好得到零。

保留 $l=1/5$，把 $u$ 换回 $1/4$，两种精度就都符合要求，还把 $Z$ 的比例从 $1/2$ 提高到 $11/20$。这样在第 12.14 节的比较里，分给每个 $Z$ 的负担也不会增加。

#fresh()
#tag[第 12 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","s12.2",[12.2–12.6 接线与通量])[模加法校验和投影次序保证每个边界输入对应唯一填法。由第 5 章投影公式算出通量。]

#scope("引用","s12.7",[12.7 边界通量下界])[文献 [1] 引理 7.1。需要模谱平坦空间、固定端点、分方向的双射及高精度条件。]

#scope("书内证明","s12.8",[12.8–12.11 两种误差])[用有限平均、三角不等式和整除计数，给出同一组随机选择下的两项精度及分母界。]

#scope("书内证明","s12.12",[12.12–12.14 选择排法])[由加权均值不等式推导熵的合并与比值单调性，包括比例为零的边界。]

#scope("证明思路","s12.15",[12.15 辅助线与延拓])[文献 [1] 引理 8.2 及第 7 节。说明距离损失的估计，引用超极限和度量延拓步骤。其后的网格误差、余量和反证在本章给出。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(12,1,false)[两地点的盒子边长为 4，只有一层。共有几个校验器？若共享号码有四种取值，边界输入容量为多少比特？]
#drill(12,2,false)[三个地点时，取 $R=3$。列出编号 $y=(2,4,1)$ 的三个候选邻居。哪些接口留在边界？]
#drill(12,3,false)[沿用第 2 题。若 $b$ 端投影最大，模数为 6，边界两数为 1、3，求 $b$ 端的值。若改为 $a$ 端投影最大，输入端怎样改变？]
#drill(12,4,false)[令 $r=3,R=2,t=R^3$。求 $n,N$。若 $w(Y)=5$，未搬动端点时的通量是多少？]
#drill(12,5,false)[同一编号放四份表，两份 $Z$、一份 $L$、一份 $G$。数出排法，再用熵估计排法上限。]

#fresh()
#sub[概念辨析]
#drill(12,6,false)[几何位置相同的两个端口是否一定相接？写出一个具体反例。]
#drill(12,7,false)[三个号码都相等的张量能否替换三端校验张量？反过来，用三端校验张量复制一个给定号码可行吗？设模数为 2。]
#drill(12,8,false)[一个格子的 $U$ 和 $L$ 分别随机变号，再把变号后的两项相加。结果总等于同样变号后的 $Y$ 吗？用数值说明。]
#drill(12,9,false)[若 $u=β$，只丢掉 $j>u n$ 的项，净剩位数必然为正。由此能否推出每单位边界的精度趋于无穷？]



#sub[方法选择]
#drill(12,10,false)[给定 $b=1,q=2$，求能选到 $l>α,u>β,l+u<1$ 的 $ε$ 范围。若 $ε=1/6$，请给出一对具体的门槛。]
#drill(12,11,false)[一层有 $R^r$ 格。若 $t=R$ 或 $R^2$，分别估计报告每格三种次数所需的比特数除以 $N$ 后的上界。哪一种足够？]
#drill(12,12,false)[若 $ε=1/24,l=1/4$，记 $γ=l-α$。给定 $A≤6N$，怎样选 $R$，才能保证第一批舍去项逐格至多 $2^(-20N)$？]
#drill(12,13,false)[估计 $h(z,x,y)/z$ 时，有人只找 $h$ 最大的地方。用 $y=0,x=1/2$ 和 $3/4$ 作比较。]

#sub[独立证明]
#drill(12,14,false)[对两地点的盒子，证明 $R^2$ 格组成的 $2R-1$ 条通路所含格数依次为 $1,2,…,R,…,2,1$。若地点相距 $D$，证明缩小后的各通路两端距离之和为 $R D$。]
#drill(12,15,false)[把第 12.10 节的 $2^(j-l n)$ 换成 $c^(j-l n)$，$c>1$。求新的充分条件，并在 $ε=1/24,l=1/4$ 时检验 $c=3$。]
#drill(12,16,false)[证明若某一批 $m$ 个不等长的表组中，第 $i$ 组有 $t_i$ 份表，组内比例为 $v_i$，则各组排法数之积至多为 $2^(T h(p))$。这里 $T=sum_i t_i$，$p$ 为总比例。]
#go(12)

#start(13,[双误差下的几何下界])

一张三人共享比特的表，放在单位正三角形的三个顶点。允许你给八个格子各加一个偶数。你能让改过的表只用一条边就做出来吗？

把甲单独分到一侧。其余两人同举 0、同举 1 的两列，原来组成 $I_2$。加上偶数以后，这两列变成

$ mat("奇","偶";"偶","奇"). $

行列式仍为奇数。故这次切割的秩至少是 2。轮流隔开乙、丙，同样至少为 2。只用一条边总会孤立一个人，因此做不到。若只在三条边上放线，每一刀至少要跨过一比特，三刀相加，线的总容量至少是 $3/2$ 比特。

#sub[允许多个方案相加]
现在让甲乙的线负责一种方案，乙丙的线负责另一种，再把两张输出表逐格相加。单独隔开甲时，第一种方案可能最有用。单独隔开丙时，最有用的又可能换成第二种。把三刀的读数加起来，究竟能断定哪一组线足够长？

还可以把条件继续放宽。允许在原先的偶数上再加一点很小的偏差，允许答案带分母，也允许在三角形外增加辅助地点。我们希望只要给定误差大小、分母和方案数，就能说出至少有一组线必须多长。

下面先把上章得到的两个门槛代进同一条不等式。再把一次的答案放大到许多份，看看哪些附加费用可以分摊掉。

#fresh()
#sub[三刀测到的长线是不是同一组]

在单位正三角形上，三人的号码都取 0、1、2、3。先拿两份方案各做一张表。甲乙共享一条四值线，丙总填 0，得到 $T_1$。乙丙共享一条四值线，甲总填 0，得到 $T_2$。沿三刀分别量它们的切割秩，取二进制对数。图中彩色边标的是比特数。隔开一个人时，只看彩色边是否跨过这次切割。

#sketch(292,94,((30,70,70,12),(70,12,110,70,gray),(110,70,30,70,gray),(177,70,217,12,gray),(217,12,257,70),(257,70,177,70,gray)),((30,70),(70,12),(110,70),(177,70),(217,12),(257,70)),((15,68,[甲]),(68,0,[乙]),(116,68,[丙]),(162,68,[甲]),(215,0,[乙]),(263,68,[丙]),(29,29,[2]),(248,29,[2]),(63,79,[$T_1$]),(210,79,[$T_2$])))
#figcap("图 13-1")[隔开甲，只有左图的线跨过切割。隔开乙，两条线都跨过切割。]

#align(center,table(columns:4,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[方案],[隔开甲],[隔开乙],[隔开丙],[$T_1$],[2],[2],[0],[$T_2$],[0],[2],[2],[每列最大],[2],[2],[2]))

看第一行，三刀的和除以 2，恰好得到这组线的总长 2。第二行也对。可若逐列取最大值，再把最后一行的和除以 2，就得到 3。哪一组真的花了 3？没有。

这两份表只是用来检查推理。它们的和并未被要求等于某个目标。想拿一张目标表来约束许多方案，得先对整张表找一个下界，再设法用最贵的一组线和挑选方案的费用一起控制它。

#fresh()
#sub[知道至多能省多少，怎样求代价的下界]

第 12 章末尾的不等式中，想求的代价和另外几种费用写在一起。要把它单独列出来，先给其余各项取一组具体的数。

假设原来代价为 8，近似后代价记作 $P(Z)$。假定能选的两道门槛是 $l=u=1/4$。那么 $1-l-u=1/2$。按第 12.12 节的公式，先算这三个比例的熵。它给出了排法数的对数除以总位置数后的一个上界。

$ h(1/2,1/4,1/4)=1/2 dot 1+1/4 dot 2+1/4 dot 2=3/2. $

取 $Δ(S)=1$。先假定两张修正表都不比原表贵，于是 $K_L=K_G=0$。把这些数代入上章末尾的式子，得到

$ 1/2 (8-P(Z))≤3/2. $

两边乘 2，得 $8-P(Z)≤3$。这表示至多能省 3。把 $P(Z)$ 移到右边，再把 3 移到左边，就得到 $5≤P(Z)$。

现在只改一个条件。假如 $L$ 比原表贵 2，右边就要多出 $1/4 dot 2=1/2$。再乘 2，至多能省的数目变成 4，下界降为 4。允许修正表更贵，单凭这条式子能断定的就少了。

#note[这里的数字是练习移项用的假设。实际的比例能取多大，取决于近似的精度。下面的定理把这一限制也写进来。]

#sec("13.2",[有限次逼近的几何下界])

固定平面上的有限点集 $S$。设 $Y$ 是若干独立共享号码的积。第 $j$ 个号码在非空的 $S_j$ 上共享，有 $d_j$ 种取值。先把目标代价和近似条件写在一起。

$ w=w(Y)=sum_j Δ(S_j) log_2 d_j, $
$ Y=Z+G+L, quad Z_i in 2^(-b) ZZ, quad G_i in 2^q ZZ. $

这里 $b≥0,q≥1$ 都是整数。按第六章记 $P$ 为普通整平面系统的谱值上确界。先算

$ ε=norm(L)_F/norm(Y)_F, quad α=log_2 (1+3ε), \
β=b/(b+q), quad θ=1-α-β. $

若 $θ≤0$，第十二章所需的两个门槛无法同时留出余量。以下设 $θ>0$。对 $A=L,G$，只计它超过目标的那一部分费用，记 $K_A=max(0,P(A)-w)$，另约定 $K_0=0$。

#note[*引用　文献 [1] 定理 8.1*　取平面和二进制分母。模谱平坦空间的存在性采用同文定理 5.8。在这些前提下，
$ θ(w-P(Z))≤α K_L+β K_G+Δ(S) h(θ,α,β). $]

逐项读这个式子。若 $P(Z)<w$，左边是每次节省的费用乘上必须保留的比例。右边前两项给两种修正留出费用，最后一项支付选位置的代价。$h$ 是第 12.12 节的熵。

若 $L=0$，则 $Z=Y-G$ 本身逐格为整数，可取 $b=0$。于是 $α=β=0$，熵也为零，立刻得到 $P(Z)≥w$。

#fresh()
#metadata(none)<ix-13.2-1>
#sub[从第十二章的估计到定理中的三个系数]
先取 $b=2,q=8,ε=1/24$。上一章试过 $l=u=1/4$，那次证明的是
$ 1/2(w-P(Z))≤1/4 K_L+1/4 K_G+Δ(S) h(1/2,1/4,1/4). $
可是定理写的是 $α≈0.170$ 和 $β=0.2$。这两个数本来都不能直接用作门槛，怎样得到更强的结论？

设 $θ=1-α-β>0$。对每个正整数 $j$，取
$ l_j=α+θ/(3j), quad u_j=β+θ/(3j). $
这里多加的数既要为正，又要使两次增加的总量小于 $θ$。选分母 $3j$ 就同时满足了这两点。剩下的比例为 $s_j=θ(1-2/(3j))≥θ/3$。

固定 $j$，先让盒子的边长充分大。第 12.15 节的反证给出
$ s_(j)(w-P(Z))≤l_j K_L+u_j K_G+Δ(S)h(s_j,l_j,u_j). $
若 $w≤P(Z)$，上式由左右两边的符号就能判定。若 $w>P(Z)$，反证中用的 $d$ 正是这两个数的差。

现在才让 $j→∞$。第 12.14 节已说明熵在比例为零处也连续，故可逐项取极限。两边保留弱不等号，便得到定理中的式子。这里还要补上一个情形，上一章构造盒子时曾暂时排除只涉及一地的号码。

#fresh()
#sub[代数式里先查哪一项]

已知分母和整除条件，普通误差要压到多少以下才值得继续算？从 $θ>0$ 倒过来，有

$ log_2 (1+3ε)<q/(b+q)
quad ⇔ quad ε<(2^(q/(b+q))-1)/3. $

例如 $b=q=5$，右端是 $(sqrt(2)-1)/3≈0.1381$。要是只知道 $ε≤0.2$，还不能保证上页的定理用得上。此时要么找更好的误差估计，要么看看能不能把分母再约掉几位。

#sub[三件容易忽略的事]

第一，$Z$ 会不会恰好是零？若真如此，$Y$ 中每个 1 都要由一个偶数和一个小偏差凑成。所以这些位置上的偏差绝对值都至少为 1，$ε≥1$，早就通不过前面的检查。

第二，若一个号码只有一种取值，删去它不会改变任何量。若一个号码只在一地出现，$Δ$ 为 0，却会把整张表分成许多片。能随便固定一个取值吗？误差可能恰好集中在选中的那一片。

第三，若两张修正表的费用都不超过目标，右边仍然留着熵这一项。我们知道修正的比例，却没有告诉各地点在哪些位置上动手。下一节会算出，即使修正本身不额外收费，这一项也能相当大。

#fresh()
#metadata(none)<ix-13.2-3>
#sub[只有一个地点的号码怎样固定]

定理已经允许单地点号码。现在拆开它的证明，看怎样从每个号码至少由两地共享的情形推到一般情形。单地点号码不增加 $w$，却会增加格子。若要删掉它，得先保证分到手的误差没有变坏。

设有一个只在甲处出现的三值号码。沿着这个号码，把目标 $Y$ 切成三张表 $Y_1,Y_2,Y_3$。它们完全相同。修正表却可能不同。假设三片的相对误差依次是 0、0、$3/10$，整表的相对误差是多少？

设每一片目标的 F 范数为 $H$，则整表的平方范数为 $3H^2$，修正表的平方范数为 $(3H/10)^2$。所以 $ε^2=3/100$。若固定第三个号码，误差竟比整表还大。

一般地，同时指定各地所有单地点号码的取值。若共有 $m$ 种指定法，就切出 $m$ 片。记各片的相对误差为 $ε_j$。同样的计算给出

$ ε^2=(ε_1^2+…+ε_m^2)/m. $

若每一片都比整表的相对误差大，平方的平均也会更大，与上式矛盾。故至少有一片 $ε_j≤ε$。在所有表中同时取这一片。分母和整除条件照旧，目标值 $w$ 不动。取一片是局部线性映射，故 $Z,L,G$ 的谱值都不会增加。

#fresh()
#metadata(none)<ix-13.2-4>
#sub[一片的估计为何对整张表有效]
把选中那一片的量都加上撇号。固定号码就是只取一组指定坐标，故 $2^b Z'$ 仍为整数表，$G'$ 的每一项仍是 $2^q$ 的倍数。沿用原来的 $b,q$，于是 $β'=β$。又由 $ε'≤ε$ 得 $α'≤α$，所以 $θ'≥θ>0$。

若仍有多人共享的号码，可对这片用上一章的结果。这里保留原来的地点集 $S$，不用的地点只取一个坐标。由于局部取片不能增加谱值，且 $w'=w$，有
$ P(Z')≤P(Z), quad K'_L≤K_L, quad K'_G≤K_G. $
注意第一个不等号的方向。我们要给 $P(Z)$ 找下界，所以改用较小的 $P(Z')$ 会使任务更难。具体地，
$ w-P(Z)&≤w-P(Z') \
&≤(α' K'_L+β K'_G+Δ(S)h(θ',α',β))/θ' \
&≤(α K_L+β K_G+Δ(S)h(θ,α,β))/θ. $
最后一步先把 $K'_L,K'_G$ 换成较大的原值，再用第 12.14 节的单调性，把 $α'$ 提高到 $α$。两边乘以 $θ$ 就是整表的结论。

若没有多人共享的号码，$w=0$。由 $θ>0$ 知 $Z$ 非零，第 6.3 节给出每个谱点的值至少为 1，故 $P(Z)≥0$。此时左边非正，右边非负。

#sec("13.3",[两种下界的数值比较])

两地相距 1，目标为 $Y=I_(256)$。把行列各分成 128 对。在对角线上放 128 块相同的小表，块外全填 0。每一块这样拆。

$ I_2=underbrace(mat(1,1/32;32,1),Z_0)
+underbrace(mat(0,0;-32,0),G_0)
+underbrace(mat(0,-1/32;0,0),L_0). $

每个 $Z_0$ 的第二行是第一行的 32 倍，故秩为 1。整张 $Z$ 是这些块的直和，秩恰为 128。相距 1 的两地点上，$P(Z)=log_2 128=7$。现在先把答案遮住。

*用上节的式子。* 这里 $w=8$，$Δ(S)=1$。两张误差表的秩都不超过 256，所以 $K_L=K_G=0$。有 $b=q=5$，小误差一共 128 格，故

$ ε=sqrt(128)/(32 sqrt(256))=1/(32 sqrt(2)). $

由此 $α≈0.09260,β=1/2,θ≈0.40740$。代入得

$ P(Z)≥8-h(θ,α,β)/θ≈4.697. $

*用第 10.10 节的式子。* 把同一组数代入切割秩估计，得

$ R≥256(1-ε^2) (5-log_2 (1+1/sqrt(2047)))/10
≈127.13. $

秩为整数，因此 $R≥128$，再取对数就得到 7。这里一刀就能量完整张表，矩阵估计更精确。许多个地点上要追问哪一组线最长，还得用顾及整张表的谱值。

#fresh()
#sub[不靠小数，怎样断定秩至少是 128]

我们要排除 $R=127$。并不需要知道小数点后第二位。试把对数项换成 $1/25$，下界却只有

$ (256-1/8)(5-1/25)/10=126.914. $

还差一点。再试 $1/28$，有
$ (256-1/8)(5-1/28)/10=284533/2240>127. $

只剩下证明那个对数确实小于 $1/28$，也就是要证 $1+1/sqrt(2047)$ 的 28 次方小于 2。因为 $45^2<2047$，把底数放大到 $46/45$ 即可。

直接乘 28 次嫌麻烦。写成四个 7 次方。用二项式定理，$binom(7,j)≤7^j$，于是

$ (1+1/45)^7≤sum_(j=0)^7 (7/45)^j
<1/(1-7/45)=45/38. $

最后只须两次平方。$45^4=4100625$，而 $2 times 38^4=4170272$，前者较小。所求的严格不等式成立。

#note[为什么特意试 $1/28$？先把对数项当成未知数 $v$，解 $(256-1/8)(5-v)/10>127$，得 $v<75/2047$。分子为 1 的分数里，$1/28$ 刚好能用。]

#sec("13.4",[误差项的谱值估计])

上节的 $G,L$ 很容易算。若只告诉你各地各有多少种号码，能给 $K_G,K_L$ 找一个共同上界吗？

记第 $x$ 个地点的坐标数为 $d_x$。数组总格数为 $D_Y=product_(x in S) d_x$。这个数连零格都要算。譬如三人共享一个二值号码，非零格只有 2 个，总格数却为 8。

把任意同样大小的非零表 $A$ 暂放到一点 $o$。只有一个地点时，它的谱值为 0。再按第六章的搬运办法把各个下标送回各地。每送回一条，费用至多为路程乘比特数。取 $o$ 为 $S$ 中一点，就有

$ P(A)≤sum_(x in S) norm(x-o) log_2 d_x
≤diam(S) log_2 D_Y. $

这里 $diam(S)$ 是最远两点的距离。右端也能作为 $K_L,K_G$ 的上界。

熵也有一个与具体比例无关的上界。删去等于零的比例，用其余 $p_i$ 作权重，对 $1/p_i$ 用附录 B.3 的加权均值不等式，

$ product_i (1/p_i)^(p_i) ≤ sum_i p_i (1/p_i)≤3. $

左边取二进制对数便是 $h(p)$。因此 $h(p)≤log_2 3$。记 $a=α+β$，代回第 13.2 节，得到文献 [1] 定理 1.1 中的简明估计。

#note[若 $a<1$，则
$ (1-a)(w-P(Z))≤a diam(S) log_2 D_Y \
+Δ(S) log_2 3. $]

这个上界省掉了两张修正表的具体信息，代价是即使没有误差，右端也留着一项常数。

#fresh()
#metadata(none)<ix-13.4-1>
#sub[怎样把搬运费用再压低一些]

单位正三角形上，三人共享一个比特。简明估计把 $K_A$ 放宽到 $1 times 3=3$。那是把三段路都按最长的 1 收费，连已经在集合点的号码也算了一段路。

若选一个顶点作集合点，只需走两段长 1 的路，就有 $P(A)≤2$。扣去 $w=3/2$，多出来的费用降到 $1/2$。请在下图中从 $o$ 沿绿色线段走到三个顶点，比较两幅图中线段的总长。灰边只标明原来的三角形。

#sketch(277,96,((95,77,15,77),(15,77,55,8),(55,8,95,77,gray),(171,77,211,8,gray),(211,8,251,77,gray),(251,77,171,77,gray),(211,54,211,8),(211,54,171,77),(211,54,251,77),(211,32,244,32,gray)),((15,77),(55,8),(95,77),(171,77),(211,8),(251,77),(211,54)),((3,60,[$o$]),(197,49,[$o$]),(57,61,[1]),(249,26,[$1/sqrt(3)$])))
#figcap("图 13-2")[左图有两段长为 1 的路。右图有三段等长的路。]

集合点一定要从三个顶点中挑吗？按第六章，整个平面上的系统也能给新地点打分。高为 $sqrt(3)/2$，从顶点到重心是高的 $2/3$，所以三段长都是 $1/sqrt(3)$，所以

$ P(A)≤sqrt(3), quad K_A≤sqrt(3)-3/2≈0.232. $

这一回只为改进上界，不必证明中心最好。对任意有限点集和任意集合点 $o$，保留各段的实际长度，再减去目标值，可用

$ K_A≤max(0,sum_(x in S) norm(x-o) log_2 d_x-w). $

因此只知道各地下标的个数时，也能通过选择集合点来改进上界。

#sec("13.5",[从一份到渐近下界])

若一张表有 8 格，做两份有 $8^2$ 格，做三份有 $8^3$ 格。上节估计里有一个 $D_Y$，它会不会随份数长得太快？

固定目标 $Y$ 和地点集 $S$。用 $Z_n$ 近似 $Y^(tensor n)$，允许每次另选两笔修正和位数，满足

$ Y^(tensor n)=Z_n+G_n+L_n, \
(Z_n)_i in 2^(-b_n) ZZ, quad (G_n)_i in 2^(q_n) ZZ. $

规定 $b_n≥0,q_n≥1$ 为整数，并假设

$ b_n/q_n→0, quad ε_n=norm(L_n)_F/norm(Y)_F^n→0. $

由第 13.2 节，$α_n=log_2 (1+3ε_n)→0$，且 $0≤β_n≤b_n/q_n→0$。故 $a_n=α_n+β_n$ 终会小于 1。

现在把上节的式子逐项替换。目标代价变成 $n w(Y)$，格子数变成 $D_Y^n$，但它出现在对数里，$log_2 (D_Y^n)=n log_2 D_Y$。地点没动，所以直径和半周长都不变。当 $n$ 足够大而 $a_n<1$ 时，两边除以正数 $n(1-a_n)$ 得

$ w(Y)-P(Z_n)/n ≤
(a_n diam(S) log_2 D_Y + Δ(S)(log_2 3)/n)/(1-a_n). $

右边的第一笔费用因 $a_n→0$ 消失，第二笔由 $n$ 份共同分摊，分母趋于 1。于是

#note[$ liminf_(n→∞) P(Z_n)/n ≥ w(Y). $
给定任意正数 $δ$，从某一回起，每一回的平均谱值都至少为 $w(Y)-δ$。]

#fresh()
#metadata(none)<ix-13.5-1>
#sub[“充分大”能不能换成一个数]

仍用单位正三角形上的共享比特。假设第 $n$ 回已知 $b_n/q_n≤1/n$，$ε_n≤1/n$。要使 $P(Z_n)/n≥1.49$，从多少份起就有把握？

先给对数找一个不含对数的上界。由二项式定理 $1+3/n≤(1+1/n)^3$。再看 $(1+1/n)^n$，其第 $j$ 次项是 $binom(n,j)n^(-j)$，把分子中 $j$ 个因子各自放大到 $n$，得到上界 $1/(j!)$。当 $j≥2$ 时，$j!≥2^(j-1)$。故对 $n≥2$，

$ (1+1/n)^n≤2+sum_(j=2)^n 2^(-(j-1))<3. $

于是 $log_2 (1+1/n)<2/n$，从而 $α_n≤6/n$。又有 $β_n≤1/n$，合起来 $a_n≤7/n$。

单位正三角形给出 $diam(S)=1,Δ(S)=3/2$。三人各用一位，$log_2 D_Y=3$。取 $n>7$，代入上页的不等式并用 $log_2 3<2$，
$ 1.5-P(Z_n)/n ≤(3 times 7/n+3/n)/(1-7/n)=24/(n-7). $

只要 $n≥2407$，右边就不超过 $0.01$。所以 2407 份起一定够。这个答案可以往前推吗？很可能可以。单把 $log_2 3$ 换成 2 就已经放宽了一次，给 $α_n$ 的估计也不紧。

#sec("13.6",[多组线网的费用比较])

假设第 $n$ 回的近似表写成

$ Z_n=T_(n 1)+…+T_(n m_n). $

每个 $T_(n j)$ 都由一组两人线经过各地点的线性映射得到。允许每组各自使用辅助地点，最后只在相同的 $S$ 上输出。记第 $j$ 组线的加权总长为 $W_(n j)$，其中每条线的长度要乘上它运送的比特数。设 $M_n=max_j W_(n j)$。

由限制的单调性，$P(T_(n j))≤W_(n j)$。再用第七章的求和法则，得到

$ P(Z_n)≤M_n+Δ(S) log_2 m_n. $

把它和上节的估计合在一起。若允许的方案数满足 $log_2 m_n=o(n)$，选择方案的平均费用也趋于零。因此

#note[*每份线长的下界*　在第 13.5 节的两种误差条件下，若 $log_2 m_n=o(n)$，则
$ liminf_(n→∞) M_n/n ≥ w(Y). $
也可以写成 $M_n≥n w(Y)-o(n)$。]

回到单位正三角形。一份目标是共享一个比特，所以 $w(Y)=3/2$。取 $δ=0.005$，从某个 $n$ 起，总有一组线每份至少花 $1.495$。至于是哪一组，可以随着 $n$ 改变。

若有人说每组都只用 $1.49$，这个说法和下界冲突。若改成 $1.5-1/sqrt(n)$，就不能这样反驳了。对任何固定的 $δ>0$，只要 $n>1/δ^2$，后一个数便超过 $1.5-δ$。下界本身也没有提供这样的构造。

#fresh()
#metadata(none)<ix-13.6-1>
#sub[把选择方案的费用单独列出来]

上节给了一个明确保证。假设仍有 $b_n/q_n≤1/n,ε_n≤1/n$，每次准备用 $m_n$ 组方案相加。把同一张近似表的两个不等式挨着写，$n>7$ 时

$ 1.5-24/(n-7)≤P(Z_n)/n≤M_n/n+1.5(log_2 m_n)/n. $

取 $n=4096$，允许 $m_n=n^2$。此时 $log_2 m_n=24$，于是
$ M_n/n≥1.5-24/4089-36/4096>1.485. $

如果设计者坚持每一组都只花 $1.4n$ 呢？把 $M_n/n$ 换成 $1.4$，移项得

$ log_2 m_n ≥4096/1.5 times (0.1-24/4089)>257. $

这意味着必须准备超过 $2^257$ 组。可见同一条式子能回答两类不同的问题。给定组数，可以追问最贵的一组至少要花多少。给定每组的费用上限，也可以倒过来问至少要准备用多少组。

#note[下界是设计方案时的必要条件。即使拿得出 $2^258$ 组，仍得另行证明它们确实能把目标近似到要求的精度。]

#sec("13.7",[综合练习　改变一个条件])

单位正三角形上仍做 $n$ 份共享比特。设近似满足

$ b_n=n, quad q_n=n^2, quad ε_n≤1/n, quad m_n=n^4. $

此时 $b_n/q_n=1/n$，普通相对误差趋于零，$log_2 m_n=4 log_2 n=o(n)$。假设每组方案的线长都不超过 $1.4n$，那么选择费用每份至多为 $6(log_2 n)/n$。等它低于 $0.04$，近似表的平均谱值就至多为 $1.44$。但第 13.5 节说只要批量足够大，平均谱值至少为 $1.45$。两句话不可能同时成立。

试着只改方案数，允许 $m_n=2^n$。多出来的一项每份就是 $3/2$。刚才的矛盾消失了。到底要多少组，才有希望把每组的线长压低？下面请你把不等式反过来用。

#v(14pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("引用","s13.2",[13.2 有限次双误差下界])[文献 [1] 定理 8.1 的平面二进制情形。依赖同文定理 5.8、引理 7.1 与 8.2，所需的度量空间理论见第 12.15 节。]

#scope("书内证明","s13.2",[13.2 门槛的极限与取片])[在上一章估计的前提下，先固定两门槛再趋近临界值。用平方平均选出单地点号码的一片，验证下界的方向。]

#scope("书内证明","s13.3",[13.3–13.4 具体估计])[逐块校验秩与误差，用集合点给出统一费用，证明三项熵至多为二进制对数 $log_2 3$。]

#scope("书内证明","s13.5",[13.5–13.7 渐近推论])[以 13.2 的下界和第 7 章的求和法则为前提，证明线长下界并算出有限份数的保证。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(13,1,false)[设 $b=2,q=6,ε=1/9$。求 $α,β,θ$，不用小数判断能否用第 13.2 节。]
#drill(13,2,false)[只知 $b=q=3$ 和 $ε≤1/7$。这个误差保证够吗？若改为 $ε≤1/8$ 呢？]
#drill(13,3,false)[边长为 2 的正方形，四点共享一个八值号码，另有一条对角线共享一个独立的二值号码。求 $w(Y)$、$Δ(S)$、直径和 $log_2 D_Y$。用第 13.4 节估计 $a=1/100$ 时 $P(Z)$ 的下界。]
#drill(13,4,false)[在第 3 题的正方形上，把集合点取在中心。算出 $K_L,K_G$ 的一个共同上界。]

#sub[概念辨析]
#drill(13,5,false)[若 $L=0$，题目只保证 $b=1000$，为什么仍能推出 $P(Z)≥w$？若只知道 $L$ 很小，结论还成立吗？试改动第 13.3 节的一块小表。]
#drill(13,6,false)[一地独有的号码把表分成两张等长的目标片。两片相对误差为 $1/8$ 和 $3/8$。有人直接取平均 $1/4$，错在哪里？]
#drill(13,7,false)[若只改成 $q_n=3n$，其余仍照第 13.7 节开头，算出 $β_n$。第 13.5 节的哪一步失效？换用第 13.4 节的三角形中心，能否排除每组都只花 $1.4n$？]

#sub[方法选择]
#drill(13,8,false)[若只给第 13.3 节的 $ε,b,q$，并要求证明 $R≥100$，应选哪个下界？把另一条下界也换成秩作比较。]
#drill(13,9,false)[单位正三角形上，仍取第 13.6 节末的误差条件。令 $n=1024,m_n=32$。能否排除所有方案都只花 $1.46n$？]
#drill(13,10,false)[保持第 13.7 节的误差条件。把方案数改为 $2^(floor(sqrt(n)))$ 或 $2^(floor(n/10))$，各能直接推出 $M_n/n$ 的什么渐近下界？]

#sub[独立证明]
#drill(13,11,false)[保持第 13.7 节的误差条件。若每组线长至多为 $1.2n$，证明 $liminf (log_2 m_n)/n≥1/5$。]
#drill(13,12,false)[在第 13.5 节的误差条件下设 $Δ(S)>0$。若有固定 $d>0$ 使每组方案的总长从某处起至多为 $n(w(Y)-d)$，证明对任意 $0<c<d/Δ(S)$，最终必有 $m_n>2^(c n)$。]
#drill(13,13,false)[第 13.4 节取正三角形中心给出了 $sqrt(3)$ 的搬运费用。证明这已经是三个顶点各送一比特时，单个集合点可达到的最小值。]
#go(13)

#deep("A",[两种误差缺一不可吗])

第 13 章说，若交来的答案是 $Z$，允许把它分两步改成目标 $Y$，

$ Y=Z+G+L. $

既然 $G$ 可以很大，何必费力把 $L$ 压得那么小？既然我们能做到很小的误差，何必再加上一个大数？先看一笔计算，看看这两项是怎样一同出现的。

#sub[一个接近 1 的数，怎么带出一个 16]

想让 $a+b sqrt(2)$ 与 $a-b sqrt(2)$ 的和是 16，只要取 $a=8$。再让前一个数接近 1，便希望 $b$ 接近 $(1-8)/sqrt(2)≈-4.95$。取整数 $-5$ 试一试，得到

$ x=8-5 sqrt(2)≈0.92893, quad x'=8+5 sqrt(2)≈15.07107. $

第一个数离 1 不远。第二个数大得多。不过两数相加，麻烦的根号正好消失，$x+x'=16$。整数 16 又有一个好处，它能被 $2^4$ 整除。

假如手里只有第二个数的近似值，怎样把它和 1 联系起来？由 $x=16-x'$，我们应该用 $-x'$。只准写四位二进制小数，相邻两个候选数相差 $1/16$。算 $16(-x')≈-241.14$，取最接近的整数再除以 16，便有 $Z=-241/16=-15-1/16$。把 16 加回来，得到 $15/16$。要回到目标 1，还差 $1/16$。

$ 1=underbrace(-15-1/16,Z)+underbrace(16,G)+underbrace(1/16,L). $

#note[只用一项修正会怎样？$1-Z=16+1/16$，它既不接近零，也不能写成 16 的整数倍。要是把 $Z$ 再改成 $-15$，当然容易。可是 $Z$ 一经给定，我们要研究的正是这份答案已经做到了什么。]

#fresh()
#sub[把这个办法用到一整张表上]

刚才有两处近似。先把它们分开，别让四舍五入的小数混在一起。因为 $x+x'=G$，所以

$ L=1-Z-G=(1-x)-(Z+x'). $

第一项来自用 $x$ 代替 1，第二项来自用 $Z$ 代替 $-x'$。分别算出它们约为 $0.07107$ 和 $0.00857$。相减正好是 $0.0625$。若只知道两项的大小，加起来仍能给出一个上界。

现在给一张表 $X$，其中每格都写成 $a+b sqrt(2)$，这里 $a,b$ 是整数，随格子而变。逐格改成 $a-b sqrt(2)$，得到 $X'$。只要每个 $a$ 都是 8 的倍数，两表的和 $G$ 就逐格是 16 的倍数。设 $X$ 接近目标 $Y$，另有人交来一张接近 $-X'$ 的表 $Z$。照原样做减法，

$ Y&=Z+G+L, quad G=X+X', \
L&=(Y-X)-(Z+X'), \
norm(L)_F&≤norm(Y-X)_F+norm(Z+X')_F. $

你不必事先知道两处偏差的符号是否相同。只要上式最右端相对 $norm(Y)_F$ 足够小，且 $Z$ 的分母符合要求，就可以试用第 13 章的估计，检查这张 $Z$ 的谱值能低到哪里。

#sub[哪一件事还没做？]
我们没有证明总能找到满足这些要求的 $X$ 和 $Z$。从一张给定的表出发，怎样选乘数，同时管住两种写法下的大小，正是第 15、16 章要解决的困难。先把问题反过来。既然已经有了等式，哪些条件使等式有用？下面几节都把位数事先给定，再看谁能交出合格的表。

#dsec("A",2,[一个反例要保留哪些条件])

有人想把第 13.2 节中“独立共享号码的积”换成“由 0 和 1 组成的任意表”，把 $w(Y)$ 换成 $P(Y)$。若这样还能得到原来的不等式，许多别的任务也能用同一个办法来估计。

先试 $L=0$。此时 $Z=Y-G$ 是整数表，可以取 $b=0$。取 $q=1$，也就是每格允许相差一个偶数。新说法将给出

$ P(Z)≥P(Y). $

两地相距 1 时，非零矩阵的 $P$ 就是秩的二进制对数。问题成了，能否用一张秩较低的整数表，逐格保持原表的奇偶性？

#sub[为何从三行开始试]
两行两列的 0、1 表若满秩，行列式只能是 $1$ 或 $-1$。譬如把左上角的数加上 2，行列式就增加右下角的数的两倍。逐格加上任意偶数，直到所有格子都改完，行列式仍是奇数，绝不可能变成零。三行两列若秩为 2，同样能找到一块这样的二阶子式。下一步值得试的是三行三列。

为了降秩，我们希望第三行是前两行的差。为了不改变奇偶性，原表的第三行只要在前两行*不同*的位置填 1 就可以了。试用 $(1,1,0)$ 和 $(1,0,1)$ 作前两行。它们的差是 $(0,1,-1)$。把 $-1$ 换成 1，就得到想试的目标。

先把目标和实际交来的表并排放在这里。

$ Y=mat(1,1,0;1,0,1;0,1,1), quad
Z=mat(1,1,0;1,0,1;0,1,-1). $

请先各算一次行列式。差一个负号能不能让秩不同？

#fresh()
#sub[一次成功，能连续用下去吗？]

按第一行展开，$det Y=1(0-1)-1(1-0)=-2$。所以 $Y$ 的秩为 3。$Z$ 的第三行是头两行之差，头两行又不成比例，故秩恰为 2。可见 $P(Z)=1<log_2 3=P(Y)$。这里 $G=Y-Z$ 只有右下角是 2，别处全是 0。其余条件一个都没有丢。

再取 $n$ 份，设 $Y_n=Y^(tensor n)$，$Z_n=Z^(tensor n)$。同一个格子上的两串乘数分别对应，每一对奇偶性相同。积要成为奇数，所有乘数都得是奇数。因此两张大表仍然逐格同奇偶。取

$ G_n=Y_n-Z_n, quad L_n=0, quad b_n=0, quad q_n=1. $

误差比例为零，位数之比也是零。但由矩阵的张量积秩公式，

$ P(Z_n)/n=log_2 (2^n)/n=1, quad P(Y_n)/n=log_2 3. $

所以把目标放宽到任意 0、1 表，连渐近的说法也会失败。你还可以从第 10.7 节看出失去的条件。这个满秩三阶矩阵里没有三阶单位子矩阵。它仅有的三阶子式本来就是偶数。

由此还能得到一个正面的结果。若某张秩为 $r$ 的 0、1 表有一个奇数的 $r$ 阶子式，逐格加上偶数以后，这个子式仍是奇数。因为按排列展开时，每个乘积的奇偶性不变。于是秩至少为 $r$。这说明有的目标虽不表示共享号码的积，在 $L=0$ 的两地问题中仍保得住下界。

#sub[另一个容易漏掉的正整数条件]

若把 $q≥1$ 放宽为 $q≥0$，取 $Y=I_4$，$Z$ 为全 1 表，令 $G=Y-Z$，$L=0$。$G$ 逐格是 $2^0=1$ 的倍数，$Z$ 却只有秩 1。这里反驳的是“相差整数也能保住秩”。不能把 $b=q=0$ 直接代进 $b/(b+q)$，那个分式没有定义。

#dsec("A",3,[每个格子都很准，整张表就准吗])

回到合格的目标 $Y_n=I_(2^n)$，两地相距 1。它表示共享 $n$ 个比特，$P(Y_n)=n$。先不许有整除误差，让 $G_n=0$。

如果连 $L_n$ 的大小都不管，只在左上角留一个 1 就够了。这样 $Z_n$ 的秩为 1，$P(Z_n)=0$。可是其余的 1 全丢了，当然谈不上近似。

试把验收方法改严一点。对每一格都要求

$ abs((Y_n)_(i j)-(Z_n)_(i j))≤1/n. $

这个上界趋于零。更进一步，能不能让主对角线上*完全准确*，每个非对角格都通过检查，同时让 $P(Z_n)/n$ 趋于零？

#sub[把问题改成给每行配一个向量]

想降低秩，可以先让表写成两张窄表相乘。要使对角格等于 1，最方便的办法是取一批单位向量，把第 $(i,j)$ 格填成第 $i$ 个向量和第 $j$ 个向量的内积。每个向量和自己的内积正好是 1。

两支向量若垂直，内积为零。可我们想用很少的坐标容纳 $2^n$ 支向量，不能指望它们两两垂直。只好试试彼此接近垂直的向量。

#note[取四个分量，每个分量选 $1/2$ 或 $-1/2$。两支这样的向量有三处同号、一处异号，内积是 $(3-1)/4=1/2$。两处同号、两处异号呢？内积是零。看来要让内积小，只须让同号和异号的次数相差不多。]

#sub[给很多向量同时挑符号]

选一个正整数 $N$ 当作坐标数。给每个向量独立地抛 $N$ 次公平硬币，每次记下 $+1$ 或 $-1$。把这些行排成一张 $2^n$ 行、$N$ 列的表 $U$，令

$ Z_n=1/N U U^T. $

这相当于每行都除以 $sqrt(N)$ 再求内积。写成上式还有一个好处，最终的分母只要 $N$。而且 $Z_n$ 的每一列都是 $U$ 的列的线性组合，所以秩至多为 $N$。

#fresh()
#sub[怎样估计非对角格的大小]
固定两个不同的行号。每个位置，把这两行的符号相乘。四种等可能的搭配里，两种给 $+1$，两种给 $-1$。不同位置又互不影响。因此这个非对角格的值是 $S/N$，其中

$ S=ξ_1+…+ξ_N, $

各个 $ξ_j$ 独立，取 $1$ 和 $-1$ 的概率各为一半。只要 $abs(S)≤N/n$，这一格就过关了。

展开 $S^2$，交叉项的平均都是零，每个平方项都是 1，所以 $EE S^2=N$。若失败的概率为 $p$，只算失败时的贡献也有 $p(N/n)^2≤N$。这给出 $p≤n^2/N$。

现在有将近 $4^n$ 个格子。即使把 $N$ 取成 $n^6$，把各格的失败概率上界加起来仍会超过 1。用这个估计，连“至少有一次能全对”都保证不了。有没有办法让特别大的 $abs(S)$ 在平均数里占得更重？

#sub[把平方换成偶数次幂]

先试 $S^4$。展开后有 $N^4$ 项，每一项都从四份和式各取了一个符号。下面三项里，哪些取平均后还能留下来？请查每个下标出现了几次。

$ ξ_1 ξ_2 ξ_1 ξ_3, quad ξ_1 ξ_2 ξ_1 ξ_2, quad ξ_1 ξ_1 ξ_1 ξ_1. $

第一项有只出现一次的下标，平均为零。后两项的下标都成双，乘积恒等于 1。一般地，若某个下标出现奇数次，只翻转那个符号就能把所有取值两两抵消。若每个下标都出现偶数次，乘积必为 1。

算 $EE S^(2n)$ 时，仍然只需数每个下标都出现偶数次的项。要一项不漏地列出它们，可以先把 $2n$ 个位置配成 $n$ 对，再给每一对指定相同的下标。这么列会重复。譬如四个下标全相同时，三种配对都能列出它。我们需要上界，重复无妨。

#align(center,table(columns:3,inset:5pt,stroke:none,align:center,
[$(1,2)(3,4)$],[$(1,3)(2,4)$],[$(1,4)(2,3)$],
[$a,a,b,b$],[$a,b,a,b$],[$a,b,b,a$]))
#figcap("表 13A-1")[上行列出四个位置的配对，下行给两对分别填下标 $a,b$。令 $a=b$，三列便给出同一项。]

#fresh()
#sub[一个格子出错的概率要小到什么程度]
每次拿最靠前的空位，给它找同伴，选择数至多 $2n$。配完 $n$ 对，至多有 $(2n)^n$ 种配法。每对有 $N$ 种下标可以填，所以

$ EE S^(2n)≤(2n)^n N^n. $

继续用 $p$ 表示指定的一格失败的概率。把刚才平方的算法改成 $2n$ 次幂。失败时 $S^(2n)>(N/n)^(2n)$，其余时候也非负。于是

$ p (N/n)^(2n)≤EE S^(2n)≤(2n)^n N^n, $
$ p≤(2n)^n N^n n^(2n)/N^(2n)=(2n^3/N)^n. $

现在要把它乘上 $4^n$，所以括号里的数要比 $1/4$ 小。取 $N≥16n^3$，括号里至多是 $1/8$。于是至少有一格失败的概率至多 $4^n (1/8)^n=2^(-n)<1$。同一行参与许多内积，各格未必独立。我们只把失败的情形合并计数，重复算的只会多，所以上界仍然成立。

取 $N$ 为不小于 $16n^3$ 的最小的 2 的幂，便有 $N<32n^3$。挑一次没有失败的结果，令 $b_n=log_2 N$，$q_n=n$。后者可以自由选，因为 $G_n=0$。这样 $b_n/q_n→0$，而

$ 0≤P(Z_n)/n≤(5+3 log_2 n)/n→0. $

#result("结论")[即使对角线全对，每格的偏差也一致地趋于零，仍不能用这个条件代替第 13.5 节的相对 F 范数条件。]

检查一下偏差藏在哪儿。第 10.4 节对 $Z_n$ 的核给出 $norm(I_(2^n)-Z_n)_F^2≥2^n-N$。除以 $2^n$，右端趋于 1。分散到许多格子里的小偏差，平方相加以后再也不能忽略了。

#dsec("A",4,[分母究竟可以放宽多少])

现在恢复相对 F 范数的要求。第 13.5 节给的充分条件是 $b_n/q_n→0$。把它改成 $b_n=q_n$，能省去一半的费用吗？

先区分两个“一半”。两地相距 1，$Y_n=I_(2^n)$。如果把秩从 $2^n$ 降到 $2^(n-1)$，确实少了一半的秩。可谱值只从 $n$ 降到了 $n-1$，每份才省 $1/n$。想把谱值减半，秩得降到 $2^(n/2)$。两者相距甚远。

#sub[试算一笔有限的账]
取 $n=6$，原来的秩为 64。给定 $q=8,b=24$，要求 $ε≤1/128$。第 9.6 节可以把一个单位方阵近似成秩一表，但做 $r$ 行要花 $(r-1)q$ 位分母。所以一次只能做四行。把 64 行分成 16 组，能不能把秩降到 16？

两张图都只画出左上方三组，每个方块代表四行四列。右图的三个 $U$ 都是同一张秩一表。再看块外的零，哪些地方会增加误差？

#align(center,table(columns:3,align:center+horizon,inset:6pt,stroke:none,
[$mat(I_4,0,0;0,I_4,0;0,0,I_4)$],[$→$],
[$mat(#text(fill:sea)[$U$],0,0;0,#text(fill:sea)[$U$],0;0,0,#text(fill:sea)[$U$])$]))
#figcap("图 13A-1")[每个 $I_4$ 单独改成 $U$。跨组的格子一直是零，不需要修正。]

整张表由 16 个互不重叠的方块作直和而成。秩相加，得到 16。现在还得验算总误差，再查有没有更好的拼法。

#sub[每块出一点错，加起来会不会太多]

令 $a=2^8$。按照第 9.6 节，$U$ 的第 $(i,j)$ 格为 $a^(i-j)$。它是行因子 $a^i$ 乘列因子 $a^(-j)$。右上角的 $a^(-3)$ 正好用足 24 位分母。对角线下方用 256 的整数倍消去，上方的数用小误差消去。每块的相对误差平方至多 $1/(2^16-1)$。

若每块小误差的平方和为 $u$，整表的平方和为 $16u$。但 $norm(I_(64))_F^2=64$，所以整表的相对误差平方仍是 $16u/64=u/4$。因此 $ε≤1/sqrt(65535)<1/128$。

#fresh()
#sub[把十六个方块混在一起，有机会降到十五吗？]

若只检查分块方案，就没法排除跨组的做法。第 10.10 节的秩下界却对任意合格的 $Z$ 都成立。它要求整除位数 $q≥1$、分母位数 $b≥0$，两者都是整数，还要求 $0≤ε<1$。本题全都符合。若 $R$ 是 $Z$ 的秩，就有

$ R≥64(1-ε^2)(8-log_2 (1+ε/sqrt(1-ε^2)))/32. $

由 $ε≤1/128$，知根号分式至多 $1/sqrt(128^2-1)<1/16$。又因 $(17/16)^4<2$，对数小于 $1/4$。把 $1-ε^2$ 进一步减小到 $63/64$，有

$ R>64 dot 63/64 dot (8-1/4)/32=1953/128>15. $

所以 $R$ 至少为 16。两边合起来说明，在指定的三项限制下，最小谱值正好是 $log_2 16=4$。不用假定对手也按四行一组来做。

#sub[先写清楚要对哪些近似一概成立]

回到 $n$ 份。每一次开工前，给定两个整数 $b_n≥0$ 和 $q_n≥1$。近似者可以自行安排三个矩阵，但必须满足

$ I_(2^n)=Z_n+G_n+L_n, quad
(Z_n)_(i j) in 2^(-b_n) ZZ, quad (G_n)_(i j) in 2^(q_n) ZZ. $

记 $ε_n=norm(L_n)_F/sqrt(2^n)$。这一回只要求 $ε_n→0$，没有指定它必须以多快的速度趋于零。位数的比值也不预设极限。为了把结论写短些，记

$ B_n=1+b_n/q_n, quad A_n=log_2^+ (2^n/B_n). $

这里 $log_2^+ x=max(0,log_2 x)$，也就是取对数以后，若得到负数便改成零。为什么要改，先看下面的推导。

#fresh()
#sub[第一步　任意方案最终都省不掉的部分]

当 $n$ 足够大时，$ε_n≤1/8$。这时 $ε_n/sqrt(1-ε_n^2)≤1/sqrt(63)<1/7$。因为 $(8/7)^3<2$，第 10.10 节中减掉的对数小于 $1/3$。于是

$ rk Z_n &≥2^n (1-ε_n^2)(q_n-log_2 (1+ε_n/sqrt(1-ε_n^2)))/(q_n+b_n) \
&>2^n dot 63/64 dot (2q_n/3)/(q_n+b_n)>2^n/(2 B_n). $

这里用了 $q_n≥1$，所以 $q_n-1/3≥2q_n/3$。右端为正，秩至少是 1。取对数得到 $P(Z_n)>log_2 (2^n/B_n)-1$，又有 $P(Z_n)≥0$。较弱但对两种情形都好用的写法是

$ P(Z_n)≥A_n-1. $

#sub[第二步　分母和整除位数给定以后，怎样来分块]

照刚才的办法，把对角线切成若干块，每块尽量大。不过有一个麻烦。若 $q_n$ 一直等于 1，沿用 $a=2^(q_n)$，第 9.6 节只能保证每块的相对误差至多 $1/sqrt(3)$。各块再多，这个上界也不会趋于零。

$q_n$ 规定的是至少要整除到哪一位。我们可以主动多做几位。取 $t_n=max(q_n,n)$，改用 $a=2^(t_n)$。下三角中出现的数当然仍是 $2^(q_n)$ 的倍数。同时保证每块相对误差至多 $1/sqrt(4^n-1)$。代价是每增加一行，分母就要多用 $t_n$ 位。

最多能做几行？让正整数 $k$ 满足 $(k-1)t_n≤b_n$，解得最大的允许块长为

$ k_n=1+floor(b_n/t_n). $

依次放入这么大的块，最后一块剩几行就做几行。若 $k_n>2^n$，整张表就是最后那一块。

#fresh()
#sub[改用更高精度，到底多花了多少]
即使大小不齐，误差仍然合格。设各块的阶数为 $r_1,…,r_m$，相对误差为 $e_1,…,e_m$，则

$ ε_n^2=(r_1 e_1^2+…+r_m e_m^2)/(r_1+…+r_m)≤1/(4^n-1). $

因为第 $j$ 块的目标是 $I_(r_j)$，其平方范数恰为 $r_j$。这也说明为何不能把不同大小的块的相对误差直接取平均。

每块秩恰为 1，连只有一行的块也是如此。所以这份答案的秩正好是块数 $ceil(2^n/k_n)$。现在只差把它和 $2^n/B_n$ 比一比。

分母预算不变，块长从大约 $1+b_n/q_n$ 缩到了 $1+floor(b_n/t_n)$。要估计多用了几块，只要给新块长一个下界。

对 $x≥0$，$1+floor(x)$ 既不小于 1，也不小于 $x$，自然不小于两者的平均。又因为 $q_n,n$ 都至少是 1，$t_n=max(q_n,n)≤n q_n$。所以

$ k_n≥(1+b_n/t_n)/2 ≥ (1+b_n/(n q_n))/2 ≥ B_n/(2n). $

将块数向上取整最多多一块。因此

$ rk Z_n≤1+2n dot 2^n/B_n≤(2n+1) max(1,2^n/B_n). $

两边都为正，取对数就落到了下面第二个不等式。注意两个式子里的 $Z_n$ 各指什么。

#result("两地共享的分母与代价")[两地相距 1，目标为 $I_(2^n)$，事先给定 $b_n,q_n$。令 $B_n=1+b_n/q_n$，$A_n=log_2^+ (2^n/B_n)$。

对每一列符合位数条件且 $ε_n→0$ 的近似，充分大时都有
$ P(Z_n)≥A_n-1. $
对同样的位数条件，存在一列近似满足
$ P(Z_n)≤A_n+log_(2)(2n+1), quad ε_n≤1/sqrt(4^n-1). $]

#fresh()
#sub[下界在哪一种增长速度下开始改变？]
除以 $n$，上下界之间至多相差 $(1+log_(2)(2n+1))/n$，趋于零。两地问题里，想知道每份最低要花多少，只须算 $A_n/n$，误差会随份数增加而消失。这个结论并没有说每个固定的 $n$ 都能达到下界。

现在把 $A_n$ 除以 $n$，展开对数，

$ A_n/n=max(0,1-(log_2 B_n)/n). $

先遮住下表的末列。每一行只给出 $b_n/q_n$，请先加 1，再取对数，然后除以 $n$。看最后剩下多少。末列写的是每份谱值能达到的最低极限，要求 $ε_n→0$。

#align(center,table(columns:3,stroke:none,align:center+horizon,inset:5pt,fill:(x,y)=>if y==0 {pale},
[$b_n/q_n$],[$(log_2 B_n)/n$],[最低极限],
[$1$],[$1/n$],[$1$],
[$n^4$],[$log_2 (1+n^4)/n$],[$1$],
[$2^floor(n/2)-1$],[$floor(n/2)/n$],[$1/2$],
[$2^n-1$],[$1$],[$0$]))
#figcap("表 13A-2")[头两行都不满足 $b_n/q_n→0$，却保得住每份 1。第三行要把分母位数与整除位数的比增到指数大小，才省到了每份一半。]

第二行可用 $1+n^4≤2n^4$。最后一行的零是平均费用的极限。若 $q_n=1$，上面的分块方案未必只用一块，不过块数至多 $2n+1$，已足够了。

#sub[如果各回的位数忽高忽低]
令偶数回采用第一行，奇数回采用第三行。构造出的每份费用在两列子数列上分别趋于 1 和 $1/2$。这时候不能谈一个共同的极限。下极限却可以算，最小是 $1/2$。

事实上，对任意给定的位数序列，每一列合格近似的下极限至少是 $liminf_(n→∞) A_n/n$，分块方案恰好取到它。这是第 8.5 节的保序性和上页两条不等式合起来的结果。

#dsec("A",5,[没有整除误差时，能放宽到哪一步])

还记得 $θ=1-α-β$ 吗？若 $θ≤0$，第 13.2 节的论证就停了。能不能据此断言几何下界一定坏了？先把 $G$ 固定为零，允许 $X$ 是任意实数表。把近似记作 $X$，以便稍后用它造另一份近似 $Z$。

和第 13.2 节一样，我们引用文献 [1] 定理 5.8 保证平面上存在模谱平坦空间。$P$ 仍按第 6.8 节在复数上定义。下面只讨论各格为实数的表，这样就能直接用实向量的内积。

还要补引同文定理 8.1 的最后一句。$G=0$ 时，定理允许不受分母限制的实数表，取 $β=0$。于是 $θ>0$ 化为

$ log_2 (1+3ε)<1, quad "即" quad ε<1/3. $

不能把任意实数贸然取成 $b=0$。那样所有格子都得是整数。我们用的是原定理另给的情形。

取 $Y=I_9$，只去掉最后一个对角格。目标长度是 3，偏差长度是 1，恰好撞上 $ε=1/3$。但实际的秩还有 8，远没有降到 1。我们希望有一个估计，能说明换一种做法、容许同样大小的偏差，究竟有没有可能花得更少。

#sub[要是 $X$ 恰好等于 $5Y$ 呢？]

这时 $ε=norm(Y-X)_F/norm(Y)_F=4$，离要求差得远。可是只要在一个地点把全部坐标乘 $1/5$ 就能得到 $Y$。反过来乘 5 也行。因此 $P(X)=P(Y)$，一点没有损失。

由此想到，除了看两张表相减有多大，还可以试着把 $X$ 乘一个数以后再相减，看能不能更接近 $Y$。在平面上，这就是求一点到一条直线的距离。对表也能照办，把所有格子按同一次序排成向量即可。

#note[这一招对双误差能直接用吗？若 $G$ 里有 16，把整个等式乘 $1/5$，$16/5$ 已不是 16 的整数倍。改变倍数对 $P$ 没有影响，却可能破坏整除条件。]

#fresh()
#sub[一个角度究竟能告诉我们多少]

给定非零实数表 $X,Y$，写 $⟨X,Y⟩=sum_i X_i Y_i$，下标遍历所有格子。把内积的绝对值除以两个长度的积，得到夹角余弦的绝对值

$ γ=abs(⟨X,Y⟩)/(norm(X)_F norm(Y)_F). $

把 $Y$ 的终点往 $X$ 所在的直线作垂线。先在图上找出垂足，再比较垂线段和从 $X$ 终点到 $Y$ 终点的距离。

#sketch(278,96,((12,80,264,80,gray),(22,80,225,80),(216,76,225,80),(216,84,225,80),(22,80,146,14),(136,15,146,14),(139,22,146,14),(146,14,146,80,warm),(146,14,225,80,gray),(146,72,154,72,warm),(154,72,154,80,warm)),((22,80,ink),(146,80,warm),(146,14,ink),(225,80,ink)),((8,74,[$O$]),(153,4,[$Y$]),(113,82,[$c X$]),(230,68,[$X$])))
#figcap("图 13A-2")[橙线下端为垂足 $c X$。从 $Y$ 到直线上别的点都更远。]

解 $⟨X,Y-c X⟩=0$，有 $c=⟨X,Y⟩/norm(X)_F^2$。故 $norm(c X)_F=γ norm(Y)_F$。勾股定理给出

$ min_t norm(Y-t X)_F^2=(1-γ^2) norm(Y)_F^2. $

#result("余弦下界　文献 [1] 定理 8.3 在实数表上的应用")[设 $Y$ 是平面上独立共享号码的积，$X$ 是同格式的非零实数表。记 $d=Δ(S)$，其中 $S$ 是全部地点。若 $γ>0$，则
$ P(X)≥w(Y)-d log_2 (γ^(-2)). $]

光把 $X$ 缩放一次，只能把相对误差降到 $sqrt(1-γ^2)$。若 $γ=1/2$，这仍大于 $1/3$。还得想办法把与目标垂直的那部分抵消掉。

#dsec("A",6,[怎样只留下沿目标方向的分量])

先拿一个能亲手试遍所有情形的例子。取

$ Y=I_2, quad X=mat(3,4;6,1). $

投影到 $Y$ 所在直线的结果应是 $⟨Y,X⟩Y/norm(Y)_F^2=2 I_2$。这一回有个额外要求，计算时只能把 $X$ 在各地点分别变换，再把所得的表取平均。为什么这样麻烦？每一步若都是可逆的局部变换，各张表的谱值就都和 $X$ 相同。最后求和要多花多少，第 7.4 节有现成的上界。

#sub[先让不该出现的格子消失]

只让第二行变号，右下角的 1 也跟着变了号。怎样把它改回来？再把第二列变号。这会不会把刚才改掉的非对角格也改回去？请逐格对照。

$ 1/2 (mat(3,4;6,1)+mat(3,-4;-6,1))=mat(3,0;0,1). $

现在两个对角格不相等。把行的次序倒过来，列的次序也倒过来，两个对角格就交换了位置。再平均一次，

$ 1/2 (mat(3,0;0,1)+mat(1,0;0,3))=2 I_2. $

两次操作合起来，等于把四张由 $X$ 变来的表相加再除以 4。每一次变号和交换都能撤销。譬如同时给行列变号，甲按约定的行号变号，乙按约定的列号变号，谁也不需要知道对方取了哪个坐标。

#note[若换成三人共享号码，能不能把三人相应的坐标全都变号？考虑某一格，三个号码全相同时，它会乘上 $(-1)^3$。这个本想留下的格子也变号了。]

#fresh()
#sub[让最后一个地点负责抵消符号]

三人共享一个号码，某格的三个编号记为 $i,j,k$。怎样检验 $i=j=k$？可以把它拆成 $i=k$ 和 $j=k$ 两次检验。先看第一对。

给每个可能的号码 $a$ 独立抽取一个等可能的符号 $u_a=±1$。甲的 $i$ 号坐标乘 $u_i$，丙的 $k$ 号坐标乘 $u_k$。若 $i=k$，两数之积恒为 1。若 $i≠k$，两数相互独立，乘积的平均是零。

再抽一套独立的新符号 $v_a$ 检验 $j=k$。乙乘 $v_j$，丙再乘 $v_k$。下面把三组操作排成表。请比较头两行，先看丙乘的两个因子分别和谁配对。

#align(center,table(columns:5,align:center,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},
[编号],[甲],[乙],[丙],[总乘数],
[$(0,0,0)$],[$u_0$],[$v_0$],[$u_0 v_0$],[$1$],
[$(0,1,0)$],[$u_0$],[$v_1$],[$u_0 v_0$],[$v_1 v_0$],
[$(1,1,0)$],[$u_1$],[$v_1$],[$u_0 v_0$],[$u_1 u_0 v_1 v_0$]))
#figcap("表 13A-3")[第一行总乘数始终是 1，后两行各有只出现一次的独立符号，因此总乘数的平均为零。]

把最后一行单独拿出来算算。四个符号共有 16 种等可能的搭配。先随意定下 $u_1,u_0,v_1$。最后的 $v_0$ 若取 1，总乘数就是前三个的积，若取 $-1$，总乘数就恰好相反。八对搭配这样一一抵消。

这种做法不要求三人互相查看正在处理的号码。只要事先约好同一张符号表，丙就知道面对自己的第 $k$ 个坐标时该乘哪两个数。

有更多地点时，也选最后一地作比较的对象。其余每一地各领一套独立的符号。最后一地对自己的每个号码，乘上各套中对应符号的积。只要有一地与最后一地不同，便有一对符号的乘积平均为零，又与别的配对相互独立。全部相同才留下来。

#fresh()
#sub[两根线共用一个地点，还能各做各的吗？]

甲乙共享一个二值号码，乙丙另共享一个三值号码。乙有 $2 times 3=6$ 个坐标，依次标成 $(0,0),(0,1),(0,2),(1,0),(1,1),(1,2)$。乙要给第一个号码变号，同时又给第二个号码变号，只须把这两种符号的积乘到自己那一对编号上。两次检验互不干扰。

变号取平均以后，只有编号形如 $(i,(i,j),j)$ 的六格留下。若这六格原来的数分别是 $2,0,1,7,3,5$，接下来应当把每格都变成它们的平均数 3。

怎样仅用局部操作做到？把二值号码随机重排，甲乙用同一种排法。再独立地把三值号码随机重排，乙丙用同一种排法。每种排法取到的机会相同。盯住一个固定的目标格，原来两个二值号码中每一个被送到指定位置的概率都是 $1/2$，三值号码中每一个被送到指定位置的概率都是 $1/3$。所以六格中每一格都有 $1/6$ 的机会来到这里。

#sub[推广到任意一串共享号码]

顺序也值得核对。先固定一种排法，只对变号取平均，不合法的格子归零。再对所有排法取平均。每次重排都让持有同一号码的各地一起换，所以不相同的号码不会被排成相同。

给每个号码独立地做刚才的检验与重排。令 $M$ 为所有号码的取值数之积。合法格恰有 $M$ 个，每格最后得到的平均数是 $⟨Y,X⟩/M$，其余格得到零。原文在这一段先要求每个号码至少有两地共享、至少有两种取值。在这里也可连同其余情形一起处理。单地点的号码只重排，不必检验。只有一种取值的号码什么也不用做。

把一次抽出的全部变换合写成 $U$。它只重排各地坐标和改变符号，因而保持 F 范数和谱值。又因为 $Y$ 在合法格取 1，别处取 0，$norm(Y)_F^2=M$。我们已经证明

$ EE[U(X)]=⟨Y,X⟩/norm(Y)_F^2 Y. $

#dsec("A",7,[不必把所有排法都用一遍])

有了精确的平均，为什么还要近似？光把一个 $m$ 值号码重新排列，就有 $m!$ 种办法。逐一相加，第 7.4 节要收取至多 $d log_(2)(m!)$ 的额外费用。即使只想证明一个很小的下界，也可能被这笔费用抵消。

只抽取少数几张来平均，结果通常不再恰好等于目标。但第 13.2 节允许一点偏差。我们希望用尽量少的表，把平均结果的相对误差压到 $1/6$ 以内。

#sub[先把平均数调到目标上]
上节只得到 $Y$ 的一个倍数。由于 $γ>0$，倍数不为零，可以把每张表都除以它。记

$ W=norm(Y)_F^2/⟨Y,X⟩ U(X). $

于是 $EE W=Y$，每个样本都有 $P(W)=P(X)$。再看长度。刚才的乘数可能很大，但它的影响恰好可以用 $γ$ 写出。

$ norm(W)_F=norm(Y)_F^2/abs(⟨Y,X⟩) norm(X)_F=norm(Y)_F/γ. $

#sub[一次抽样可能有多差？]
把 $W-Y$ 的长度平方展开，再逐项取平均。中间的内积只在第一个位置上有随机量，可以先取平均再做内积。于是

$ EE norm(W-Y)_F^2
&=EE norm(W)_F^2-2⟨EE W,Y⟩+norm(Y)_F^2 \
&=(γ^(-2)-1) norm(Y)_F^2. $

如果 $γ=1/2$，相对误差的平方平均是 3。一次会差这么多，多取几次为什么能变好呢？

#fresh()
#sub[为什么抽四次，误差平方的平均能除以四]

先独立抽两次，记 $V_1=W_1-Y$，$V_2=W_2-Y$。平均表的偏差是 $(V_1+V_2)/2$，所以

$ norm((V_1+V_2)/2)_F^2
=1/4 (norm(V_1)_F^2+2⟨V_1,V_2⟩+norm(V_2)_F^2). $

关键是中间这一项。固定一格，$V_1$ 和 $V_2$ 在这一格上的数相互独立，而且各自平均为零，所以乘积的平均为零。再把各格相加，得到 $EE ⟨V_1,V_2⟩=0$。剩下两项的平均一样，两份除以 4，正好只剩一半。

四次时，分母变为 16，四个平方项留下，六对交叉项的平均全是零。一般地，独立抽 $m$ 次，令 $Z=(W_1+…+W_m)/m$，便有

$ (EE norm(Z-Y)_F^2)/norm(Y)_F^2=(γ^(-2)-1)/m. $

这一步要求交叉项的平均为零，独立抽样就能保证这一点。若只抽一次，把同一张表抄上四遍再平均，得到的还是原来的表，偏差一点也没有变小。

如果 $γ=1/2$，要把右端压到 $1/36$，取 $m=108$ 就够。总能找到一组抽法，使误差平方不超过平均值，否则平均值也会比它自己大。

#sub[为什么下文把 108 改成 144]

我们要把同一套算法用于各种 $γ$，还要让 $γ$ 变成高次幂。为免减去 1 以后再处理零和取整，统一取 $m=ceil(36γ^(-2))$。若 $γ=1/2$，得 144。多抽这几次，换来两个方便的界，

$ 36γ^(-2)≤m≤37γ^(-2). $

右边用了 $γ≤1$，向上取整多出来的 1 不超过 $γ^(-2)$。等到取过对数，这两个界只差一个常数。

#dsec("A",8,[怎样消去抽样多花的常数])

回想我们要证的式子。它只允许损失 $d log_2 (γ^(-2))$。可刚才单是把 $m$ 张表加起来，就已经要在这个数上再加 $d log_2 37$。又该用第 8 章的办法了，先把许多份合起来做，最后分摊一次性的费用。

先把目标换成 $Y_n=Y^(tensor n)$，把 $X$ 换成 $X_n=X^(tensor n)$。按格展开，两个张量积的内积满足

$ ⟨A tensor B,C tensor D⟩
&=sum_(i,j) A_i B_j C_i D_j \
&=(sum_i A_i C_i)(sum_j B_j D_j). $

长度也相乘，所以新余弦是 $γ^n$。各个地点还在原处，$d$ 不变。目标费用变成 $n w(Y)$。对每个整平面系统都恰有 $H(X_n)=n H(X)$，取上确界便得 $P(X_n)=n P(X)$。这里每一份都是同一张 $X$，不需假定不同张量同时在某个系统上取到最大值。

#sub[在哪一步抽样？]
必须先组成 $n$ 份的表，再对它抽样。譬如 $γ=1/2$，做两份只要 $ceil(36 dot 4^2)=576$ 张。若先各取 144 张再作积，就有 $144^2=20736$ 项，而且两份乘起来的误差还得重新估计。

第 13A.7 节给出一张平均表 $Z_n$，其相对误差至多 $1/6$。样本数不超过 $37γ^(-2n)$。它们各自的谱值都是 $n P(X)$，平均时除以一个非零数也不改谱值。于是

$ P(Z_n)≤n P(X)+d n log_2 (γ^(-2))+d log_2 37. $

#fresh()
#sub[还要证明平均表的费用不会太低]

设 $L_n=Y_n-Z_n$。若 $P(Z_n)≥n w(Y)$，所要的下界已经有了。以下只管较难的情形 $P(Z_n)<n w(Y)$。

我们能控制 $L_n$ 的长度，却不知道它的谱值。幸好 $L_n$ 是两张已知表的差。把减法看成加上负表，用第 7.4 节的两项求和法则，

$ P(L_n)≤max(n w(Y),P(Z_n))+d log_2 2=n w(Y)+d. $

故修正表超出目标的费用 $K_(L_n)$ 至多为 $d$。在现在讨论的情形下，$L_n$ 一定非零。否则 $Z_n=Y_n$，就回到了第一种情形。

#sub[这一次只需要一个不随份数改变的上界]

现在用第 13A.5 节引出的无整除误差情形。记 $a=log_(2)(1+3/6)=log_(2)(3/2)<1$。实际误差至多 $1/6$，所以 $α≤a$，$θ=1-α≥1-a>0$。把定理中各项依次写出，

$ θ(n w(Y)-P(Z_n))≤α K_(L_n)+d h(θ,α,0). $

左边括号为正，可以把 $θ$ 换成较小的 $1-a$。右边用第 13.4 节的熵上界，得到

$ (1-a)(n w(Y)-P(Z_n))≤a d +d log_2 3. $

右端与 $n$ 无关。除以 $1-a$，把所得常数记成 $C$。第一种情形也满足 $n w(Y)-C≤P(Z_n)$。再接上刚才的抽样上界并除以 $n$，

$ w(Y)≤P(X)+d log_2 (γ^(-2))+(C+d log_2 37)/n. $

这对每个正整数 $n$ 都成立。令 $n$ 趋于无穷，就证明了第 13A.5 节的余弦下界。请留意，最后消去的是 $1/n$ 那一项。$γ$ 变成 $γ^n$ 的代价正比于 $n$，分摊后仍然留在式中。

#dsec("A",9,[余弦下界什么时候刚好取到])

在 $S$ 的每个地点都共享同一个 $m$ 值号码，记 $Y=D_(S)(m)$，设 $d=Δ(S)>0$。$Y$ 恰有 $m$ 个格子填 1。只留其中 $r$ 个，$1≤r≤m$，其余改成零，得到 $X$。

保留下来的 $r$ 个号码可以重新编号。各地删掉没用的坐标就得到 $D_(S)(r)$，添回零坐标又得到 $X$。所以 $P(X)=d log_2 r$。再算角度，

$ ⟨X,Y⟩=r, quad γ^2=r^2/(r m)=r/m. $

于是损失为 $w(Y)-P(X)=d log_(2)(m/r)=d log_2 (γ^(-2))$。只要 $r<m$，把系数 $d$ 改小一点，这个例子就会违反改后的下界。

#sub[回到误差恰好等于三分之一的问题]

取 $m=9,r=8$。两地共享时这正是第 13A.5 节开头留下的问题。此时相对误差 $ε=1/3$，第 13.2 节中的 $θ$ 已经等于零。余弦下界仍能推出 $P(X)≥d log_2 8$，而且正好取到。

还可以更进一步。对于任意同格式的实数表 $X$，只要 $norm(Y-X)_F≤ε norm(Y)_F$ 且 $ε<1$，$X$ 不可能为零。把第 13A.5 节中对所有 $t$ 的最小值，与只取 $t=1$ 时的值比较，

$ (1-γ^2) norm(Y)_F^2 ≤ norm(Y-X)_F^2 ≤ ε^2 norm(Y)_F^2. $

约去 $norm(Y)_F^2$，移项便得 $γ^2≥1-ε^2>0$。因此对任意共享号码的积，都有

$ P(X)≥w(Y)+d log_2 (1-ε^2). $

固定 $ε<1$，换成 $n$ 份目标，右端的第二项仍是同一个常数。可见在没有整除误差时，只要相对误差始终不超过同一个小于 1 的数，平均到每份的下界就保得住。

#fresh()
#sub[把“每次都小于 1”换成“离 1 始终有一段距离”]

设目标是 $n$ 份两地共享比特。每次只保留一个对角格，就有 $ε_n^2=1-2^(-n)$。它每次都小于 1，费用却一直是零。问题出在 $log_(2)(1-ε_n^2)=-n$，这项跟着份数一起增长了。

再试另一种删法。$n≥2$ 时只留下 $ceil(2^n/n)$ 个对角格。这一次 $ε_n$ 同样趋于 1，可是 $1-ε_n^2≥1/n$，故

$ P(X_n)/n≥1-(log_2 n)/n→1. $

而删去不需要的坐标不会增加谱值，所以 $P(X_n)/n≤1$。同样趋于 1 的误差，竟能给出完全不同的平均代价。要判断能否保住下界，得追问还有多少比例的平方长度留在目标方向上。

#sub[哪些结论可以带回双误差问题？]

把 $Y=Z+G+L$ 写成 $Y-(Z+G)=L$，余弦下界的确可以用。不过它管的是 $P(Z+G)$。若 $G$ 自己就有很高的谱值，这个结果能否给 $P(Z)$ 一个同样好的下界？

拿第 9.5 节的秩一表来检验。将其中的 8 换成 $2^q$，令 $q$ 增长。$Z+G$ 是上三角矩阵，对角线全为 1，所以永远满秩。$Z$ 却始终只有秩 1。单独估计和的谱值，根本不能区分这两件事。

正因为这样，允许两种修正同时出现时，我们还得回到整除位数、分母位数和数值偏差之间的关系。单靠小误差得到的放宽，不能直接用在一笔很大的整除修正上。

#sub[本章结论与证明范围]

#scope("书内证明","s13A.2",[哪些条件不能随手删掉])[第 13A.2、13A.3 节分别反驳任意 0、1 目标与逐格误差一致趋零的推广。]
#scope("书内证明","s13A.4",[两地共享的分母与代价])[给定两组位数序列，若相对误差趋零，便可求出每份谱值的最小下极限。]
#scope("引用","s13A.5",[无整除误差时的余弦下界])[据文献 [1] 定理 8.1 末句，对实数表推导定理 8.3 并证明系数最优。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill("13A",1,false)[第 13A.1 节若只能写三位二进制小数，仍取最接近 $-x'$ 的数 $Z$。求 $Z$ 和 $L$。这回来自两处近似的偏差会互相抵消吗？]

#drill("13A",2,false)[两地相距 1，$Y=I_5$。把最后一个对角格改成零得到 $X$。求 $γ^2$、相对误差的平方和 $P(X)$。余弦下界能恢复这个谱值吗？]

#sub[概念辨析]

#drill("13A",3,false)[第 13A.6 节中三人共享一个二值号码。为了少抽两次符号，有人让 $v_0=u_0$，$v_1=u_1$。找一个本应消失却始终留下的格子，并说明原因。]

#drill("13A",4,false)[第 13A.3 节中，如果把每格误差的上界改成 $2^(-n)$，还能让 $P(Z_n)/n→0$ 吗？仍取 $G_n=0$。]

#sub[方法选择]

#drill("13A",5,false)[两地相距 1，目标为 $I_(32)$，给定 $q=10$、$b=30$、$ε≤1/128$。求所有合格矩阵 $Z$ 中的最小秩。只说明某一种分块所需的块数够吗？]

#drill("13A",6,false)[给定 $Y=D_(S)(80)$，其中 $S$ 含三个地点，$Δ(S)=2$，不许有整除误差。要让实数表 $X$ 的相对误差不超过 $1/4$，$P(X)$ 最小是多少？若把 $80$ 改成 $81$，同一做法的上下界还能直接相等吗？]

#sub[独立证明]

#drill("13A",7,false)[用第 13A.3 节的记号。证明 $EE S^4=3N^2-2N$。再问，若只用四次幂所得的概率上界，再把各非对角格的上界相加，取 $N$ 为 $n$ 的固定次幂够不够？]

#drill("13A",8,false)[在第 13A.4 节给定 $b_n,q_n$ 的两地问题中，证明以下两件事等价。不可假设下面的比值有极限。

① 每列合格且 $ε_n→0$ 的近似都有 $liminf_(n→∞) P(Z_n)/n≥1$。

② $(log_2 (1+b_n/q_n))/n→0$。]

#go("13A")

#deep("B",[半周长与距离的选择])

#sub[三家店，两种里程]

三家店共用一个二值号码。甲在 $A=(0,0)$，乙在 $B=(3,0)$，丙在 $C=(3,4)$。铺电缆可以走直线，沿街送货只能东西走、南北走。先分别算一算从甲到丙的路程。图上每格边长为 1，两幅图的地点完全相同。

#sketch(298,112,(
  ..range(5).map(i=>(36,12+21*i,99,12+21*i,rgb("#d4e2e4"))),
  ..range(5).map(i=>(202,12+21*i,265,12+21*i,rgb("#d4e2e4"))),
  ..range(4).map(i=>(36+21*i,12,36+21*i,96,rgb("#d4e2e4"))),
  ..range(4).map(i=>(202+21*i,12,202+21*i,96,rgb("#d4e2e4"))),
  (36,96,99,96,ink),(99,96,99,12,ink),(36,96,99,12),
  (202,96,265,96),(265,96,265,12),(202,96,202,12,warm),(202,12,265,12,warm)
),((36,96),(99,96),(99,12),(202,96),(265,96),(265,12)),((20,92,[$A$]),(105,92,[$B$]),(105,5,[$C$]),(186,92,[$A$]),(271,92,[$B$]),(271,5,[$C$]),(45,44,[$5$]),(62,98,[$3$]),(104,47,[$4$])))
#figcap("图 13B-1")[左图可直达，右图沿街走。右图两条走法的路程相同。]

左图 $A C=5$，三角形半周长为 $(3+4+5)/2=6$。右图中，从甲到丙，向东至少走 3，向北至少走 4。两条路线都恰好走 7。用新路程替换三条边的长度，半周长就成了 $(3+4+7)/2=7$。

在不许误差、只用一组线的情形，这个 7 还有一个用处。由三家共享可以得到甲、丙两家共享。只看至少带一比特的线，甲、丙之间必须有路相连。否则把能从甲走到的地点分在一边，其余分在另一边，切割秩只有 1，怎样做也得不到秩为 2 的共享号码。连通这两家的路线至少长 7。

反过来，甲乙、乙丙各用一条二值线。乙比较两条线的号码，只保留相同的那两项，三人就共享了一比特，恰好花 7。在左图中，同样的论证只能把费用夹在 5 与 7 之间。

第 13 章处理带误差的近似时，我们可不可以也这么改三个数？先弄清左图中的 6 是怎样定下来的。

#fresh()
#sub[只规定了两人之间的价格，怎么推出三人价格？]

有同学提出，干脆取最远两人的距离。无论共有多少家店，其中最远的两家总可以把共享号码拿去用。这样得到的确是一个下界。它也给每条线标出了正确的价格。可见只核对线长，还不足以选定一种算法。

让我们加上一项要求。每次把所有点投到一条直线上，取最左端到最右端的距离。不同方向可以给不同权重，但无论有几个点，权重都用同一套。最后把带权的读数相加。第 5 章的积分就是这种算法的一种，有限多个方向的加权和也是。先不指定权重。

#sub[在同一把尺子上读四次]

以三角形为例。某个方向上，三点的投影从小到大为 $a,b,c$。整个三角形的宽度是 $c-a$。三条边的影长相加，恰好有

$ (b-a)+(c-b)+(c-a)=2(c-a). $

把方向转过去，次序会变，这个等式却永远成立。对每个方向，分别把等式两边乘同一个权重，然后相加。倘若规定每条线的加权结果恰好等于它的欧氏长度，便有

$ 2 times "三人价格"=3+4+5. $

左边的 2 来自沿三角形走一圈时，每个方向上都走过同一段投影两次。权重还没算，答案已经定了。

对任意有限点集，先取凸包，宽度不变。第 5.5 节告诉我们，凸包的各条边也恰好有同样的两倍关系。因而只要这种算法确实能量准每一条线，它给出的共享价格就只能是凸包半周长。若凸包只是一段线，沿它走一次再返回，仍有同一个等式。整个论证没有说，花半周长就一定能做到。

#fresh()
#sub[能否预先选好十个方向，以后每条线都量得准？]

上页说“只要能量准”。下面试一试能不能真选出这样一张有限的权重表。用左图的两根坐标轴量水平和竖直的单位线段，两个权重都得是 1。右图把单位线段转过 $45 degree$，两段影长相加却成了 $sqrt(2)$。

#sketch(290,109,((24,77,111,77,gray),(24,77,24,2,gray),(24,77,94,77),(24,77,24,7,warm),(172,77,259,77,gray),(172,77,172,2,gray),(172,77,221.5,27.5),(172,77,221.5,77,warm),(221.5,77,221.5,27.5,warm)),((24,77),(172,77),(221.5,27.5)),((49,60,[$1$]),(6,30,[$1$]),(185,28,[$1$]),(230,42,[$sqrt(2)/2$]),(188,86,[$sqrt(2)/2$])))
#figcap("图 13B-2")[两根尺子都量得准自己的方向。换成斜线，读数之和就超过了线长。]

会不会多选几根尺子就好了？设尺子的方向角为 $t_1,...,t_k$，权重为 $a_1,...,a_k$。把单位线段转到角度 $u$，算出的长度是

$ F(u)=sum_(j=1)^k a_j abs(cos(u-t_j)). $

找一个与所有尺子都不垂直的方向 $u$。一共只有有限个方向要避开。向两侧各转一个很小的正角 $h$，让每个余弦都保持原来的正负号。对每个 $v=u-t_j$ 用和差公式，得

$ cos(v+h)+cos(v-h)=2 cos h cos v. $

左边两项同号，故先取绝对值再相加，与相加后再取绝对值一样。乘各自的权重并求和，得到

$ F(u+h)+F(u-h)=2 cos h dot F(u). $

若每个方向都量得准，三处的 $F$ 都是 1，便会得到 $2=2 cos h$。可是刚才可以把 $h$ 取得足够小，使 $0<h<pi/2$，这时 $cos h<1$。

所以不能事先固定有限个方向来对付平面上的一切线段。可是要是三家店已经给定，只需把这三条线量准呢？

#dsec("B",2,[一张只适用于指定地点的价目表])

三家店都在纸上时，再拿尺子量一量。投影的空隙只有两段，左边一段把最左边的人单独隔开，右边一段把最右边的人单独隔开。无论尺子怎么转，三个人总共只有三种隔法。既然如此，何不直接给每一刀标价？

把只隔开 $A,B,C$ 的三刀分别标为 $a,b,c$。一根 $A B$ 线只挨前两刀，应付 $a+b$。同理，三条线要求

$ a+b=3, quad b+c=4, quad c+a=5. $

想求 $a$，就把含它的两式相加，再减去不含它的那一式。得到 $2a=3+5-4=4$，所以 $a=2$，再代回便有 $b=1,c=3$。用下面这张表检查每一笔收费。表中每格已经写了价格，没挨刀就填 0。

#align(center,table(columns:5,stroke:none,inset:5pt,align:center,fill:(x,y)=>if y==0 {pale},
[共享者],[只隔开 $A$],[只隔开 $B$],[只隔开 $C$],[总价],
[$A B$],[2],[1],[0],[3],[$B C$],[0],[1],[3],[4],[$C A$],[2],[0],[3],[5],[$A B C$],[2],[1],[3],[6]))
#figcap("表 13B-1")[从前面三行反算各列的价钱。最后一行每刀都要付，合计为 6。]

现在换成沿街走。只把 $c+a=5$ 改成 $c+a=7$，重解一次，得到 $a=3,b=0,c=4$。这里出现的 0 有什么含义？即使不计隔开 $B$ 的那一刀，另外两刀也已够用。横坐标只将 $A$ 隔开，纵坐标只将 $C$ 隔开，已经能量准三条路。

把三条边长换成任意距离 $d(A,B),d(B,C),d(C,A)$，解法一样。例如

$ a=(d(A,B)+d(A,C)-d(B,C))/2. $

三角不等式恰好保证这个数非负。交换三个字母就得到另外两个非负价格。下一页就要用到这个条件。

#fresh()
#sub[每根线跨了哪几刀？每个号码跨了哪几刀？]

名单 $S$ 有限。把它分成非空的两组，不计左右次序，称作一刀。只要参与集合 $I$ 在两边都有人，我们就说 $I$ 跨过这一刀。用 $c$ 给刀编号，把跨刀记作 $χ_c (I)=1$，没有跨刀记作 $χ_c (I)=0$。

每一刀先给定一个非负数 $λ_c$。没选的刀可以给 0。按上页的办法，令

$ Δ_λ (I)=sum_c λ_c χ_c (I), quad d_λ (x,y)=Δ_λ ({x,y}). $

例如 $I$ 只有一人，没有哪一刀能把这一人分到两边，所以 $Δ_λ (I)=0$。若 $I$ 包含全部地点，每一刀都要算进去。

如果对任意两个不同地点，都能找到一把正价的刀把它们隔开，$d_λ$ 就是一种距离，称为*切割度量*。非负、对称、只在两点相同时等于零，都可以从定义读出。三角不等式也只须逐刀检查。若 $x,z$ 被隔开，夹在中间的 $y$ 总得与它们中的一个分居两侧。故

$ χ_c ({x,z})≤χ_c ({x,y})+χ_c ({y,z}). $

把两边乘 $λ_c$ 再相加就行。若让某刀的价格取负，乘过以后不等号会反向。譬如把上一页的 $a,b,c$ 改为 $-1,2,2$，虽然三条线长 $1,4,1$ 都是正数，但从乙绕经甲到丙只长 2，比乙丙间的 4 还短。

#sub[用这张表算一笔订单]
三家共享一个四值号码，甲乙另共享一个二值号码。沿用表 13B-1，按号码算是 $6 times 2+3 times 1=15$。若按刀算，隔开甲或乙各有 3 比特跨过，隔开丙只有 2 比特。结果是 $2 times 3+1 times 3+3 times 2=15$。这次也能像第 5 章那样交换求和次序。

#fresh()
#sub[为什么切割秩恰好能用上整张价目表？]

先只看一个 $d$ 值号码。若参与者分居两边，展平以后，左边写 $j$，右边也写 $j$，挑出这 $d$ 对行列就得到一个单位矩阵。其余位置全是 0，秩就是 $d$。若只在一边有人，另一边只有一项可选，秩就是 1。因此用 $r_c$ 表示第 $c$ 刀的切割秩时，

$ log_2 r_c (D_I (d))=χ_c (I) log_2 d. $

现在把独立号码乘起来。记参与者集合为 $I_j$，取值数为 $d_j$，乘积为 $Y$。张量积使每一刀的秩相乘。把刚才的等式逐个号码相加，再按刀收钱，便得到

$ sum_c λ_c log_2 r_c (Y)
 &=sum_c λ_c sum_j χ_c (I_j) log_2 d_j \
 &=sum_j Δ_λ (I_j) log_2 d_j. $

把右边记为 $w_λ (Y)$。如果 $Y$ 只由两人线组成，它就是按 $d_λ$ 算出的加权总长。对任意非零张量 $T$，左边的算法仍能用，记作 $C_λ (T)$。

#result("命题 13B.1　按刀计价")[独立共享号码的积满足 $C_λ (Y)=w_λ (Y)$。若 $X ≼ Y$ 且 $X$ 非零，则 $C_λ (X)≤C_λ (Y)$。]

第二句由于每一刀的切割秩都不会增加，且所有权重非负。第一句需要独立号码，第二句不需要。至于 $C_λ$ 是否满足谱泛函的直和规则，第 7.2 节的共线三点已给出否定的例子。

#note[别把两种“独立”混为一谈。这里一个号码可以取哪些值，不受别的号码限制。这没有说跨过第一刀的号码与跨过第二刀的号码毫不相干。一个号码完全可以同时跨过好几刀。]

#fresh()
#sub[平面上有无穷多个方向，怎样把它们归到有限把刀里？]

第 5 章的扫描也能做成一张有限的价目表。只为几个固定地点做表时，关键是看影子的先后在哪些角度发生变化。先在左图按水平投影，读出 $A,B,C$ 的次序。再把三点从下往上数，对照右图的数轴，看竖直投影时有哪些刀要重新计价。

#sketch(288,104,((12,85,107,85,gray),(12,20,12,87,gray),(21,25,21,85,gray),(61,65,61,85,gray),(91,45,91,85,gray),(21,85,61,85),(61,85,91,85,warm),(146,62,276,62,gray),(184,62,204,62),(204,62,224,62,warm)),((21,25),(61,65),(91,45),(184,62),(204,62),(224,62)),((13,9,[$A$]),(56,48,[$B$]),(88,28,[$C$]),(34,88,[$40$]),(70,88,[$30$]),(180,43,[$B$]),(200,43,[$C$]),(220,43,[$A$]),(186,70,[$20$]),(209,70,[$20$])))
#figcap("图 13B-3")[水平空隙长 40 和 30，依次隔开 $A,C$。竖直空隙都长 20，依次隔开 $B,A$。]

每一对地点，只有在投影方向与连线垂直时，影子才会相遇。把这些角度和 $0,pi$ 一起排好。每两个相邻角度之间，影子的次序固定，每个空隙也始终对应同一刀。

在这样的一段 $[a,b]$ 上，某个空隙左端的点为 $x$，右端为 $y$。令 $y-x=(p,q)$，则这段角度贡献给相应那一刀的价格是

$ 1/2 integral_a^b (p cos t+q sin t) dif t
= (p(sin b-sin a)+q(cos a-cos b))/2. $

式中的 $1/2$ 来自第 5.6 节。空隙长度非负，故这笔钱也非负。把同一刀在各段所得全加起来，便有 $λ_c$。投影恰好相遇的孤立角度不影响积分。用第 5.7 节算单个共享号码，立刻有 $Δ_λ (I)=Δ(I)$。添一个新地点，得重新检查角度和次序，所以这与第 13B.1 节的“不可能”并不矛盾。

#dsec("B",3,[同一批线长能给出几种共享价格])

#sub[街道上的最短路]

平面上取两点 $p=(x,y)$ 和 $p'=(x',y')$。只许沿水平或竖直方向走，最短路的长度是

$ d_1 (p,p')=abs(x-x')+abs(y-y'). $

因为两个方向上至少各走这么远，先水平后竖直又能做到。这叫*曼哈顿距离*。要给一批固定地点配上价目表，只须把不同横坐标从小到大排好，在相邻两数之间各切一刀，按间隔收费。纵坐标另做一次，两份表放在一起。若两刀恰好把人分成同样两组，可以把价格相加。

一对地点在横坐标上跨过的空隙合计为 $abs(x-x')$，在纵坐标上同理。对任意一组人 $I$，从最左到最右的空隙都要付钱，故

$ Δ_λ (I)=(x_"最大"-x_"最小")+(y_"最大"-y_"最小"). $

这就是包住他们的最小水平、竖直长方形的长加宽。可是第 13B.1 节用的是三角形的边。按曼哈顿距离量凸包各边，再除以 2，也总是这个答案吗？

沿着凸包边界走一圈。只算水平方向走过的总路程，等于各条边横坐标改变量的绝对值之和。按第 5.5 节的两条边界路线，它恰是左右跨度的两倍。竖直方向同样算一次。把两笔相加，就得到了用 $d_1$ 量出的凸包周长。除以 2，正是上式。

#note[三角形不必填满长方形。第 13B.1 节的三家店只占了长方形的三个角。现在把第四个角也加入共享，长加宽还是 7。若按原来的欧氏距离收费，则从 6 涨到了 7。]

#fresh()
#sub[树上的距离也能逐刀计价]

设想四家店沿着几条山路分布。路网连通，没有环路，因而任意两点之间恰有一条不重复经过顶点的路线。这样的图叫作*树*。每段路标上正长度，两点间的距离规定为这条唯一路线的总长。

请先只看图上的 $A,B,D$。用手遮住一段路，看这三家店还能不能互相走到。逐段检查，哪几段是必要的？

#sketch(286,107,((24,12,89,54),(24,95,89,54),(89,54,188,54),(188,54,253,12,gray),(188,54,253,95)),((24,12),(24,95),(89,54),(188,54),(253,12,gray),(253,95)),((7,5,[$A$]),(7,89,[$B$]),(82,34,[$U$]),(184,34,[$V$]),(260,5,[$C$]),(260,89,[$D$]),(55,14,[$2$]),(55,81,[$1$]),(135,36,[$3$]),(218,14,[$4$]),(218,81,[$2$])))
#figcap("图 13B-4")[按数字读路长。剪去灰边 $V C$ 仍连通，剪去任一青边就断开。]

这四段青边合计 $2+1+3+2=8$。也可以从两两距离核对。三家店相距 $3,6,7$，半和是 8。换成四家时要加上 $V C$，得到 12。这时若仍把六个距离相加除以 2，$U V$ 一段就要被计算四次再除以 2，已经多算了。

每条边都给出一刀。删掉它，树恰好分成两部分，价格取这条边的长度。若其中一侧没有列入名单的地点，就略去这一刀。两点被分开恰好说明它们之间的路线经过该边，所以这些刀正确给出了树上的距离。

一般地，$Δ_λ (I)$ 就等于连接 $I$ 中各点所需的那些树边的总长。同一条边即使被多条路线经过，给同一个共享号码也只收费一次。这里用的是指定的这棵树，不必把它画成平面上的直线距离。若路口 $U,V$ 也能参与局部操作，就沿这些必要的树边各铺一条二值线，让每个路口核对经过的号码。这时共享一比特恰能按这个价钱做成。

#fresh()
#sub[四人之间的六个距离都等于 1]

三人时，三个距离唯一确定了三把刀的价格。四人时有几把刀？单独隔开某一人有四种。两两分组时，只要替 $A$ 挑一个同伴，其余两人自然成一组，所以另有三种。七个未知数，线长只给出六个条件。先试着只用前四把刀。

每刀给 $1/2$。任意两人都被分开两次，恰好相距 1。四人共享一比特，四刀都跨过，得 2。接着只用后面三把刀试试。请先在下表中找出分开 $A,B$ 的两刀，再换一对人。

#align(center,table(columns:4,stroke:none,inset:6pt,align:center,fill:(x,y)=>if y==0 {pale},
[切法],[$A B$],[$A C$],[$A D$],
[$A B | C D$],[0],[1],[1],
[$A C | B D$],[1],[0],[1],
[$A D | B C$],[1],[1],[0]))
#figcap("表 13B-2")[1 表示分开。每一对人只有一次同组，另两次分开。]

比如 $B,D$ 这一对没有列在表上。同组的只有中间一行，故这一列应当填 $1,0,1$。每刀仍给 $1/2$，六个距离完全不动。四人共享一比特，却只得 $3/2$。这两个答案甚至都能拿来作精确限制的下界，因为两份表都满足命题 13B.1 的要求。

第一个答案还有个熟悉的来历。设有一个路口，四家店分别用长 $1/2$ 的小路连到路口。这棵树正好给出第一份表。第二份表却不能由同一棵树上三条边给出。剪掉两条树边至多分成三块，而任选两种不同的两两分组，按两次分组的结果区分，四个人各不相同。

#note[这里没有四个两两距离为 1 的欧氏平面点。固定最先两点，另两点若在平面上，只能是线段两侧的两个正三角形顶点。它们相距 $sqrt(3)$。]

#fresh()
#sub[刚才的两个答案相差多少才到头？]

要扩大四人共享的价格，看来可以多用单独隔开一人的刀。怎样证明无论把七把刀混在一起用，都不可能超过 2？先不追究每一把刀多少钱。

设四把单人刀的价格合计为 $u$，三把两两分组刀的价格合计为 $v$。四人共享的价格就是 $u+v$。我们还知道六个线长合计为 6。把一张写有全部六对地点的表拿在手里，问一把刀会在哪几对上收费。

+ 单独隔开一人时，这个人和另三人各付一次，合计三次。
+ 两两分组时，左边有两人，右边也有两人，合计收费四次。

按刀算六条线的总价，便有 $3u+4v=6$。由于两种价格都非负，

$ 3(u+v)≤6≤4(u+v), quad 3/2≤u+v≤2. $

上页的两份表分别取到了两个端点。中间每个数也都能取到吗？给第一份表的价格全乘 $t$，第二份的价格全乘 $1-t$，其中 $0≤t≤1$，再把七刀合用。每一对的距离都是

$ t times 1+(1-t)times 1=1, $

而四人价格等于 $2t+3/2 dot (1-t)=3/2+t/2$。例如要得到 $1.8$，取 $t=0.6$ 就行。

#result("结论 13B.2　两人和四人")[对四点两两相距 1 的度量，非负切割表示给四人共享一比特算出的价格恰好取遍 $[3/2,2]$。因此只说“按这些距离收费”，还没有指定多人的共享价格。]

这个区间说的是七把刀所能给出的数。若允许使用上页那个路口，以它为中心接四条线、核对号码，恰好花 2。第一份表按树边切开，把路口也算进去，仍给出下界 2。若不许中转，那个花 2 的方案就不能照搬。

#dsec("B",4,[切割能保住多少双误差下界])

现在回到第 13 章的算术条件。先把所有要用的地点，包括中转点，都列在同一张有限名单上，给定同一套切割价格。假定至少有两个地点。固定独立共享号码的积 $Y$，近似表 $Z$ 满足

$ Y=Z+G+L, quad Z_i in 2^(-b) ZZ, quad G_i in 2^q ZZ, $
$ b≥0, quad q≥1, quad norm(L)_F≤ε norm(Y)_F. $

这里 $b,q$ 为整数，$0≤ε<1$。切割秩是整数，哪怕少 1 也有可能改变结论。我们真正要加起来的却是它的对数。一个秩从一百万降到五十万，取了二进制对数只差 1。能否让每一刀都只损失常数个比特？

把第 10.10 节的公共因子单独记下来。以下假定它为正。

$ γ=(1-ε^2) (q-log_2 (1+ε/sqrt(1-ε^2)))/(q+b), $
$ η=-log_2 γ. $

因为 $γ≤1$，所以 $η≥0$。第 10.10 节的结论是 $r_c (Z)≥γ r_c (Y)$。这也保证了 $Z$ 非零。逐刀取对数，便有

$ log_2 r_c (Z) ≥ log_2 r_c (Y)-η. $

把两边乘各自的价格再相加。令 $Λ=sum_c λ_c$，即全体地点共享一比特的价格。由命题 13B.1，

#result("推论 13B.3　切割下界")[$ C_λ (Z)≥w_λ (Y)-Λ η. $
若 $Z$ 由一组两人线经局部线性映射得到，这组线按 $d_λ$ 算出的加权总长至少是右边的数。]

最后一句只用了 $C_λ$ 在限制下不增加。到这里，用到的算术估计完全由第 10 章给出。

#fresh()
#sub[同一个例子，按两份价目表分别算一次]

让上节的四个人共享 100 比特。取 $b=q=4$，普通误差容许到 $ε=1/4$。式子里的对数前面有减号。想给 $γ$ 找下界，就要给对数找上界。试试能否只用分数的平方来比较。

$ ε/sqrt(1-ε^2)=1/sqrt(15)<1/3, $
$ log_2 (1+1/sqrt(15))<log_2 (4/3)<1/2. $

最后一步因为 $(4/3)^2=16/9<2$。于是

$ γ>15/16 dot (4-1/2)/8=105/256>1/4. $

每一刀的对数损失 $η$ 都小于 2。若只准在四家店之间铺线，一组线经过局部操作要达到上述精度，费用至少是多少？

用四把单人刀，$Λ=2$，每个共享比特值 2。代入推论得到费用严格大于 $200-4=196$。换成三把两两分组的刀，$Λ=3/2$，只能保证严格大于 $150-3=147$。价目表变了，这里的线长没有变，因而可以选较强的第一个结论。

#sub[一个固定的损失能不能摊掉？]

把 100 换成 $n$。在刚才的同一精度下，一组线的总费用 $W_n>2n-4$。所以 $liminf W_n/n≥2$。这里 $ε$ 没有趋于零，$b/q$ 也一直等于 1。为什么还能保住每份的下界？

逐刀估计只要求各刀上的秩保留一个固定的正比例。取对数后，一次就能把每刀的损失合计为常数。但到目前为止，只对同一组线的各刀容量作了加法。假如允许把几组线各自算出的表相加，这一步就得另想办法。

#fresh()
#sub[两张互补的采购单]

准备两种方案。一种多买甲乙之间的容量，另一种多买乙丙之间的容量。若两张报价单上的对应数量只差一比特，真的要因为最大值出现在不同行，就把整份估计放弃吗？

先把甲、乙、丙放在数轴的 $0,1,2$ 处。用两把单价为 1 的刀，分别隔开甲和丙。想让三人共享 $n$ 比特。下表的两列是每组原料跨过两刀的比特数，各由相邻两人线供应。先看每一行的总价，再把每列较大的数相加。

#align(center,table(columns:4,stroke:none,inset:5pt,align:center,fill:(x,y)=>if y==0 {pale},
[方案],[隔开甲],[隔开丙],[费用],
[第一组],[$n$],[$n-1$],[$2n-1$],
[第二组],[$n-1$],[$n$],[$2n-1$],
[逐列最大],[$n$],[$n$],[$2n$]))
#figcap("表 13B-3")[第一组和第二组互有长短。把逐列最大误作某一组的费用，恰好多算了 1。]

能不能把多算的这 1 扣掉？设有 $m$ 组方案，第 $j$ 组各线跨过第 $c$ 刀的总比特数为 $a_(c j)$。每组各自产生一张表 $T_j$，再令 $Z=sum_j T_j$。即使有些表恰好为零，也有

$ r_c (Z)≤sum_j r_c (T_j)≤sum_j 2^(a_(c j))
≤ m dot 2^(max_j a_(c j)). $

第一步是矩阵的秩的次可加性，第二步用限制单调性。推论 13B.3 的条件仍然保留，故 $Z$ 非零。取对数，按刀加权就有

$ w_λ (Y)-Λ η≤ C_λ (Z)≤Λ log_2 m+sum_c λ_c max_j a_(c j). $

最后一项按表里最后一行的算法计算。它先固定一把刀，再选择方案。我们要的是先固定一个方案，再把所有刀的费用加起来。

#fresh()
#sub[多算的部分，能否预先给个上界？]

各组都只用两人线，按 $d_λ$ 收费。选费用最高的一组，编号为 $k$。记它的费用为 $M$，把多算的部分记成 $E$。在求和号里加上又减去 $a_(c k)$ 就有

$ M=sum_c λ_c a_(c k), quad
E=sum_c λ_c (max_j a_(c j)-a_(c k)). $

每个括号都非负。上页末式的最后一项现在等于 $M+E$。如果每把刀上，各组的跨刀容量相差至多 $r$ 比特，就有 $0≤E≤Λ r$。代回，得

#result("推论 13B.4　各组跨刀容量相近时")[$ M≥w_λ (Y)-Λ(η+log_2 m+r). $]

表 13B-3 给出 $r=1$，粗估会扣掉 $Λ r=2$，实际只须扣 $E=1$。这个例子用来比较两种估计，并没有许诺那两张采购单就能完成任务。

现在让第 $n$ 回的目标是 $Y^(tensor n)$。固定名单和刀价。由于 $w_λ (Y^(tensor n))=n w_λ (Y)$，若对所有 $n$ 都有 $γ_n≥γ_0>0$，$log_2 m_n=o(n)$，又有 $r_n=o(n)$，那么 $η_n≤-log_2 γ_0$。把推论除以 $n$，右边三笔扣除额都趋于零，再取下极限，便得

$ liminf_(n→∞) M_n/n≥w_λ (Y). $

只知道各组的总价一样够不够？把表中两行换成 $(n,0)$ 和 $(0,n)$，每行都收 $n$，逐列最大却收 $2n$。这时 $E=n$，平均每份仍多出 1。

第 13.6 节的欧氏结果没有要求各组在每一刀上买得差不多。它对误差的渐近条件更严，却能处理这里最后一种困难。若想在别的距离下利用它，可以先把问题画到欧氏平面上，再检查哪一步可能把线画长了。

#dsec("B",5,[把问题移到欧氏平面])

回到三家店。沿街送货，三边长为 $3,4,7$。假如有人给了若干组方案，其中还请了几家店中转，我们想用第 13.6 节估计最贵那一组平均每份的费用。最省事的办法是照原样画张地图，把街道距离一律换成直线距离。每段都只会变短，这样得到的渐近下界是 6，原先的费用当然也受这个下界约束。

能保住 7 吗？先把注意力放在最远的两家店上。甲到丙，向东走了 3，向北走了 4。把向东和向北的路程都画在同一条数轴上，正好可以相加。试把 $(x,y)$ 送到 $x+y$。

#sketch(312,61,((27,28,285,28,gray),(40,28,139,28),(139,28,271,28,warm)),((40,28),(139,28),(271,28)),((29,6,[$A$]),(131,6,[$B$]),(265,6,[$C$]),(36,35,[$0$]),(135,35,[$3$]),(267,35,[$7$])))
#figcap("图 13B-5")[把乙放在甲丙之间。三家店的距离都没有改变。]

其他店会不会因此离得更远？两家店横、纵坐标的差分别为 $u,v$，数轴上的距离是 $abs(u+v)≤abs(u)+abs(v)$。无论往哪里增设中转站，都不会使任何一段变长。数轴上三点的凸包是长为 7 的线段，下界也就提高到了 7。

这就是本节所需的*不增距映射*。给定一种距离 $d$，给所有可用的地点各选一个平面位置 $f(x)$，要求

$ norm(f(x)-f(y))_2≤d(x,y). $

这里 $norm(dot)_2$ 表示欧氏长度。每条线的比特数不变，故每组方案的总费用都不增。这里允许把原来很远的两家店画得很近，因为准备估的是原费用的下界。不过，新图上可能有两家店画在同一点。两家的账能合在一起算吗？

#fresh()
#sub[两家店画在同一点，怎样处理下标？]

取单位正方形的四个角。上页的办法把 $(1,0)$ 与 $(0,1)$ 都画在数轴的 1 处。原先两家店各收一个二值下标，现在一家店收两个，合并写成 $00,01,10,11$ 四种。所有格子只是重新编排过，数值没有改动。

若两家原先共享同一个二值号码，目标中只有 $00$ 和 $11$ 两种。把 $01,10$ 两行删掉，留下的两行重新标作 $0,1$。对近似表与两张修正表也删去相同的行。目标的平方和一项也没少，普通误差的平方和却可能减小。两个格点条件逐格成立，留下的格子仍满足它们。

一般地，把同一点上各家的操作作张量积，就能在当地一起完成。两端都落在当地的线只提供一个固定向量，可以由当地的线性映射送 $1$ 到这个向量。对每个共享号码分别删掉上述不可能的组合，所得目标就是在新地点共享原来的号码。若只剩一个地点参与，保留一个全 1 向量，费用为零。对 $n$ 份目标逐份做即可。删行也是局部线性映射，先把各组的表相加再删行，与逐组删完再加，结果相同。

#result("推论 13B.5　不增距映射给出的下界")[设 $Y$ 由参与集合 $I_j$ 上的独立 $d_j$ 值号码组成。沿用第 13.5 节的格点条件和第 13.6 节的多组方案，按距离 $d$ 计算最大费用 $M_n$。若
$ b_n/q_n→0, quad ε_n→0, quad log_2 m_n=o(n), $
则对每个固定的不增距映射 $f$ 到欧氏平面，都有
$ liminf_(n→∞) M_n/n ≥ sum_j Δ(f(I_j)) log_2 d_j. $]

事实上，把第 13.6 节用于刚刚得到的新问题，新费用至多是原费用，就得到了这个不等式。若所有输出点合而为一，右边为零，直接成立。

#fresh()
#sub[只画出收货的店，行不行？]

三家店 $A,B,C$ 各有一条长 1 的路通到同一个路口 $O$，相互间都要经过路口。若只看三家店，可以在纸上画一个边长为 2 的正三角形。可是要是允许在路口中转，路口画在哪里？

#sketch(306,111,((72,59,72,14),(72,59,33,82),(72,59,111,82),(187,90,283,90),(187,90,235,6),(283,90,235,6),(211,48,235,90,warm)),((72,59),(72,14),(33,82),(111,82),(187,90),(283,90),(235,6),(211,48,warm),(235,90,warm)),((78,50,[$O$]),(80,3,[$C$]),(20,78,[$A$]),(115,78,[$B$]),(170,83,[$A$]),(288,83,[$B$]),(242,1,[$C$]),(195,36,[$V$]),(231,97,[$U$])))
#figcap("图 13B-6")[左图每条支路长 1。右图 $U,V$ 分别是 $A B,A C$ 的中点。]

路口到 $A,B$ 的图上距离都不能超过 1。两段相加至多是 2，而 $A B$ 就长 2。欧氏三角不等式必须取等，路口只好放在 $U$。同样，它也得放在 $V$。两点不同，这张图无法补全。因而从这张图读出的 3，尚不能用推论 13B.5 作允许中转时的下界。

画在数轴上却总能补全。若已经为有限个收货点 $i$ 选好了不增距的实数坐标 $a_i$，新地点 $x$ 必须满足 $f(x)≤a_i+d(i,x)$。索性取这些上界中最小的一个，

$ f(x)=min_i {a_i+d(i,x)}. $

当 $x$ 是收货点时，每一项都至少为 $a_x$，取 $i=x$ 正好相等。又因 $d(i,x)≤d(i,y)+d(y,x)$，两边加 $a_i$ 再取最小就得 $f(x)≤f(y)+d(y,x)$。交换 $x,y$ 即得所需。

#fresh()
#sub[把画法挑到最好，能得到多少？]

若全体只共享一个比特，数轴给出的最强下界就是直径。任意画法的左右两端，总来自原来的一对点，间距不超过直径。反过来，挑一对相距最远的点 $p,q$，把每个地点 $x$ 画到 $d(p,x)$。由三角不等式，

$ abs(d(p,x)-d(p,y))≤d(x,y). $

这一次，$p,q$ 在数轴上恰好隔了一个直径。无论增加多少辅助地点都适用。

#sub[改画在平面上]

把四家店放在 $(1,0),(0,1),(-1,0),(0,-1)$，沿街道计费。每对都相距 2。全体共享一比特，数轴只能给出 2。照原坐标画在欧氏平面上，四边都长 $sqrt(2)$，得到 $2sqrt(2)$。若只准这四个地点，甚至可以把前三家画成边长为 2 的正三角形，第四家与第一家重合，于是得到 3。

第 13B.3 节按横、纵坐标切开，读出的是 $2+2=4$。换张更好的平面图，能不能也读出 4？

任一方向上的投影宽度都不超过图上最远两点的距离，因而不超过 2。由第 5 章的投影公式，任一张许可的图都有

$ Δ≤1/2 integral_0^pi 2 dif t=pi<4. $

所以单靠改画法达不到 4。这里估计的是推论右边能有多大。原问题的实际费用可能还要高。

有多个共享号码时，每一张完整的图都给出一个下界，可以取这些下界的上确界。若给不同号码分别挑最有利的图再相加，同一条原料线也许会被重复计算。下一步要问，能否干脆在街道距离下建立一整套谱泛函？

#dsec("B",6,[哪一种平面范数能支持谱系统？])

第 6.8 节在每个有限地点集上选了一个普通谱泛函 $H$。删去没有参与的地点，读数不变。每根二值线的读数恰好等于两端的距离。这里讨论的是复数上的这种相容系统。第 6.6 节已经看到，把切割秩取带权几何平均，直和规则就可能不成立。能不能另挑一套谱点？

先在街道上走一趟。由 $A$ 到 $C$，沿正方形的边走到一半，可能走到了哪儿？请在图上分别按两种次序走。

#sketch(286,94,((37,77,104,77),(104,77,104,10),(37,77,37,10,gray),(37,10,104,10,gray),(180,77,247,77,gray),(247,77,247,10,gray),(180,77,180,10,warm),(180,10,247,10,warm)),((37,77),(104,77),(104,10),(37,10),(180,77),(247,77),(247,10),(180,10)),((21,69,[$A$]),(110,69,[$B$]),(110,2,[$C$]),(21,2,[$D$]),(164,69,[$A$]),(253,69,[$B$]),(253,2,[$C$]),(164,2,[$D$])))
#figcap("图 13B-7")[四条边都长 1。先向东，走一半到 $B$。先向北，走一半到 $D$。]

两人都走了 1，还各剩 1，走的都是最短路。在这个距离下，$B,D$ 都是 $A,C$ 的中点。要把这个现象同张量联系起来，需要下面的文献结果。

#note[*引用　文献 [1] 命题 3.3、定理 3.4*　有上述谱系统的空间，可以保距地放进一个完备且任意两点都能用最短路连接的谱空间。在后一个空间中，若 $m$ 是 $x,y$ 间一条最短路的中点，则对任一点 $z$，
$ d(z,m)^2≤(d(z,x)^2+d(z,y)^2)/2-d(x,y)^2/4. $]

这个式子叫作*中点平方不等式*。在欧氏平面，等号就是三角形的中线长公式。这里要紧的是减号。当 $z$ 也是一个中点时，右端还剩多少？

#fresh()
#sub[四条边与两条对角线]

把刚才的四个点放进引文中的大空间。先由 $A$ 走最短路到 $B$，再走最短路到 $C$。路程为 $1+1=2$，正好是 $A,C$ 的距离。所以拼成的路也是最短路，$B$ 确实是它的中点。取 $z=D$ 就得

$ 4=d(D,B)^2≤(1^2+1^2)/2-2^2/4=0. $

可见只这四个地点就办不到。无论怎样挑谱点，都无法同时读出六个街道距离。这没有推翻第 13B.4 节的估计。那里只把若干个已经成立的秩不等式相加。

若只差一点，能否改动六个距离来补救？改过以后 $B$ 未必仍是中点。另取 $A,C$ 间最短路的中点 $m$，先绕经 $m$ 估计另一条对角线。逐步算得

$ d(B,D)^2 &≤(d(B,m)+d(D,m))^2 \
&≤2d(B,m)^2+2d(D,m)^2. $

第二步用的是 $(r-s)^2≥0$。分别取 $z=B,D$ 用中点平方不等式，两次都要减掉 $d(A,C)^2/4$。整理得到

#result("必要条件　四点不等式")[$ d(A,C)^2+d(B,D)^2 ≤ d(A,B)^2+d(B,C)^2
+ d(C,D)^2+d(D,A)^2. $]

设新距离不缩短原距离，至多放大到原来的 $k$ 倍。左边至少是 8，右边至多是 $4k^2$，所以 $k≥sqrt(2)$。这个数能取到。把欧氏距离乘 $sqrt(2)$，对任意坐标差 $u,v$ 都有

$ abs(u)+abs(v)≤sqrt(2) sqrt(u^2+v^2)≤sqrt(2)(abs(u)+abs(v)). $

于是连整个街道平面也能控制在这个倍数以内。若用这张图估原费用，要记得把图上的下界除以 $sqrt(2)$。

#fresh()
#sub[怎样把四个点选得更有用？]

一张街道图办不到，其他平面距离呢？先限于以下情形。用 $N(x)$ 表示向量 $x$ 的长度，要求长度非负，只有零向量长为零，并且

$ N(t x)=abs(t)N(x), quad N(x+y)≤N(x)+N(y) $

对所有实数 $t$ 和向量 $x,y$ 成立。这样的 $N$ 叫作*范数*，两点 $x,y$ 的距离定为 $N(x-y)$。欧氏长度和街道长度都满足这些条件。

若整个平面有相容的谱系统，每个四边形都得通过上页的检验。试画一个邻边为 $x,y$ 的平行四边形。它的两条对角线向量是 $x+y$ 和 $x-y$，于是

$ N(x+y)^2+N(x-y)^2 ≤ 2N(x)^2+2N(y)^2. quad (1) $

这正是街道距离不通过的那一关。现在让原来的两条对角线做新图形的邻边。新对角线是哪些向量？

$ (x+y)+(x-y)=2x, quad (x+y)-(x-y)=2y. $

将这两个新邻边代入 (1)，再用长度的伸缩规则，就有

$ 4N(x)^2+4N(y)^2≤2N(x+y)^2+2N(x-y)^2. $

除以 2，正好得到 (1) 的反向。故有必要条件

#result("平行四边形恒等式")[$ N(x+y)^2+N(x-y)^2=2N(x)^2+2N(y)^2. $]

即使图形退化，四点不等式也允许点重合，所以等式对所有向量都成立。接下来想反过来走。若知道这个恒等式，能否找到一套坐标，让 $N$ 成为普通的欧氏长度？

#fresh()
#sub[只知道长度，怎样找出交叉项？]

先在欧氏平面把 $norm(x+y)^2$ 与 $norm(x-y)^2$ 展开再相减，得到四倍的内积。现在给定满足上页恒等式的 $N$，记 $Q(x)=N(x)^2$。仿照这个计算，试取

$ B(x,y)=(Q(x+y)-Q(x-y))/4. $

由 $Q(-u)=Q(u)$ 知 $B(x,y)=B(y,x)$。又 $B(x,x)=Q(x)$。最难的是，原先只给了长度，怎么知道 $B$ 对每个变量都能拆开加法？

平行四边形恒等式能把相差正负一个向量的两项加在一起。于是给 $x$ 分别添上 $z,-z$，把 $Q$ 的各项重排成两对。第一行用 $x+y$，第二行用 $x-y$。

$ Q(x+y+z)+Q(x+y-z)&=2Q(x+y)+2Q(z), \
Q(x-y+z)+Q(x-y-z)&=2Q(x-y)+2Q(z). $

两行相减再除以 4，得到

$ B(x+z,y)+B(x-z,y)=2B(x,y). $

先取 $z=x$，用 $B(0,y)=0$ 得 $B(2x,y)=2B(x,y)$。再把 $x+z,x-z$ 分别指定为 $u,v$，此时 $2x=u+v$，所以

$ B(u,y)+B(v,y)=2B(x,y)=B(u+v,y). $

反复相加得整数倍。把 $u$ 写成 $n$ 个 $u/n$ 相加，又得到有理数倍。至于实数 $t$，取有理数 $r$ 趋向 $t$。由三角不等式，

$ abs(N(t u±y)-N(r u±y))≤abs(t-r)N(u). $

两种符号的长度都收敛，平方、作差后仍收敛。所以从 $B(r u,y)=r B(u,y)$ 得到 $B(t u,y)=t B(u,y)$。由对称性，第二个变量也满足同样的规则。

#fresh()
#sub[配一次方，换一张图]

取坐标向量 $e_1,e_2$，记 $a=B(e_1,e_1)$，$b=B(e_1,e_2)$，$c=B(e_2,e_2)$。把 $B(x e_1+y e_2,x e_1+y e_2)$ 拆开，得到

$ N((x,y))^2 &= a x^2+2b x y+c y^2 \
&=(sqrt(a)x+b y/sqrt(a))^2+(c-b^2/a)y^2. $

$a$ 是 $e_1$ 的长度平方，故为正。令 $x=-b/a,y=1$，第一项消去，左边仍为正，所以 $c-b^2/a>0$。取

$ F(x,y)=(sqrt(a)x+b y/sqrt(a),sqrt(c-b^2/a)y). $

由第二个坐标可还原 $y$，再由第一个还原 $x$。所以新图覆盖整个欧氏平面。又因 $F$ 保持加法，两点映过去后的欧氏距离正好是原来的 $N$ 距离。

#result("结论 13B.6　平面范数的判别")[实平面按范数 $N$ 量距离，存在第 6.8 节意义下的相容普通谱系统，当且仅当 $N$ 满足平行四边形恒等式。]

必要性已经证明。反过来，在新图上取第 6.8 节的整平面系统，给原图的每个张量读出它在新图上的值。下标只改地点名，所有谱规则和相容性都保留，二值线也读出了正确的距离。这就证明了充分性。

用逆映射又能把任意原图系统送回新图。两边系统一一对应，取上确界所得的 $P$ 相等。直线段在 $F$ 下仍是直线段，凸包的各条边在新图上恰好按 $N$ 计长。所以按 $N$ 算出的凸包半周长，正是新图的欧氏半周长。把第 13.2 节用于新图，格子和误差都不变。若仍有 $θ>0$，用上述对应把目标、近似表和两笔修正的谱值都换回来，就得到了这类距离下的有限次双误差结论。

#fresh()
#sub[换了距离，先查哪一条？]

例如约定按 $N((x,y))=sqrt((x+y)^2+4y^2)$ 计费。先试着改坐标。取 $F(x,y)=(x+y,2y)$，再平移到任何地方都行。原图的 $(0,0),(1,0),(0,1)$ 变成 $(0,0),(1,0),(1,2)$，边长为 $1,2,sqrt(5)$。三人共享一比特，谱值就是 $(3+sqrt(5))/2$。整张图都能这样换，辅助地点也包括在内。

若只把所有距离乘 $t>0$，还可把所有谱泛函的读数乘 $t$。这只改了每个谱点前的尺度。除以 $t$ 就能退回，所以两个系统集合一一对应，$P$ 也乘 $t$。这里并未假定一个固定系统在地点伸缩时总是成比例地变化。比如距离改用厘米表示，原来用米计的 $w,P,K_L,K_G,Δ(S)$ 全部乘 100，而 $θ,α,β$ 不变。第 13.2 节不等式的两边就同时乘 100。

#v(9pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s13B.1",[13B.1–13B.3 半周长与按刀计价])[在宽度加权法中，量准每条线就确定了凸包半周长。改用有限名单和非负切割价格，两两距离可能容许不同的多人价格。]

#scope("书内证明","s13B.4",[13B.4–13B.5 两种下界])[用第 10.10 节估计切割损失，列出多组方案要多扣的一项。用第 13.6 节证明不增距映射下的费用下界，检查了辅助地点和地点重合。]

#scope("引用","s13B.6",[13B.6 谱空间的延拓与中点平方不等式])[文献 [1] 命题 3.3、定理 3.4，几何证明见文献 [2] 命题 3.3、推论 3.4、定理 4.3 及引理 4.4。这里未证明谱空间的曲率定理。]

#scope("书内证明","s13B.6",[13B.6 平面范数的判别])[用上述结果和第 6.8 节证明充要条件。街道距离不容许这样的谱系统，这一反例没有否定用其他方法估计线网费用的可能。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill("13B",1,false)[三人间的距离 $A B,B C,C A$ 依次为 $5,7,8$。算出三把单人刀的价格。三人共享一个八值号码，乙丙另共享一个四值号码。按刀和按号码各算一次。]

#drill("13B",2,false)[图 13B-4 中，$A,C,D$ 共享一个二值号码，$B,D$ 共享一个四值号码。哪几条路要为两个号码都收费？合计多少？]

#sub[概念辨析]

#drill("13B",3,false)[三个点可以放成边长为 2 的正三角形。若给它们增设一个距三点都为 1 的路口，仅凭中点平方不等式，能像图 13B-7 那样排除相容的普通谱系统吗？只检查给定四点中已有的中点。]

#drill("13B",4,false)[四点间的六个距离都是 1。一位同学将四把单人刀都标价 $1/2$，断言任何参与集合的价格都比用三把两两分组刀标价 $1/2$ 时高。分别检查有两人、三人和四人参与的情况。]

#sub[方法选择]

#drill("13B",5,false)[三家店在数轴的 $0,1,2$。两组跨刀容量分别为 $(n,n-3)$ 和 $(n-1,n)$，$n≥3$。计算 $M,E$。若目标是三家共享 $n$ 比特，推论 13B.4 的推导能否在 $η=0$ 时排除这两组相加？]

#drill("13B",6,false)[取街道距离，四店在 $(0,0),(2,1),(3,4),(2,3)$。四店共享一比特，第二、三家另共享两比特。用第 13B.5 节的方法给出每份 15 的渐近下界，并用一组线精确达到。可用任意街道路口中转。]

#drill("13B",7,false)[按 $N((x,y))=sqrt(4x^2+4x y+5y^2)$ 收费。找一个保距的线性映射到欧氏平面，求原图单位正方形四角共享一比特的谱值。]

#sub[独立证明]

#drill("13B",8,false)[五人两两距离都等于 1。求所有非负切割表示对五人共享一比特给出的价格范围。两端都须构造出来。]

#drill("13B",9,false)[对 $p≥1$，已知 $N_p ((x,y))=(abs(x)^p+abs(y)^p)^(1/p)$ 是范数。证明只有 $p=2$ 时能在整个平面上配备相容的普通谱系统。]

#go("13B")

#deep("C",[几何下界何时能够达到])

有三家在边长为 1 的正三角形的三个顶点。现在请你拟一份报价单，让他们共享一个二值号码。只计线的费用，各地的局部线性运算免费。下面三份报价，哪一份能交货？

#tab3(3,[方案],[照什么算],[报价],[甲案],[凸包半周长],[$3/2$],[乙案],[沿三角形的两条边各放一比特],[$2$],[丙案],[另设一个地点，分别连到三个顶点],[$sqrt(3)$])
#figcap("表 13C-1")[丙案把新地点设在三角形中心。三条线各长 $1/sqrt(3)$，每条一比特。]

乙案可以。让两条边的公共顶点检查两个号码是否相等，保留相等的项就行。丙案也可以。中心见到三个号码，全相同就输出数 1，其余情形都输出 0。三家各自照抄收到的号码。

例如丙案的三条线各有 0 和 1 两个取值。原来有八种组合。若中心给组合 $(i,j,k)$ 的系数记作 $c_(i j k)$，那么三处合起来得到

$ sum_(i,j,k) c_(i j k) e_i tensor e_j tensor e_k=e_0 tensor e_0 tensor e_0+e_1 tensor e_1 tensor e_1. $

甲案只报了一个熟悉的下界。可是请你照单去买线，单上并没有写线从哪儿接到哪儿。能把它补全吗？

#sub[先把要取的等号写准]

设原料 $U$ 是若干独立的两人线，费用合计为 $W$。由各地的线性映射把它变成目标 $Y$。若 $Y$ 由若干独立共享号码组成，则

$ w(Y)=C(Y)≤C(U)=W. $

两端的等号由第 5.7 节给出，中间用到了切割秩不能增加。现在要问的是，能不能真的从某个 $U$ 得到 $Y$，同时又有 $W=w(Y)$？

#fresh()
#sub[三个等号，三份不同的工作]

先只做一组线。地点不同才要付线长费用。同一处的运算可以合并成一次。允许增设有限多个辅助地点，每处把当地所有输入一起作线性变换。辅助地点没有要交付的号码，输出是一个数。线条在纸上相交，若没设地点，就不交换号码。

譬如，一根线两端都在辅助地点，也要照价付费。取值数为 1 的线只有一种状态，可以删掉。以下的 $log$ 都以 2 为底。线有 $d$ 个取值，容量就是 $log d$ 比特，费用等于容量乘上两端的欧氏距离。若两家同时用一根二值线和一根三值线，合起来等同于一根六值线，费用也一样。

#sub[一　给定的表有多贵]

按第 6.8 节，在复数上用整平面谱系统衡量，独立共享号码的读数正好是 $P(Y)=w(Y)$。这说的是目标的性质。即使还没指定原料，也可以问这道题。这里沿用该节引用的存在性和定价定理。

#sub[二　给定的线能不能做成]

从两人线出发，还得写出各地的映射。哪怕原料和目标的读数相同，映射也未必存在。我们将证明，表 13C-1 的甲案无论增设多少个辅助地点都做不成。甚至把二值改成四值、九值，也做不到相应的半周长报价。

#sub[三　平均每份能否接近报价]

做一份达不到，做 $n$ 份也总差一点，平均到每份却可能只差任意小的一点。譬如总费用若是 $1.5n+sqrt(n)$，每份就只多 $1/sqrt(n)$。这是一个说明极限的假设数字。真正的三角形构造见第 20 章。

#note[先想一个容易些的变形。把一个顶点移到另两个顶点之间，沿两小段各买一根线。此时每一份都能按几何下界交货。这个办法可以同时应付好几种订货要求吗？]

#dsec("C",2,[沿一条直线配线])

沿公路依次有 $A,B,C,D$ 四家，位置分别是 $0,2,5,9$。有三种互相独立的号码。先看图中每一行的实心点，只有这些地点需要收到这一行的号码。再看三条橙色竖线，每条线上要通过哪些号码？

#sketch(300,116,(
 (65,20,272,20,gray),(65,47,272,47,gray),(65,74,272,74,gray),(65,101,272,101,gray),
 (88,12,88,110,warm),(145.5,12,145.5,110,warm),(226,12,226,110,warm),
 (65,47,272,47),(111,74,180,74),(111,101,272,101)),
 ((65,20,ink),(111,20,ink),(180,20,ink),(272,20,ink),
  (65,47,sea),(180,47,sea),(272,47,sea),(111,74,sea),(180,74,sea),(111,101,sea),(272,101,sea)),
 ((51,0,[$A(0)$]),(97,0,[$B(2)$]),(166,0,[$C(5)$]),(258,0,[$D(9)$]),
 (4,40,[$i$　三值]),(4,67,[$j$　二值]),(4,94,[$k$　五值])))
#figcap("图 13C-1")[第一段只需 $i$，第二段同时用到 $i,j,k$，第三段用到 $i,k$。青线标出接通范围。]

例如 $B$ 不订 $i$，可是在 $B$ 两侧都有人要它。$B$ 自己用不上这个号码，也得让它通过。于是三个路段要准备的取值数依次为

$ 3, quad 3 times 2 times 5=30, quad 3 times 5=15. $

买一根三十值线会不会很贵？三个独立读数合成一个三元组以后，取值数相乘，容量却相加。例如第二段的容量为

$ log 30=log 3+log 2+log 5. $

先按路段计算费用，再按号码计算，得到

$ 2 log 3+3 log 30+4 log 15 \
=9 log 3+3 log 2+7 log 5. $

为什么恰好是 $w(Y)$？第一种号码最远的两家相距 9，第二种相距 3，第三种相距 7。对共线点，凸包半周长就等于最远两点的距离。

#fresh()
#sub[接线以后，沿路各家还要做什么？]

图 13C-1 画得像是同一个 $i$ 一直从左传到了右。实际买来的三根线互相独立，它们上面的三个 $i$ 完全可以不同。让我们给它们分别加上下标，把原料逐项写出来。

#tab3(3,[路段],[这个路段的号码],[取值数],[$A B$],[$i_1$],[$3$],[$B C$],[$(i_2,j,k_1)$],[$30$],[$C D$],[$(i_3,k_2)$],[$15$])
#figcap("表 13C-2")[每一行的号码独立选择。读相邻两行，便知中间那家可以就地比较哪些数。]

$A$ 抄下 $i_1$。$D$ 抄下 $(i_3,k_2)$。最费思量的是 $B$，它既要让 $i$ 通过，又不该在自己的输出上留下 $i$。规定它在基向量上这样做，

$ e_((i_1,i_2,j,k_1)) ↦ cases(
   e_((j,k_1)) & i_1=i_2,
   0 & i_1≠i_2.
 ) $

同理，$C$ 检查 $i_2=i_3$ 和 $k_1=k_2$。两项都对就输出 $e_((i_2,j))$，否则输出零向量。基向量的去向都定好了，按第 2 章，这就规定了线性映射。

原料共有 $3 times 30 times 15=1350$ 项。给定想要的 $(i,j,k)$，只有 $i_1=i_2=i_3=i$ 和 $k_1=k_2=k$ 那一项能留下来。故输出恰为

$ sum_(i,j,k) e_i tensor e_((j,k)) tensor e_((i,j)) tensor e_((i,k)). $

正好 $3 times 2 times 5=30$ 项，每项的系数都是 1。

*试改一步。* 若 $C$ 只核对 $i$，不给 $k$ 做检查，$(i_1,i_2,i_3)=(1,1,1)$ 和 $(k_1,k_2)=(2,4)$ 也能通过。结果 $B$ 报 2，$D$ 报 4。检查 $k$ 的责任恰好落在不需要输出 $k$ 的 $C$ 身上。

#fresh()
#sub[每一段都可以独自算清]

把四家换成任意多家，沿线从左往右排好。有许多独立号码，第 $j$ 种有 $d_j$ 个取值。若只有一家要它，当地给输出添上一个因子 $sum_(i=1)^(d_j)e_i$，不用花钱。以下先把这些号码放在一边。只需报出每种号码最左和最右的订户，就能开出费用清单。要具体接线，还得知道中间哪些人也要这个号码。

选相邻两家之间的一段 $e$，长度为 $ℓ_e$。把两边都有人要的号码的编号放进 $J_e$。买一根线，给它

$ Q_e=product_(j in J_e)d_j $

个取值。没人需要通过的路段就取 $Q_e=1$，无需买线。每一处都像上页的 $B,C$ 那样核对穿过本地的号码，只把本地订的号码留下。每种号码的各个副本沿一个连续区间逐段相等，因此每一种合法的组合都恰好出现一次。

这里也可以反过来验算。给每一种号码各选定一个值，从这些数里抽出各个路段所需的一组数，沿路的检查便全部通过。只要改动其中一个数，就会破坏相邻处的相等条件，或改变某位订户的输出。

费用中，同一个 $log d_j$ 恰好在它所经过的每个路段上出现一次。把它们收集起来，若最左和最右的订户距离为 $L_j$，便有

$ W=sum_e ℓ_e log Q_e
=sum_j (sum_(e: j in J_e) ℓ_e) log d_j
=sum_j L_j log d_j=w(Y). $

#result("共线时的最小费用")[允许原料在平面上任意布线，也允许增设辅助地点。若目标的全部订户共线，一组线精确实现独立共享号码的最小费用就是 $w(Y)$。只连接相邻地点已经够用。]

最后一句中的“最小”用到了第 5 章的下界。单靠沿公路的算法，只能说这笔钱够用。下界同时排除了修一条离开公路的捷径来省钱的可能。

#dsec("C",3,[指定路线会多花多少])

若线路只能沿现有道路架设，最便宜的办法可能变了。设 $A,B,C$ 仍是单位正三角形的顶点。这一次只许沿 $A B$ 和 $B C$ 接线，只需 $A,C$ 共享一个八值号码。按两端距离算是 $1 log 8=3$。照实际道路却要花 $2 log 8=6$。有没有更巧妙的线性映射，只买其中一段的八值线，另一段买四值线呢？

不行。只看 $A$，它收到的原料至少要有八种取值。只看 $C$ 也一样。哪一段改成四值，都有一刀只切到四种。若输出的两个号码真能一一对应，切割秩就该是 8。

#sub[哪一种道路图能逐段算出最低价？]

这个办法成功，靠的是删掉任何一段路，两边便断开。把地点画成点，允许直接接线的路段画成边。任意两点之间都有路可走，且不绕回来重复经过同一点的路恰好只有一条，这样的图叫作*树*。

为什么在树上删掉一条边就会断开？如果删掉以后两个端点还通，原来就可以沿这条边走，也可以沿另一条路走，与唯一性冲突。删掉后恰好分成两部分，因为每一点原来走向这条边时，总能先走到它的某一端。

若准许添一条 $A C$，原来的估计还能用吗？这一次删去 $A B$ 后，$A$ 仍能经 $C$ 到达 $B$。隔开 $A$ 会同时切到 $A B,A C$。我们只能断定两线的取值数相乘至少为 8，不能断定 $A B$ 本身必须有八种。

在这个新图上，只买 $A C$ 的八值线就行，费用由 6 降到 3。这一改变说明，要逐段说清至少花多少钱，先得问删掉这段以后还有没有别的通路。

#note[重新读图 13C-1。若把公路弯一下，三段长度不变，四家不再共线，按原来的线路照样能接通。树上要付的费用不动，两家间的直线距离却可能变短。这时 $w(Y)$ 能变小。]

#fresh()
#sub[在一棵树上同时安排几种号码]

下图是一棵给定的树。$A,C,D$ 要共享一个三值号码 $i$，$B,D$ 另要共享一个二值号码 $j$。$H,K$ 是辅助地点。试在图上依次遮住每一条边，看看左右两侧各有哪些订户。这里先不管画出来的长度。

#sketch(272,91,((20,15,92,46),(20,77,92,46),(92,46,179,46),(179,46,251,15),(179,46,251,77)),
 ((20,15,ink),(20,77,ink),(92,46,sea),(179,46,sea),(251,15,ink),(251,77,ink)),
 ((4,7,[$A$]),(4,70,[$B$]),(85,55,[$H$]),(173,55,[$K$]),(257,7,[$C$]),(257,70,[$D$]),(121,25,[$(i,j)$])))
#figcap("图 13C-2")[中段 $H K$ 担负两种号码。$K C$ 只需 $i$，$K D$ 却要同时送达两种。]

遮住 $H K$ 时，两端分别有 $A,B$ 和 $C,D$。第 3.8 节给出这次切割的目标秩 $3 times 2=6$。这条边上的所有线捆起来至少要有六种取值。其余四边从左上、左下到右上、右下依次至少要 3、2、3、6 种。

例如本图中，$K$ 在 $H K$、$K C$ 和 $K D$ 上都看得到 $i$，在 $H K$ 和 $K D$ 上看得到 $j$。设三边给出的读数依次为 $(i,j),i',(i'',j')$。$K$ 的输出是数

$ cases(1 quad & i=i'=i'' quad "且" quad j=j', 0 quad & "其余情形。") $

一般地，删边 $e$ 后两边都需要的号码仍记为 $J_e$。切割要求这条边至少有 $Q_e=product_(j in J_e) d_j$ 个取值。若只买这么多，分岔处怎么办？

对每一种号码，把任意两位订户之间的唯一路径标出来。经过的恰好是 $J_e$ 含有这个号码的边。这些路径连成一片。分岔处把所有相邻边上属于这个号码的读数核对一遍即可。相等时只留下本地需要的输出，其余情况输出零。逐种照办，每种合法组合仍只出现一次。

#fresh()
#sub[固定一棵树以后，还有优化的余地吗？]

记连接第 $j$ 种号码所有订户的那些路径的并为 $T_j$。一段道路即使出现在好几条路径上，在 $T_j$ 中也只算一次。把其中各边长相加得到 $L(T_j)$。

#result("定理 13C.1　给定树上的精确费用")[只准沿给定的树买线，费用按各边长度乘容量计算。用一组线精确做成所有独立共享号码，最小费用为
$ sum_e ℓ_e log Q_e=sum_j L(T_j) log d_j. $
左边的每一项都由一次切割强制规定，且上页的构造能让各项同时取到。]

在图 13C-2 中，如果各边长都等于 1，$i$ 走过四条边，$j$ 走过三条边。费用是 $4 log 3+3$。可别把 $A C$ 和 $A D$ 两条路径的长度直接相加。共用的 $A H,H K$ 两段上，$i$ 只传了一次。

#sub[回到一比特，自由选路]

现在允许任意布线和增设辅助点，只要让一批订户共享同一个比特。至少得使各订户连通，否则把两个不相连的部分分开，原料切割秩为 1，目标切割秩却是 2。这里已经删掉了取值数为 1 的线。

每条剩下的线至少付一倍线长。先只保留有订户的连通部分。若有一圈线，去掉圈上任意一条，沿其余几条仍能走通。反复去掉这样的边，直到没有圈。若两点间还有两条不同的路，从首次分岔到再次会合便组成一个圈。因此余下的是一棵连接订户的树。它的总长度不超过原来的费用。

反过来，给任何一棵这样的树，每条边只买一根二值线就够了。于是，两类费用的下确界相同。若找到一棵最短的树，就同时找到了最便宜的方案。这里暂时不用假定最短的树存在。

#fresh()
#sub[正三角形的最低报价]

三家共享一比特时，刚才的结论把所有线性映射的选择都暂时搁在了一边。可树还有无数棵。怎样把它们化成同一道题？

从 $A$ 沿树走到 $B$，把路描成青色。再从 $C$ 朝这条路走，第一次碰到它的点记为 $H$。若 $C$ 本来就在路上，取 $H=C$。看下图，第一步用三条折线，第二步只比较各自两端的直线距离。

#sketch(282,120,((13,98,36,73),(36,73,65,76),(65,76,93,63),(93,63,117,98),(65,76,49,40,warm),(49,40,65,8,warm),
 (171,98,223,76),(223,76,275,98),(223,76,223,8,warm)),
 ((13,98),(117,98),(65,8),(65,76,ink),(171,98),(275,98),(223,8),(223,76,ink)),
 ((8,104,[$A$]),(114,104,[$B$]),(71,0,[$C$]),(61,80,[$H$]),(166,104,[$A$]),(271,104,[$B$]),(228,0,[$C$]),(219,80,[$H$])))
#figcap("图 13C-3")[三条路除 $H$ 外不共用任何边，所以能把三个距离相加。这里只画出树上这一部分的接法。]

树的总长至少为 $A H+B H+C H$。若还能通过另一条路碰到青线上的别处，图中就有一个圈，与树的定义矛盾。

设 $O$ 是正三角形中心，$u_A,u_B,u_C$ 是从 $O$ 指向三个顶点的单位向量。它们的和为零，因为 $O$ 是重心，$(A-O)+(B-O)+(C-O)=0$，且三支位移长度相同。把从 $H$ 到 $A$ 的位移投到 $u_A$ 上，其有向投影不超过原长，故

$ A H ≥ u_A dot (A-H)=1/sqrt(3)-u_A dot (H-O). $

另两项同理。相加时含 $H-O$ 的三项正好抵消，所以总长至少为 $sqrt(3)$。取 $H=O$ 就达到。这证明丙案是最便宜的。只许沿三角形的边接线时却要 2，允许增加地点确实有用。

#dsec("C",4,[总价取等，哪些切割也必须取等])

把一比特换成两比特。树上的每条必经边都要传两位。若有一圈线却未必如此。把圈剪开，别处的负担可能加重，刚才删边的办法就失去了依据。

我们改从等式 $W=w(Y)$ 倒推。在相同的地点集上，把全部原料线记为 $U$，目标仍是独立共享号码的积 $Y$。辅助地点在目标上只配一个分量。记一次切割 $I$ 的两笔读数为

$ a(I)=log r_(I)(U), quad b(I)=log r_(I)(Y). $

例如，有一根二值线、一根八值线跨过这一刀，原料的读数就是 $log(2 times 8)=4$。目标中若只有一个四值共享号码横跨这两组，它的读数就是 2。

约定若一边为空，两笔都记 0。只要确实能转换，对每一刀都有 $a(I)≥b(I)$。等号是不是每一刀都得取到？

#sub[先检验能用直线切开的两组]

选一个单位方向 $u$，把各点投到这根轴上。想起第 5.6 节，用两个相邻影子的间距乘这一次切割的读数，再把各项相加。若间距为 $h_i$，前 $i$ 个地点组成 $I_i$，则两次扫描的差是

$ F_(u)(U)-F_(u)(Y)=sum_i h_i (a(I_i)-b(I_i))≥0. $

两次扫描的方向平均数乘 $pi/2$ 分别是 $W$ 和 $w(Y)$。若总价取等，这个非负的差平均为零。若在某个方向仍大于零，由第 5.6 节的连续性，在它附近一小段角度上，差至少有那个正数的一半。平均就不可能为零。

因此每个方向的差都是零。上式中没有负项，所以只要 $h_i>0$，就有 $a(I_i)=b(I_i)$。

#fresh()
#sub[四个顶点，少查了哪一刀？]

请看正方形。前两幅的橙线没有经过地点，投影到它的法线方向，两组影子之间就有正间隔。第三幅中，要把两个橙点和两个青点分开，你能画出这样的直线吗？

#sketch(304,87,(
 ..(15,119,223).map(x=>((x,14,x+58,14,gray),(x+58,14,x+58,72,gray),(x+58,72,x,72,gray),(x,72,x,14,gray))).flatten().chunks(5),
 (7,47,48,6,warm),(112,43,184,43,warm),(223,14,281,72,warm),(223,72,281,14,sea)),
 ((15,14,warm),(73,14,sea),(73,72,sea),(15,72,sea),(119,14,warm),(177,14,warm),(177,72,sea),(119,72,sea),(223,14,warm),(281,14,sea),(281,72,warm),(223,72,sea)),())
#figcap("图 13C-4")[从左到右，先隔出一个点，再隔出相邻两点，最后试着隔出相对的两点。]

不可能。若两个橙点都在直线的一侧，连接它们的整条对角线也在那一侧。另一条对角线却得在另一侧。它们怎么会相交呢？

这就说明了上页证明的范围。能用一条不通过任何地点的直线隔开两组，取这条直线的法线方向，必能在两个影子之间留出空隙。这样的切割都必须取等。投影中同一组内部有重合也无妨。对于正方形的第三种切割，上页的证明没有给出等号。

#sub[把目标的读数改写成边上的数]

先看四人共享一个 $d$ 值号码。只要两边都有订户，就有 $b(I)=log d$。若只查直线切割，可以在正方形的每条边写 $1/2 log d$，把剪到的数相加。每次剪到两条，正好是 $log d$。第三种切割若也这样算，却会多出一倍。

#note[边上写的只是数。比如 $d=2$ 时，$1/2$ 比特对应的取值数是 $sqrt(2)$，连一根真正的线都买不到。]

#fresh()
#sub[把标数的办法推广到每个凸包]

一般的 $Y$ 里，每一种号码分别处理。把需要它的地点圈成凸包。若凸包是多边形，就给每条边标上该号码容量的一半。若是线段，只给两个端点之间标上全部容量。若只有一个地点，则不标数。即使有人恰好在线段中间，也只把数标在连接两端的长线段上。同一条边得到几个数，就把它们相加。

用一条不经过任何地点的直线来切。若某个多边形的订户分居两侧，直线与这个凸多边形的公共部分是一段线，两个端点各在一条边的内部。因此切到两条边。若所有订户在同一侧，连一条也切不到。线段的情形直接检查就行。

所以对每个这样的切割 $I$，加起被切到的标数，便得到 $b(I)$。而 $a(I)$ 是剪到的真正线的容量之和。总价取等时，两种标法给每次直线切割的总数一样。

#sub[能否据此认出线在哪里？]

设三点共线。第一张图只在 $A C$ 上标 2，第二张图在 $A B$ 和 $B C$ 上各标 2。试在两点之间切一刀。切在左段与切在右段，能区分两张图吗？

#sketch(292,55,((11,27,120,27),(171,27,280,27),(39,7,39,45,warm),(199,7,199,45,warm)),
 ((11,27,ink),(65,27,ink),(120,27,ink),(171,27,ink),(225,27,ink),(280,27,ink)),
 ((6,33,[$A$]),(60,33,[$B$]),(115,33,[$C$]),(166,33,[$A$]),(220,33,[$B$]),(275,33,[$C$]),(61,5,[$2$]),(182,5,[$2$]),(249,5,[$2$])))
#figcap("图 13C-5")[左边的长线经过 $B$ 却不在那里接头。右边两根线都在 $B$ 接头。两图的每一小段上都有 2 单位经过。]

只查直线切割，确实无法区分。退一步，能否至少断定，沿同一条直线的每一小段上，两种标法通过的总数一样？

#fresh()
#sub[盯住一个地点，比较前后两刀]

设图上的一点叫 $V$，我们只关心穿过 $V$ 的水平直线。许多斜线也从 $V$ 出发，怎样把它们排除？先画一条稍稍倾斜的直线经过 $V$，避开其他所有点。让它从下到上平移一小段，只扫过 $V$。

看左图中过 $V$ 的灰线。先把它略往下移，再略往上移。比较两次切到的总数。右图只把灰线反向倾斜。两次试验里，哪两根青线换了边？

#sketch(307,98,(
 (6,62.4,140,35.6,gray),(169,35.8,301,62.2,gray),
 (16,49,73,49),(73,49,131,49),(73,49,53,10),(73,49,87,87),
 (178,49,235,49),(235,49,293,49),(235,49,215,10),(235,49,249,87)),
 ((16,49,sea),(73,49,warm),(131,49,sea),(53,10,sea),(87,87,sea),
 (178,49,sea),(235,49,warm),(293,49,sea),(215,10,sea),(249,87,sea)),
 ((29,33,[$l$]),(106,54,[$r$]),(63,7,[$a$]),(97,78,[$b$]),(57,58,[$V$]),(193,54,[$l$]),(265,32,[$r$]),(225,7,[$a$]),(259,78,[$b$]),(220,58,[$V$])))
#figcap("图 13C-6")[青线旁是标数。斜向上的一根标 $a$，斜向下的一根标 $b$。两次都按从下往上的顺序扫过 $V$。]

不以 $V$ 为端点的边，前后是否被切到都一样。以 $V$ 为端点的边，另一头在灰线上方的，原来没切到，现在切到了。另一头在下方的正好相反。

因此，左图中“后减前”是 $a+l-b-r$，右图中是 $a+r-b-l$。再拿右图的结果减去左图的结果，就得到 $2(r-l)$。两根斜线的贡献都消掉了。

*代几个数验算。* 取 $a=4,b=1,l=2,r=5$。先看左图，平移之前切到 $b,r$，合计是 6。平移以后切到 $a,l$，合计还是 6。只看这一轮，会以为 $V$ 两侧的横线容量相同。

右图中，平移前却是 $b+l=3$，平移后是 $a+r=9$。两次变化量分别是 0 和 6，故 $r-l=(6-0)/2=3$。重新算一遍 $5-2$，果然相等。

#fresh()
#sub[逐点作差，再逐段相加]

上页只有四根线，用到的性质却不限制根数。地点只有有限个。直线倾斜得足够小时，原本不在水平线上的每一点仍留在原来那一侧。所有斜线的贡献就像 $a,b$ 一样消掉了。横线也可以很多，这时 $r,l$ 分别是从 $V$ 向右、向左接出的标数之和。

两种标法的每次切割总数都一样，按刚才的办法把四个总数相减，就知道两种标法在 $V$ 的 $r-l$ 一样。这里千万别忘了最后还要除以 2。

现在沿水平线从左往右依次看 $V_1,…,V_k$。想知道通过 $V_i,V_(i+1)$ 之间那段的总数，就把前 $i$ 个点的差加起来。写 $r_j,l_j$ 表示从 $V_j$ 向右和向左接出的总数，所求的就是

$ (r_1-l_1)+…+(r_i-l_i). $

为什么行？若一根水平线的两个端点都在前 $i$ 个点里，就会在左端算一次正，在右端算一次负，彼此抵消。若两个端点都在后面，就没算过。只有跨过这段空隙的水平线贡献了一次正数。

#result("引理 13C.2　逐段核对容量")[两种标法若对每一次避开各点的直线切割给出相同的和，则在任意一条过两个地点的直线上，沿线相邻两点之间通过的标数之和都相同。这里仅计算沿该直线走的线段。其他方向的线段即使在中间与它相交，也不计入。]

上面已证水平方向。转一下纸，任何指定方向都能当作水平。这就证完了。

#note[回头看图 13C-5。在 $B$ 处，左图算得 $0-0$，右图算得 $2-2$。两者的差一样，正说明这种算法只认一小段上通过的总数，并不辨认接头。]

#dsec("C",5,[一个号码的有限取等判据])

给一群地点共享一个 $d$ 值号码，$d≥2$。若这些点不共线，凸包就是一个多边形。为使费用等于 $w(Y)$，真实线网必须在每一小段上同刚才的标数相符。让我们先看正方形，$d=9$。

左图按照凸包标数，四边都标 $1/2 log 9=log 3$。右图中两条橙线各有一端在辅助地点。若想按左图的总价交货，能给它们购买非零的容量吗？

#sketch(284,106,((21,13,99,13),(99,13,99,91),(99,91,21,91),(21,91,21,13),
 (177,13,255,13),(255,13,255,91),(255,91,177,91),(177,91,177,13),(177,13,215,53,warm),(255,13,277,51,warm)),
 ((21,13,ink),(99,13,ink),(99,91,ink),(21,91,ink),(177,13,ink),(255,13,ink),(255,91,ink),(177,91,ink),(215,53,warm),(277,51,warm)),
 ((49,19,[$log 3$]),(49,70,[$log 3$]),(26,45,[$log 3$]),(72,45,[$log 3$]),(220,49,[$H$]),(264,55,[$K$])))
#figcap("图 13C-7")[逐段比较时，橙线所在的直线在左图上都没有标数。只要橙线有正容量，就有一小段的两种读数不同。]

不行。容量都是非负数，一根多出来的线，不能拿另一根同方向的线抵消。一般多边形也一样。引理 13C.2 告诉我们，有正容量的线只能沿凸包的边走，连把一条边延长出去一点也不行。

这里说的“沿边走”不能换成“端点都在边界上”。正方形的对角线也连接两个角点。但在这条对角线所在的直线上，凸包的标数处处是零，因而连这两个角点也不能直接接线。

如果有一位订户在多边形内部，便没有线可以接到他那里。隔开这一处，原料的秩为 1，目标的秩为 $d$，已经矛盾。只剩下所有订户都在边界上的情形。

#fresh()
#sub[怎样处理边上的辅助地点？]

就算只能沿边走，也可以在一条边上增加很多地点。不同的线可以接力，可以跨过若干地点。若逐一去查每个地点的操作，岂不要分无数种情形？

先减轻交货要求。只请凸包的角点保留号码，边上其他订户都把自己每一个标准基向量送到数 1。于是每一项在角点处保持原样，角点仍共享一个 $d$ 值号码。原来若能做成，这个要求也一定办得到。

沿多边形绕一圈，给每条边定好起点和终点。图中从 $A$ 走向 $B$。把边上所有中间地点都交给 $B$ 管，即使它离 $A$ 较近。请在离开 $A$ 后的第一小段切一刀，数一数哪些线的两头分属不同的人。

#sketch(300,85,((20,66,278,66,gray),(20,66,20,23),(20,23,164,23),(164,23,164,66),(20,66,20,43),(20,43,88,43),(88,43,88,66),(88,66,88,9),(88,9,278,9),(278,9,278,66),(164,66,164,43),(164,43,278,43),(278,43,278,66),(49,3,49,73,warm)),((20,66,ink),(88,66,sea),(164,66,sea),(278,66,ink)),((15,70,[$A$]),(82,70,[$H$]),(158,70,[$K$]),(273,70,[$B$]),(100,27,[$A K$]),(27,47,[$A H$]),(201,13,[$H B$]),(201,47,[$K B$])))
#figcap("图 13C-8")[四根线都沿同一条边，图中分层画出。$A H,A K$ 跨组，$H B,K B$ 都留在 $B$ 组内。]

例如，改取 $d=16$，每边的标数都是两比特。只看图中这一边，四根线都取二值。第一小段通过的是 $A H,A K$，第二小段换成 $A K,H B$，第三小段又换成 $H B,K B$。各段都是两比特。三段各算一遍会得到六比特。这样算，$A K$ 和 $H B$ 都算了两次。实际跨组的只有从 $A$ 出发的两比特。

每组可以合并计算组内所有地点的线性映射。组内的线是固定张量，代入以后仍给出从跨组输入到该角点输出的线性映射。这样做只放宽了操作，足以用来证明不可能。

#fresh()
#sub[每个角点收到的维数恰好用完]

按引理 13C.2，图 13C-8 中跨组各线的容量加起来，正好是第一小段上的标数 $1/2 log d$。每条边都照此分组。除相邻两组间的线外，没有别的跨组线，捆好以后只剩一个圈，相邻角点间各有一根 $p$ 值线，满足

$ log p=1/2 log d, quad p^2=d. $

$d$ 不是完全平方数时，这已不可能。若 $d=9$ 呢？每条边取 $p=3$，各角点都能看见九种输入。恰好有九种，反倒使我们能断定很多事情。

每个角点的输入和输出都是 $p^2$ 维。隔开这一处，目标切割秩为 $p^2$。假如当地的线性映射不可逆，输出必落在维数小于 $p^2$ 的子空间里，切割秩就达不到要求。故每处的映射都必须可逆。

#sub[试着让一名订户先说出答案]

沿圈依次取三个角点 $A,B,C$。在目标的 $A$ 处只读第 1 个号码，其余号码的分量都读成 0。留下的恰好只有一项。把 $B$ 和其余角点分开，秩为 1。

在原料上，先把 $A$ 的变换和刚才的读法合成一个行向量。它可能是 $(1,0,…,0)$，也可能每个位置都有非零数。不能假定它也只挑中了原料的一项。我们只用到它的作用范围。

这个行向量只作用在挨着 $A$ 的两根线上，完全碰不到独立的 $B C$ 线。消去 $A$ 后，因此仍有一个完整的 $p$ 值共享因子横跨 $B$ 和其他人。

按第 3.6 节，切割秩至少为 $p$，因为这一因子的秩为 $p$，其余因子的积非零。若它是零，往后怎样变换也只能得到零，与最后确实留下一项不符。其余角点的映射都可逆，不会改变这个秩。可 $p≥2$，怎么可能得到刚才的 1？

#fresh()
#sub[有限次取不到，能断定还差多少吗？]

#result("定理 13C.3　一个共享号码")[在平面上指定至少两位订户，共享一个 $d≥2$ 的号码。用一组独立两人线作精确转换，允许任意有限多个辅助地点。存在一组线使费用恰好等于凸包半周长乘 $log d$，当且仅当订户共线。]

共线时，第 13C.2 节给出了构造。不共线时，先借助扫描值找出每一小段的容量，再把边界线网合并成一个圈，最后才用上局部映射的可逆性。这个次序很重要。没有前两步，辅助地点处的映射完全可能不可逆。

若 $d=1$，没有要区分的号码，不买线就能做成。若 $d≥2$，做 $n$ 份时，独立的 $n$ 个号码可以合成一个 $d^n$ 值号码。所以不共线时无论 $n$ 取哪个正整数，都不能恰好按 $n w(Y)$ 成交。

#sub[两个“差一点”]

以正三角形上共享 $n$ 个比特为例。若只许在三个顶点之间接线，记三边的取值数为 $p,q,r$。费用是 $log(p q r)$。由严格不等式，

$ p q r > 2^(3n/2), quad
p q r ≥ floor(2^(3n/2))+1. $

譬如 $n=2$ 时，几何下界为 3，取整后升到 $log 9$。还可以提高吗？本章第 9 题将证明，最低费用是 4。

这里得到了固定 $n$ 时的一个正差额。允许辅助地点时，费用中还要乘各种实数长度，就不能这样取整。逐一否定取等，尚不足以断言所有方案统一多花某个正数。

把 $n$ 也放开，情况就更有意思了。第 20 章会给出在三角形上每份费用趋近半周长的构造。这里已经证明，任何有限份数的精确构造，其平均费用都严格大于半周长。


#dsec("C",6,[几种号码一起做，有没有例外])

让 $A,B,C$ 共享一个四值号码 $i$，另让 $A,B$ 共享一个独立的二值号码 $j$。三点不共线，暂不许增加地点。单做 $i$ 不能取等。能不能借传 $j$ 的线帮个忙，一起做就能取等了呢？

按第 13C.4 节，先在三角形的每条边上标 $1/2 log 4=1$，再给 $A B$ 加上 $log 2=1$。任意两点所在的直线上都没有第三个点，引理 13C.2 就把每条线的容量完全定下来了。

#tab3(3,[地点],[从线收到的取值数],[目标的取值数],[$A$],[$4 times 2=8$],[$4 times 2=8$],[$B$],[$4 times 2=8$],[$4 times 2=8$],[$C$],[$2 times 2=4$],[$4$])
#figcap("表 13C-3")[前两行中，输入的 4 来自 $A B$ 线，输出的 4 来自 $i$。比较每行的两个维数。]

例如单独隔开 $B$，输出的八种值都能在其余两家那里得到核对，故秩正好是 8。输入侧有两根线，一根二值，一根四值，也给出秩 8。

又遇到了输入维数刚好够用的情形。因此每处的操作都可逆。在 $A$ 处只保留 $i=1,j=1$ 的分量，目标中 $B,C$ 之间只剩

$ e_((1,1)) tensor e_1, $

秩为 1。原料却还有一根二值的 $B C$ 线不受影响，秩至少是 2。多买的那一比特用在 $A B$ 上，没能消去这个矛盾。

#sub[还有别的号码没固定，怎么办？]

若另有一批订户共享许多号码，$A$ 未必全看得见。指定 $A$ 的输出以后，$B$ 处的秩未必降到 1。这时该比较两件事。给定 $A$ 的读数，$B$ 处原来必须分辨的号码少了多少？原料中有多少线不受这次指定的影响？

#fresh()
#sub[把两次减少的数算出来]

#result("定理 13C.4　若没有三点共线")[只准在给定的不同地点之间买线，不另设点，且无三点共线。一组线能精确达到 $w(Y)$，当且仅当每个取值数大于 1 的号码至多有两位订户。]

只有一位订户的号码可由本地添上 $sum_i e_i$，也可只读第一分量把它去掉。两种操作都免费，故下文略去这种号码。两位订户直接买线就行。反过来，假定取等。记 $A B$ 的线容量为 $x_(A B)$，在 $B$ 处全部订购的号码容量之和为 $h_B$，其中 $A,B$ 都订的部分为 $u_(A B)$。

按引理 13C.2，每条线的容量就是凸包上相应的标数。每个号码给 $B$ 处各线合计贡献多少？若 $B$ 是多边形的角点，两条边各分到一半。若是线段端点，就分到全部。其余情况为零。故

$ sum_(A≠B) x_(A B) ≤ h_B. $

隔开 $B$ 看切割秩，又知左边至少为右边。故相等，每个地点的映射都可逆。

在 $A$ 处把它所订的全部号码都固定在第一种取值。每个也被 $B$ 订购的号码在 $B$ 处随之固定，其余号码仍独立选择。以 $B$ 为一侧，目标的切割秩取对数为 $h_B-u_(A B)$。原料里，$B$ 连往 $A$ 以外各点的线都未动。由秩的乘法公式，取对数后至少为 $h_B-x_(A B)$。所以

$ h_B-u_(A B) ≥ h_B-x_(A B), quad x_(A B)≥u_(A B). $

这就不许有三人以上共享的号码。取这种号码的任意两位订户 $A,B$。它在 $u_(A B)$ 中算足一份，在 $x_(A B)$ 中至多算一半。别的号码对 $x_(A B)$ 的贡献也都不超过它们对 $u_(A B)$ 的贡献。于是 $x_(A B)<u_(A B)$，矛盾。

#note[若 $A,B,C$ 依次共线，标在 $A C$ 上的一份可以沿 $A B,B C$ 两线接力。此时第一步认定每条线的容量就会出错。]

#dsec("C",7,[用几组线网相加，最低费用怎样算])

回到共线的几家，最远的两家 $A,B$ 相距 $D>0$。这次所有人只共享同一个 $N$ 值号码。按第 13.6 节，可以用至多 $m$ 组线网，分别做出同样大小的表，再把表逐格相加。每组都可以另设辅助地点。

$ Z=T_1+…+T_m, quad M=max_(1≤h≤m) W_h. $

这里 $W_h$ 是第 $h$ 组的费用。我们想让最贵的一组也尽量便宜。先要求 $Z=Y$，不留任何误差。

#sub[分成三组，各做多少]

取 $N=10,m=3,D=2$。最直接的分法是第一组做号码 1 到 4，第二组做 5 到 7，第三组做 8 到 10。每组只需用第 13C.2 节的办法传自己那几个号码。各家按原编号写出对应的基向量，自己这组以外的坐标一律留零。

三组的费用分别是 $2 log 4,2 log 3,2 log 3$，所以 $M=4$。若把十个数分成三组，各组至多三个，怎么也分不完。这是否就证明了 $M=4$ 最小？

还没有。线性映射的输出可以重叠，也可以有负数。三组完全有可能每一组都在十个对角格上写了数，最后另一些格子上的数加起来恰好抵消。只数写过几格，管不住这样的办法。

#sub[先化成一个矩阵问题]

让中间各家把每个基向量都送到 1，留下两端。若原来是 $Y$，只剩两端的单位矩阵 $I_N$。若原来是 $Z$，则得到

$ Z'=T'_1+…+T'_m, quad rk Z'≤sum_(h=1)^m rk T'_h. $

这次即使有抵消也不怕。问题变成了每组的费用够买多大的秩。

#fresh()
#sub[把取整放在相加之前]

设 $T'_h$ 的秩为 $r_h≥1$。第 3.5 节说明，它经两端线性映射可以变成 $I_(r_h)$。中间人的操作已经并入了原方案，现在哪怕线路绕到公路以外，也有

$ D log r_h ≤ W_h ≤ M. $

因此 $r_h≤floor(2^(M/D))$，零矩阵也满足。回到三组的例子，若 $M<4$，每组的秩至多为 3，加起来最多 9，达不到 10。这样就把允许交叉抵消的方案也排除了。

一般地，若 $R=rk Z'≥1$，则

$ R≤m floor(2^(M/D)), quad M≥D log ceil(R/m). $

第二步是因为不小于 $R/m$ 的整数，至少是 $ceil(R/m)$。令 $R=N$，把 $N$ 个号码尽量均分，各组大小相差至多 1，便达到这个界。若 $m>N$，每个号码单独成组，另几组取零表即可。

#result("共线时精确相加的最小费用")[最贵一组要花的最低费用是 $D log ceil(N/m)$。即使允许 $Y=Z+G$，$G$ 的每格为 $2^q$ 的整数倍，$q≥1$，答案也不变。]

为什么允许这样大的整数误差也没关系？中间人求和后仍有 $Z'=I_N-G'$，$G'$ 逐格为偶数。故 $det Z'$ 为奇数，秩仍是 $N$。原构造取 $G=0$ 就行。

#sub[与第 13.6 节对照]

取 $N=2^n,m=2^a$，$0≤a≤n$ 为整数。得 $M=D(n-a)$，恰好比单组少 $D log m$。若 $a=floor(sqrt(n))$，总共少花的这笔钱越来越多。除以 $n$，每份所省却趋于零。组数引起的这项损失，在共线情形确实有可能全部发生。

#dsec("C",8,[允许小误差，费用能省多少])

还是那 $N$ 个号码。现在要求 $Y=Z+G+L$，整数 $b≥0,q≥1$，逐格有 $2^b Z$ 为整数、$G$ 为 $2^q$ 的整数倍，并且

$ norm(L)_F^2 ≤ ε^2 norm(Y)_F^2=ε^2 N, quad 0≤ε<1. $

照上节那样让中间各家求和，能保住这个界吗？假设中间只有一家，$N=4$。把两端下标固定，在中间的四种下标处各填入误差 $1/4$，别处都没有误差。原来平方和只有 $1/4$，加起来成了 1，平方和也就变成了 1。

#sub[若有些项改用减号]

让中间每一家 $v$ 给每个号码 $t$ 独立地掷一次硬币。正面取 $s_v (t)=1$，反面取 $-1$。这次把 $e_t$ 送到 $s_v (t)$。这样一来，目标的第 $i$ 个对角格就变成了 $product_v s_v (i)$。若本来就没有中间人，空乘积按 1 算。

再让 $A$ 把第 $i$ 行乘一次同样的符号。每个符号平方为 1，故目标重新变成了 $I_N$。这一步对所有表使用同一套符号，$G'$ 和 $Z'$ 仍满足原来的整除和分母条件。

看 $L'$ 的一个格子，先不管最后乘的行符号，反正要平方。把两端下标固定，把中间各家的下标合成 $t=(t_v)_v$，相应误差记作 $a_t$。该格的平方为

$ (sum_t a_t product_v s_v (t_v))^2. $

展开以后，平方项给出 $sum_t a_t^2$。交叉项中两个不同的 $t,u$ 总有某一处 $t_v≠u_v$，单把 $s_v (t_v)$ 反号，就使这项反号。平均所有选法，交叉项全消失。加起各格，就知道至少有一套符号使 $norm(L')_F^2≤norm(L)_F^2$。

#fresh()
#sub[删掉几项，恰好达到下界]

选定上页那套符号。两端现在满足 $I_N=Z'+G'+L'$。第 13C.7 节给出的 $R≤m floor(2^(M/D))$ 对 $R=rk Z'$ 依然有效，因为每组仍只多做了几次局部线性映射。即使各组在中间人的输出能互相抵消，所用的符号也按总误差表一次选好。我们来找两个能把 $R$ 估到最好的情形。

*没有整除误差，$G=0$。* 直接用第 10.4 节。$Z'$ 的核里每个向量都被 $L'$ 保持不动，核的维数不超过 $norm(L')_F^2$。于是 $R≥N-ε^2 N$。

*没有分母，$b=0$。* 这时允许 $G$ 非零。$L'=I_N-Z'-G'$ 也是整数表，每一行只要有一个非零格，就至少用去 1 单位平方和。删去这些行和编号相同的列，留下一个阶数至少为 $N-ε^2 N$ 的主子矩阵。$Z'$ 在这里与单位阵只差偶数，故这块的行列式为奇数，仍得 $R≥N-ε^2 N$。

#result("定理 13C.5　两种可以算准的情形")[共线订户共享一个 $N$ 值号码，直径为 $D$。按本节条件，在 $G=0$ 或 $b=0$ 任一情形下，用至多 $m$ 组线相加，最贵一组的最低费用是
$ D log ceil((1-ε^2)N/m). $]

还差一个构造。只保留 $K=ceil((1-ε^2)N)$ 个对角项，余下的 $N-K$ 项算入 $L$，取 $G=0$。这恰好符合平方和限制。保留的项尽量均分，最大一组有 $ceil(K/m)$ 项。对整数 $k$，$k m≥K$ 与 $k m≥(1-ε^2)N$ 等价，所以两种取整次序给出同一答案。

若 $b>0$ 又允许 $G$ 非零，仍可对这张矩阵用第 10.10 节，再由 $R$ 估计 $M$。那条秩下界一般会小些，不能照抄本页的最优性结论。

#fresh()
#sub[第一次省下费用，需要多大误差？]

再看 $N=10,m=3,D=2$ 的例子。设 $b=0$，先让 $ε=0.3$。总共只有 $0.3^2 times 10=0.9$ 的误差平方和可用，连一项都不能删。定理 13C.5 告诉我们，换任何算法也不能把最贵一组的费用压到 4 以下。

到 $ε=1/sqrt(10)$，刚好能删去一项。把九项分成三组，费用立即降到 $2 log 3$。再删一项有用吗？剩八项，最贵一组仍有三项。要再便宜一些，就得把总项数减到六项。这要等到 $ε≥sqrt(4/10)$。

#note[同一句“能否达到下界”，在本章有几种答案。读到一个报价，先问这是谁的费用，是一组的总价，还是各组的最高价？再问要做成几份，允许留下哪些误差？]

#v(12pt)
#line(length:100%,stroke:0.55pt+rgb("#b1cbca"))
#v(3pt)
#text(font:sans,weight:"bold",size:14pt,fill:ink)[本章结论与证明范围]

#scope("书内证明","s13C.2",[13C.2–13C.3　共线与指定树])[逐段切割，构造恰好够用的线路。自由布线的一比特问题归结为树长，并算出单位正三角形的最小费用。]

#scope("书内证明","s13C.4",[13C.4–13C.6　有限取等])[由切割积分推得逐段容量相等，再用固定一个地点的输出后剩余的秩，证明定理 13C.3、13C.4。多号码判据有地点限制。]

#scope("书内证明","s13C.7",[13C.7–13C.8　多组相加])[对共线的同一共享号码，证明精确费用与两类误差下的最小费用。没有算出任意分母、任意整除误差并存时的最优值。]

#scope("引用","s13C.1",[13C.1、13C.5　比较的依据])[谱定价引自第 6.8 节，三角形的渐近构造在第 20 章证明。本章的有限取等判据不依赖这两项。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill("13C",1,false)[沿直线依次有 $A,B,C,D$，位置是 $0,1,3,4$。$A,C$ 共享一个三值号码，$B,C,D$ 共享另一个四值号码。只用相邻线路，求各段最小取值数、总费用和 $C$ 的操作。]
#drill("13C",2,false)[图 13C-6 两次扫过 $V$。左图读数从 13 变成 9，右图从 10 变成 12。求 $r-l$。若从左边经过这一点前的一小段有 7 单位横线通过，离开这个点以后呢？]
#drill("13C",3,false)[共线订户直径 $D=3$，$N=17,m=4,b=0$。问精确时的最低费用。要让每组至多花 6，相对误差上限 $ε$ 最小可取多少？]
#sub[概念辨析]
#drill("13C",4,false)[正方形四边各放一根二值线，要让四角共享一个四值号码。核查各刀的秩，哪些严格不等？能否直接精确转换？]
#drill("13C",5,false)[图 13C-5 两种原料的直线切割读数相同。它们能否互相转换？分别说明两个方向。]
#sub[方法选择]
#drill("13C",6,false)[图 13C-2 原有要求不变。把 $H K$ 上的六值线改为五值线，$K D$ 上多加一根十值线。仍能完成吗？若另外准许 $H D$ 买一根二值线呢？]
#drill("13C",7,false)[两端相距 1，中间还有两家，四家共享 100 个比特。要求精确相加，每组最多花 94。最少需要几组？若两家中间人都不需要号码，答案是否改变？]
#sub[独立证明]
#drill("13C",8,false)[沿给定平面树布线，各边按直线长度计费。证明最小费用等于 $w(Y)$ 的充要条件是，每个多人共享且有多种取值的号码，其订户共线，连接它们的最小子树沿两端间的线段依次走过，不绕路也不分岔。]
#drill("13C",9,false)[挑战题。只准在单位正三角形的顶点间买线。证明共享一个四值号码的最低费用恰为 4。设 $A B,A C,B C$ 的取值数为 $p≤q≤r$。先处理 $p q>4$。当 $p q=4$，试在 $A$ 的输入上读一个形如 $u tensor v$ 的行向量，让 $B,C$ 之间的秩仍为 4。提示，$p=q=2$ 时可试 $u=(1,t),v=(1,t^2)$。]
#go("13C")

#deep("D",[怎样把有限份数的下界算准])

在一张矩形桌的四角各放一台机器。桌面长 4，宽 1。左边的两台共享一个五位号码，右边的两台也共享一个五位号码。两边的号码各自选取。你大概一看就知道，做出这张目标表花 10 就够了。

现在允许有两种误差。别人说他只花了 2 就做成了。你拿到他的误差报告，代入第 13.4 节的简明估计，算出了一个负数。这个结果有什么用？

先把问题画清楚。下图的实线各带五位，虚线只标距离。请特别看一看，从左边走到右边到底是不是必需的。

#sketch(275,96,((39,19,39,73),(255,19,255,73),
  ..range(18).map(i=>(39+12*i,19,45+12*i,19,gray)),
  ..range(18).map(i=>(39+12*i,73,45+12*i,73,gray))),
  ((39,73),(39,19),(255,73),(255,19)),
  ((21,73,[$A$]),(21,8,[$B$]),(259,73,[$C$]),(259,8,[$D$]),(144,4,[4]),(10,42,[1]),(46,41,[五位]),(222,41,[五位])))
#figcap("图 13D-1")[目标的两条线很短。误差表却可能把左、右两边联系起来。]

目标中的号码不用横穿桌面。可是第 13.4 节估计误差表的代价时，把四个下标都按最长的路来运。算出的下界很小，可能只是这一步放宽得太多。

我们要做两件事。先找一个集合点，使四条路的总费用尽可能小。再看误差的具体结构，试着少运几位过桌面。最后拿同一份误差报告，把两次改进一项项算给你看。

#dsec("D",2,[集合点选在哪里])

先把一张非零误差表记为 $T$。在地点 $X$ 有 $d_X$ 个坐标，要运送的位数记为 $c_X=log_2 d_X$。这里容许位数是小数。先在 $O$ 做出整张表，再把各个下标送到相应的地点，第 13.4 节给出
$ P(T)≤F(O), quad F(O)=sum_X c_X norm(X-O). $

矩形这一题有个巧办法。把相对的两个顶点配成一对。三角不等式给出 $A O+O D≥A D$，这里 $A O$ 表示两点间的距离。另一对也有 $B O+O C≥B C$。每段每单位长度的位数都是 5，因而

$ F(O)≥5(A D+B C)=10sqrt(17). $

等号要求 $O$ 同时在线段 $A D$ 和 $B C$ 上。于是两条对角线的交点就是唯一最好的集合点。注意不等号的方向。刚刚证明的是每个 $F(O)$ 都至少有这么大。选交点就有 $P(T)≤10sqrt(17)$，还不能断定 $P(T)$ 等于这个数。

#sub[三角形就没有两对可配了]

第 13.4 节曾把一个比特送往单位正三角形的三个顶点。取重心，三段合计 $sqrt(3)$。会不会往某一个顶点靠一点，另外两段的增长抵不过这一段的缩短，反倒能再省一些？

试把三条路两两相加。每次的和至少为 1，三次加完，每条路恰好被算两遍。这只能得到
$ A O+B O+C O≥3/2. $

三个等号却要求 $O$ 同时落在三条边上。找不到这样的点。上面的论证少用了什么？它只记得一条边有多长，没有记住从集合点出发，三条路分别朝着什么方向。

#fresh()
#sub[把每条路投向自己原来的方向]

先假定你猜到了一个好位置 $O$，它与各个顶点都不重合。现在有人另选了 $Q$。我们想把 $Q$ 到各点的距离同原来的距离作比较。图中请先找出从 $O$ 指向 $X$ 的方向，再把 $Q$ 垂直投到这条直线上，记垂足为 $H$。

#sketch(285,115,((15,86,271,86,gray),(38,86,231,86),(218,81,231,86),(218,91,231,86),
(38,86,123,16,warm),(123,16,231,86),(123,16,123,86,gray),(123,78,131,78,gray),(131,78,131,86,gray)),
((38,86),(231,86),(123,16),(123,86,ink)),
((31,93,[$O$]),(119,93,[$H$]),(228,93,[$X$]),(118,1,[$Q$]),(65,30,[$v$]),(171,64,[$u_X$])))
#figcap("图 13D-2")[斜边 $Q X$ 至少与水平投影一样长。用原方向量投影，就能把集合点的移动单独写成一项。]

从 $O$ 到 $X$ 的单位向量记为 $u_X$，从 $O$ 到 $Q$ 的位移为 $v$。向量 $X-Q=(X-O)-v$ 沿 $u_X$ 的有向投影为
$ u_X dot (X-Q)=norm(X-O)-u_X dot v. $

向量长度至少是它的有向投影。即使垂足超过了 $X$，右边变成负数，这句话也成立。于是
$ norm(X-Q)≥norm(X-O)-u_X dot v. $

这一步最有用的地方，是右端最后一项对 $v$ 是线性的。各段乘上位数再加起来，所有移动产生的项就能合并。若把它们分别取绝对值，就看不到彼此抵消的可能了。

#fresh()
#sub[怎样知道三个方向恰好平衡]

把刚才的式子乘 $c_X$ 再求和，得到
$ F(Q)≥F(O)- (sum_X c_X u_X) dot v. $

倘若括号里是零向量，右端就只剩 $F(O)$。$Q$ 是任取的，所以这个等式一旦查实，整个平面上都不可能再有更便宜的位置。这里没有假定 $Q$ 离 $O$ 很近。

先试三条等重的路。暂时放下位移，把三个方向的单位向量简记为 $u,v,w$。如果 $u+v+w=0$，那么 $u+v=-w$，两边长度的平方相等，给出

$ 1+1+2 u dot v=1, quad u dot v=-1/2. $

即两个方向夹角为 $120 degree$。同理，另外两个夹角也得是 $120 degree$。反过来，如果三个夹角都是 $120 degree$，把和向量的长度平方展开，便是
$ 3+2(-1/2-1/2-1/2)=0. $

第 13.4 节的正三角形重心恰好有这三个方向。三条路合起来最短确实是 $sqrt(3)$。这还解释了一个容易误会的数值差异。共享一个比特的谱值是 $3/2$。即使在所有单集合点中挑到最好的一个，仍需 $sqrt(3)$。谱值下界与这种指定做法的最小开销，在这里不相等。

#note[不用先作图也能查。有一处要运两位，另外两处各运一位。若它们不共线，内部能否平衡？两个单位向量的和只有在同向时长度才到 2。要抵消另一个长度为 2 的向量，三地就得共线。下一步应当检查顶点。]

#fresh()
#sub[集合点与收货点重合时]

把 $O$ 选在顶点 $A$，就没法把 $A-O$ 除以它的长度。回到距离本身看一眼。如果离开 $A$ 走到 $Q$，运给 $A$ 的这一笔恰好多出 $c_A norm(v)$。另外各项照刚才的方法估计。记
$ U=sum_(X≠A) c_X u_X. $
于是
$ F(Q)-F(A)≥c_A norm(v)-U dot v \
≥(c_A-norm(U))norm(v). $

所以只要 $norm(U)≤c_A$，就可以选 $A$。在三点等重的情形，设顶角为 $γ$。两条单位向量的和的平方为 $2+2cos γ$。要使它不超过 1，恰好要 $γ≥120 degree$。

请看两种情形。图中青色线段是两支单位向量，橙色是它们的和。两幅图的单位长度相同。先比较和向量与任一青色向量的长度。

#sketch(302,107,((42,56,73,25),(42,56,73,87),(42,56,104,56,warm),(73,25,104,56,gray),(73,87,104,56,gray),
(194,56,209,15),(194,56,209,97),(194,56,224,56,warm),(209,15,224,56,gray),(209,97,224,56,gray)),
((42,56),(194,56),(104,56),(224,56)),((27,50,[$A$]),(179,50,[$A$]),(49,3,[$90 degree$]),(234,49,[$140 degree$])))
#figcap("图 13D-3")[左边的合向量较长，右边较短。右图满足顶点取到最小值的条件。]

左图还缺一步。充分条件不成立，凭什么断定顶点就不能最优？我们得找出一个更好的点。

#fresh()
#sub[不平衡时，往哪边挪]

设 $O$ 有一笔就地交付的位数 $c$。若它不与任何收货点重合，就取 $c=0$。其余收货点像上页一样给出向量和 $U$。设 $norm(U)>c$。想把上一页的下界变成负数，可以朝 $U$ 的方向走。但下界变负还不能保证真的省了钱。我们需要一个*上界*。

取 $e=U/norm(U)$，走一段 $t>0$。原来通往 $X$ 的路长为 $r>0$，方向为 $u$，新路长为
$ sqrt(r^2-2r t(u dot e)+t^2). $

怎样去掉根号？若新长度记为 $s$，由 $(s-r)^2≥0$ 就有 $2r s≤s^2+r^2$。代入上式得到
$ s≤r-t(u dot e)+t^2/(2r). $

这正是我们想要的。上页的线性项保留了，多出来的只是 $t^2$ 的倍数。设 $M=sum_(X≠O)c_X/(2 norm(X-O))$。把各段加起来，连同就地的那一笔，
$ F(O+t e)-F(O)≤-t(norm(U)-c)+M t^2. $

这里 $M>0$，因为 $U$ 非零。取 $0<t<(norm(U)-c)/M$，右端便为负。这个选择给出了一整段可以省钱的步长。

#result("判据 13D.1")[把通往其余各点的单位向量分别乘以要运的位数再相加。和向量的长度不超过就地交付的位数，当且仅当这个集合点使总费用最小。]

第 13.4 节说过可以改选集合点。现在你还能检验一次改进有没有做到头。判据的两边分别由投影下界和短距离移动的上界保证。

#dsec("D",3,[让一条线只带它必须带的号码])

回到矩形桌。把误差表写成 $T_(i j k l)$，依次对应 $A,B,C,D$。每个下标都有 32 种取值。单集合点的花费是 $10sqrt(17)$。要降低它，先试把集合点分成左右两个，记作 $U,V$。

如果左右之间什么都不传，左边只能生成一张表 $L_(i j)$，右边生成一张表 $R_(k l)$。合起来只能得到
$ T_(i j k l)=L_(i j) R_(k l). $

这要求把 $i,j$ 合成行、$k,l$ 合成列以后，矩阵秩至多为 1。一般的误差表未必满足。可如果秩只有 2 呢？

从展平矩阵里挑出两列线性无关的向量 $u_1,u_2$。矩阵的秩是 2，它们便是列空间的一组基。第 $(k,l)$ 列若是 $3u_1-5u_2$，就把两个系数分别记在 $v_1,v_2$ 两张表的 $(k,l)$ 格，即 $v_1 (k,l)=3,v_2 (k,l)=-5$。每一列都这样记。

读这一列的第 $(i,j)$ 行。把列向量也还原成带两个下标的表，便有
$ T_(i j k l)=u_1 (i,j)v_1 (k,l)+u_2 (i,j)v_2 (k,l). $

现在只需让 $U,V$ 共享一个取值为 1 或 2 的号码。若拿到 1，左边取 $u_1$，右边取 $v_1$，若拿到 2，双方一同换到第二项。在张量运算里，同一个号码是求和指标，最后两项相加。这里不需要随机选择。

#note[为什么两边不能各选一个号码？若分别求和，会得到 $(u_1+u_2)(v_1+v_2)$，多出两项交叉乘积。穿过矩形的这一位，保证了两边使用同一个下标。]

#fresh()
#sub[从矩阵分解到一张真正的线网]

一般地，设这次展平的秩为 $r≥1$。取 $r$ 个列向量作列空间的基，重复上页的计算。下面从左向右读图，先找中间的公共号码 $h$，再找通向四个顶点的下标。

#sketch(296,128,((24,13,67,63),(24,113,67,63),(229,63,272,13),(229,63,272,113),(67,63,229,63,warm)),
((24,13),(24,113),(272,13),(272,113),(67,63,ink),(229,63,ink)),((7,5,[$B$]),(7,107,[$A$]),(277,5,[$D$]),(277,107,[$C$]),(70,69,[$U$]),(217,69,[$V$]),(49,25,[$j$]),(49,90,[$i$]),(239,25,[$l$]),(239,90,[$k$]),(122,45,[$h=1,...,r$]),(75,84,[$u_h (i,j)$]),(184,84,[$v_h (k,l)$])))
#figcap("图 13D-4")[每条青线有 32 个取值，橙线有 $r$ 个取值。图中的集合点暂时任放。]

在 $U$ 把基向量 $e_i tensor e_j tensor e_h$ 送到数 $u_h (i,j)$。在 $V$ 同样读出 $v_h (k,l)$。四个顶点保留各自的号码。固定一个输出格子看，四条青线的号码都已确定，只剩橙线上的 $h$ 要相加。得到的数恰好是
$ sum_(h=1)^r u_h (i,j)v_h (k,l)=T_(i j k l). $

因此只靠图中的五条线和局部线性映射，确实可以做出 $T$。反过来，保持这种连接办法，橙线若只有 $s$ 个取值，固定它以后左右分开，求和至多得到 $s$ 项列乘行。所以 $s≥r$。

对这条中间线，矩阵秩给出的数一个也不能少。四条外线我们暂按原尺寸定价，并没有证明每一条都必须用足五位。

#fresh()
#sub[先算搬到两条短边的中点能省多少]

下面暂时不用四个坐标下标，改用 $k=log_2 r$ 表示橙线的位数。限制单调性给出
$ P(T)≤5(A U+B U+C V+D V)+k dot U V. $

如果 $U,V$ 恰好重合，就把两处的操作合在一起做，在当地直接对 $h$ 求和。此时没有跨地点的中间线，前页的秩条件约束的是分解的项数，费用为零。若 $r=1$，即使两点分开，中间也不用传送任何信息。

取两条短边的中点作集合点。四段各长 $1/2$，中间长 4，得到 $10+4k$。这次与单点最优的 $10sqrt(17)$ 比较，至少要满足
$ 10+4k<10sqrt(17), quad k<5/2(sqrt(17)-1)≈7.81 $
才能严格改进。若 $r=64$，$k=6$，于是费用从约 $41.23$ 降为 34。

#sub[中点真好吗]

当 $k>0$，试把左边的集合点往右挪 $x$，右边的也往左挪 $x$。中间的线短了 $2x$，四条外线却都变长了。把 $x$ 分别取成 $0,1/4,1/2$，在 $k=6$ 时试算。

#tab3(4,[内移量],[四条外线],[中间一条],[合计],
[$0$],[$10$],[$24$],[$34$],
[$1/4$],[$5sqrt(5)$],[$21$],[$≈32.18$],
[$1/2$],[$10sqrt(2)$],[$18$],[$≈32.14$])
#figcap("表 13D-1")[后两次花费相近。先别选较小的那一个，还没有试过两者之间的数。]

我们的试算把两个点移得同样远。要是允许一高一低、一左一右，会不会又错过更好的办法？

#dsec("D",4,[两处同时移动，怎样证明没有更好的走法])

把四角记为 $A=(0,0), B=(0,1), C=(4,0), D=(4,1)$。先不管 $k$ 究竟有多大。请在左图任选一对集合点，再把整张图上下翻转。顶点互换，位数却没变，所以新方案的费用等于旧方案。右图画出了两种方案取平均以后的位置。

#sketch(306,113,((10,29,130,29,gray),(10,59,130,59,gray),(10,29,10,59,gray),(130,29,130,59,gray),
(42,15,114,50),(42,73,114,38,warm),(42,15,42,73,gray),(114,38,114,50,gray),
(174,29,294,29,gray),(174,59,294,59,gray),(174,29,174,59,gray),(294,29,294,59,gray),
(174,29,206,44),(174,59,206,44),(206,44,278,44,warm),(278,44,294,29),(278,44,294,59)),
((42,15,sea),(42,73),(114,50,sea),(114,38),(206,44,ink),(278,44,ink)),
((26,4,[$U$]),(112,65,[$V$]),(26,75,[$U'$]),(111,13,[$V'$]),(192,64,[取中点]),(31,96,[原方案与倒影]),(210,96,[平均后])))
#figcap("图 13D-5")[先把两处分别和各自的倒影配对。取中点后，两处都在桌面的水平中线上。]

为什么位置可以取平均？任意一条线在两种方案中的位移若为 $a,b$，将起点、终点分别取平均，新线的位移就是 $(a+b)/2$。三角不等式给出
$ norm((a+b)/2)≤(norm(a)+norm(b))/2. $

例如连到左上角的线，翻转以后要拿原来连到左下角的线来配。它们的位数相同。把五条线的费用都相加，便知道平均方案至多与原方案一样贵。

再左右翻转一次，这次还要交换两处的职责。重复取平均，两处就成了 $(x,1/2)$ 和 $(4-x,1/2)$。若 $x<0$，取 0 更好。若 $x>2$，取 2 更好。这两次修改都只会缩短各段。于是只须考察 $0≤x≤2$。

#fresh()
#sub[不用求导也能找到最好的位置]

按勾股定理，五段费用合计
$ f(x)=20sqrt(x^2+1/4)+k(4-2x). $

先算 $k=6$。我们希望把 $20sqrt(x^2+1/4)-12x$ 压到最低。换句话说，找尽量大的常数 $b$，使
$ 20sqrt(x^2+1/4)≥12x+b. $

左边是向量 $(x,1/2)$ 的长度乘 20。若拿一支长 20 的向量和它做内积，答案至多有这么大。想得到右边的 $12x$，那支向量的第一项必须是 12。第二项还可以有多大？

$ sqrt(20^2-12^2)=16. $

于是内积给出 $12x+8$，常数取 8 就行。等号要求 $(x,1/2)$ 与 $(12,16)$ 同向，所以 $x=3/8$。它恰好落在刚才试过的 $1/4$ 和 $1/2$ 之间。

#result("把原式代回去")[外线各长 $sqrt((3/8)^2+(1/2)^2)=5/8$，中间长 $4-2 dot 3/8=13/4$。总计
$ 20 dot 5/8+6 dot 13/4=32. $]

这样既找到了花费为 32 的做法，又证明在图 13D-4 的连接办法和规定位数下，无论把两个集合点放到哪里，都无法低于 32。若只试表里的三个数，两个结论都得不到。

#note[这条不等式也能直接验算。两边平方相减，$400(x^2+1/4)-(12x+8)^2=(16x-6)^2$。现在你知道为什么会想到拿 $12x+8$ 去比较了。]

#fresh()
#sub[中间的线太贵时，两点会合并]

把每个顶点的坐标数改成 $2^n$，四条外线就各带 $n>0$ 位。中间所需的位数为 $k$。先设 $0≤k<2n$。刚才的内积改取第一项 $2k$，总长度 $4n$。那么第二项是 $2sqrt(4n^2-k^2)$，故
$ 4n sqrt(x^2+1/4)+k(4-2x)≥4k+sqrt(4n^2-k^2). $

检查等号。要求 $x=k/(2sqrt(4n^2-k^2))$，这一次未必有 $x≤2$。两边平方并移项，
$ k^2≤16(4n^2-k^2) quad ⇔ quad k≤(8n)/sqrt(17). $

若 $k$ 超过这个界限，等号位置就跑出了允许的范围。此时把费用式里的系数 $k$ 降到 $k_0=(8n)/sqrt(17)$。这里只为估计式子的大小，无须真的造出带 $k_0$ 位的线。因为 $4-2x≥0$，费用只会降低或保持不变。临界时最小值在 $x=2$ 取到，此处中间长度为零，再把系数调高，费用并不增加。这也包含 $k=2n$ 的情形。

#result("命题 13D.2　矩形的两处集合方案")[四条外线各带 $n$ 位，左右展平的秩为 $2^k$。在图 13D-4 的布局中，固定上述位数，最小费用为
$ B(n,k)=cases(4k+sqrt(4n^2-k^2) quad & 0≤k≤(8n)/sqrt(17), 2n sqrt(17) quad & k>(8n)/sqrt(17)). $
只要 $T$ 非零，就有 $P(T)≤B(n,k)$。]

还可以倒过来检查。展平矩阵至多有 $2^(2n)$ 行，故 $k≤2n$。在最坏的秩下，两点合并就还原为单点办法。知道额外的秩信息至少不会使已知的上界变坏。

#dsec("D",5,[同一份误差报告，五次估计])

现在可以公布开头那位同学交来的表。四个地点各有 32 个坐标，编号从 0 到 31。目标是
$ Y=D_(A B)(32) tensor D_(C D)(32). $

另造一张表 $E$。这里恢复用 $i,j,k,l$ 依次记四个坐标下标。只许使用各地前 8 个坐标，令 $A,C$ 共享一个八值号码，$B,D$ 共享另一个。也就是在 $i=k<8,j=l<8$ 时填 1，其余格子填 0。先看看两张表各在哪些位置填 1。图中实线表示必须相同的一对号码。

#sketch(300,75,((15,14,15,61),(127,14,127,61),(170,14,282,14,warm),(170,61,282,61,warm)),
((15,14),(15,61),(127,14),(127,61),(170,14),(170,61),(282,14),(282,61)),
((1,5,[$B$]),(1,56,[$A$]),(132,5,[$D$]),(132,56,[$C$]),(155,5,[$B$]),(155,56,[$A$]),(286,5,[$D$]),(286,56,[$C$]),(38,30,[$Y$　各五位]),(196,30,[$E$　各三位])))
#figcap("图 13D-6")[示意图不按比例。竖线长 1，横线长 4。两图的四处输出都保留 32 维。]

把 $E$ 按左右展平。每个有效的行号 $(i,j)$ 都只和同一个列号配对，因此有一块 64 阶单位矩阵，其余都是零，秩是 64。目标 $Y$ 的左右展平却只有秩 1。

取 $G=2^45 E,L=2^(-5) E$，令 $Z=Y-G-L$。所以 $b=5,q=45$ 可以用。$Y$ 有 $32^2$ 个 1，$E$ 有 $8^2$ 个 1，因而
$ ε=(8/32)/32=1/128, quad β=5/(5+45)=1/10. $

别被 $G$ 的大系数吓住。乘一个非零数是可逆的局部线性操作，所以 $G,L$ 和 $E$ 的谱值相等。它们的范数却相差 $2^50$ 倍。

#fresh()
#sub[把每次多用的一条信息标出来]

矩形的半周长为 5。由第 13.2 节，若已知 $K_L,K_G≤K$，就有
$ P(Z)≥10-((α+β)K+5 h(θ,α,β))/θ. $

先计算各行共用的数。$α=log_2 (1+3/128)≈0.033423$，$θ≈0.866577$，$h≈0.675101$。请先看表中间一列。第一行沿用第 13.4 节的粗估计。其余各行把 $P(E)$ 的上界减去目标费用 10，得到可代入的 $K$。

#tab3(3,[这一次知道什么],[采用的 $K$],[右端近似值],
[只用格数和直径],[$20sqrt(17)$],[$-6.592$],
[对角线交点],[$10sqrt(17)-10$],[$1.296$],
[两短边中点],[$34-10$],[$2.410$],
[两处都选到最好],[$32-10$],[$2.718$],
[认出两条横线],[$24-10$],[$3.949$])
#figcap("表 13D-2")[只改变 $K$，各行都保留同一个熵项。右栏作数值比较，四舍五入后的数不直接当作严格下界。]

从第三行改到第四行，把两处集合点各向内移 $3/8$，费用上界只省了 2。右栏应增加多少？原式中只有 $K$ 变了，所以增加的是 $2(α+β)/θ≈0.308$，并不直接增加 2。

最后一行还需要说明。把 8 个坐标放进 32 个坐标，再投回前 8 个，两次都是局部操作。添零对谱值没有影响。因此 $P(E)=4 log_2 8+4 log_2 8=24$。上一行的布局中，四条外线仍按五位来算，当然可能多付。

第一行其实比开头所说的简明估计还稍强。这里保留了熵的实际值，若再放宽到 $log_2 3$，下界还会更小。第三行已经超过 2。若想不用小数表就驳回开头那份报价，可以挑余量最大的末行来证明。

#fresh()
#sub[少算几位小数，多留一点余量]

用第五行，只须证明
$ 14a+5h<8(1-a), quad a=α+β. $
移项后就是 $22a+5h<8$。试把 $a$ 放大到 $3/20$。若还知道 $h≤4/5$，左边至多为 $3.3+4=7.3$，已经够了。现在设法证出这两个便于计算的界。

先用 $ln(1+x)≤x$ 和 $ln 2>1/2$。后者只要在 1 到 2 之间把 $1/t$ 同 $1/2$ 比较即可。于是
$ α<2 dot 3/128=3/64<1/20. $

熵有三项，直接逐个估计很麻烦。给三个位置各分一个便于取对数的正数 $r_i$，使它们的和至多为 1。按加权算术几何平均不等式，
$ product_i (r_i/p_i)^(p_i)≤sum_i r_i≤1, $
所以 $h(p)≤sum_i p_i log_2 (1/r_i)$。这里 $p=(θ,α,β)$ 三项均正。

试给两项小误差分 $1/32$ 和 $1/8$，余下 $27/32$ 分给 $θ$。由于 $(32/27)^4<2$，第一项的对数小于 $1/4$。故
$ h<1/4+5 dot 1/20+3 dot 1/10=4/5. $

证完了。若 $Z$ 来自一组费用为 2 的线，限制单调性要求 $P(Z)≤2$，矛盾。这里先看要越过的数，再决定每一项需要估到什么程度。

#note[若允许两组线相加，每组花 2，能照搬这个反证吗？第 7.4 节还要加 $5 log_2 2=5$。只凭第五行，不能断言两组也不够。]

#dsec("D",6,[换一刀，能不能看得更清楚])

开头的报告给了两类资料。第一类是 $b,q,ε$ 三个数，第二类是 $G,L$ 两张表上的每一个格子。若只拿到第一类，表 13D-2 的前两行仍然成立，因为各地有 32 个坐标，任意误差表都能用对角线交点作集合点。后三行却用到了误差的秩或具体接法。能不能只凭那三个数就驳回报价？

先看竖着的两条线。横着切一刀，把下方的 $A,C$ 同上方的 $B,D$ 分开，两条线都被切断。目标展平后是 $I_1024$，因为行号 $(i,k)$ 可以任取，列号 $(j,l)$ 必须和它相同。第 10.10 节给出近似表的秩 $R$ 满足

$ R≥(1-1/128^2)1024 (45-log_2 (1+1/sqrt(128^2-1)))/50. $

对数小于 1，前面的乘积大于 1023。因此 $R>1023 dot 44/50>900$。到这里还完全不知道误差长什么样。

#sub[一条斜线究竟算多贵]

如果只许在四角之间直接连线，每一条被切断的线长度至少为 1。能产生的秩至多为被切断各线的取值数之积。因此费用至少为 $log_2 R>9$。这样连费用为 9 的方案也一并排除了。

可是第 13 章允许加辅助点。沿竖直方向每隔 $1/100$ 加一个点，一条长线就能拆作一百条短线。现在一刀或许只切到长为 $1/100$ 的线。怎样把刚才的估计补回来？

#note[想想把刀稍稍往上移会怎样。第一刀切到的小段不见了，下一小段却要接着被切。我们把桌面从下到上量一遍。]

#fresh()
#sub[同一个秩，许多条平行切线]

在高度 0 和 1 之间，按所有辅助点的高度分层。每层内部任选一条水平线，不通过任何顶点。看图中的橙色线段 $U B$。哪几条水平切线穿过它？把相应各层的厚度加起来，会得到什么？

#sketch(292,133,((22,15,275,15,gray),(22,115,275,115,gray),
(22,47,275,47,gray),(22,83,275,83,gray),(22,31,275,31),(22,65,275,65),(22,99,275,99),
(130,115,199,83,warm),(199,83,130,15,warm),(130,115,63,47,ink),(63,47,130,15,ink)),
((130,115),(63,47,ink),(199,83),(130,15)),
((5,10,[$1$]),(5,110,[$0$]),(207,86,[$U$]),(126,120,[$A$]),(126,0,[$B$]),(48,34,[$V$]),(236,34,[上层]),(236,51,[中层]),(236,86,[下层])))
#figcap("图 13D-7")[灰线分层，青线横切。$U B$ 跨过中层和上层，合计厚度恰为两端高度差。]

记各层厚度为 $t_j$，每一层切断的位数之和为 $c_j$。无论辅助点分到哪一侧，四个输出地点的分法都一样。固定所有跨线的号码后，上下两边分别计算，故每一层都有 $R≤2^(c_j)$。因此
$ log_2 R≤sum_j t_j c_j≤"这组线的总费用". $

最后一步把求和顺序对调。每条线按自身位数乘它经过的总厚度计费，总厚度至多是两端高度差，又不超过实际长度。越出桌面的部分没有计入，只会少算。

若有 $m$ 组线相加，每组费用至多 $W$，各组可以分别分层。矩阵秩的次可加性给出 $R≤m 2^W$。即使各组用的辅助点全不相同，取 $m=2,W=2$ 也只能得到 $R≤8$。

#fresh()
#sub[拿到原表，反倒该竖着切]

只看目标，竖着切开左右两边，秩才 1。可是报告里的误差偏偏沿着两条长边。现在我们知道 $Z=Y-c E$，其中 $c=2^45+2^(-5)$。请把第 13D.5 节左右展平的两张表叠起来看。

记 $J$ 为前 8 个号码组成的 64 个有序对，$u$ 为 1024 维列向量，在 $(i,i)$ 的位置填 1，别处填 0。把 $J$ 中的坐标排在最前，则
$ Z_"左右"=u u^T-c mat(I_64,0;0,0). $

秩至多是 65。能不能也给它一个下界？从 $J$ 外挑一个对角位置 $(8,8)$。对应的列恰好是 $u$，因为误差在这一列全为零。再看 $J$ 中的各列，它们形如
$ u_j u-c e_j. $
既然已有 $u$，又有 $c≠0$，便能得到每一支 $e_j$。这些向量和 $u$ 线性无关，因为只有 $u$ 的第 $(8,8)$ 个分量非零。故秩恰为 65。

将上页的分层改为从左往右，总厚度变成 4。一组线必须花费至少
$ 4 log_2 65>24. $

两组线时，若每组费用至多 $W$，则 $65≤2 dot 2^(W/4)$。所以 $W≥4 log_2 (65/2)>20$。另一方面，两组分别做 $Y$ 和 $-c E$，花 10 和 24 就够了。系数可在一地乘上去。

#note[目标本来花 10 就能精确做出。这次为何竟要花 20 以上？我们刚刚指定了必须做出的近似表 $Z$。若你可以自行挑选误差，取零误差就行。切勿把针对一张表的证明套到所有近似上。]

#fresh()
#sub[这三次比较回答了不同的问题]

把目标、允许的误差和实际交付的表并排写出来，再决定该把哪一个量当作未知数。

#tab3(3,[给你的资料],[对谁成立],[一组线的费用],
[只有三个误差界],[每个合格的 $Z$],[$>9$],
[指定 $G,L$],[报告里的 $Z$],[$>24$],
[允许自行挑选],[至少一个 $Z$],[$≤10$])
#figcap("表 13D-3")[费用的前两行是必要条件。末行只要拿出一种做法就能证明。]

现在问一个更实际的问题。若报告里只列了误差表的左右展平秩，却不写出矩阵，哪一行还能用？上页的精确计算做不成了，但可以少要一点。假定知道 $G+L$ 的左右展平秩为 64，用 $G+L=Y-Z$ 得
$ 64≤1+rk(Z_"左右"). $
故仍有费用至少 $4 log_2 63$。连误差的符号也无须知道。若只知道两张表各自秩为 64 呢？两张矩阵有可能部分相消，不能直接照抄。练习中我们再用一次整除条件。

#sub[为什么还要学第 13 章的定理]

这张桌子恰好有合适的一刀。若换成单位正三角形上的三人共享号码，将一个顶点同其余两个分开，每一次切割只看见一个号码。把不同切割的费用加起来，又得保证三次说的是同一组线。第 13 章保留下来的是整个输出点集的半周长，求和时仍能指向至少一组费用足够高的线。

所以遇见新题，先试较简单的秩计算。若一刀遗漏了重要的几何信息，再看能否用整组地点的估计。两种做法都要先弄清，允许挑选的是误差，还是实现这份误差的方案。

#fresh()
#sub[本章结论与证明范围]

#scope("书内证明","s13D.2",[一个集合点的最优位置])[用有向投影和沿合向量移动的估计，证明了判据 13D.1。集合点与某个顶点重合时，就地交付的费用也计入比较。]

#scope("书内证明","s13D.3",[从展平秩求最省的连接办法])[固定图 13D-4 的接法和四条外线的位数，求出中间线所需的最少位数。第 13D.4 节再求两处集合点的最优位置。换别的接法，费用还可能更低。]

#scope("应用与证明","s13D.5",[同一份报告能得到什么结论])[五次估计都依赖第 13.2 节所引的文献 [1] 定理 8.1。第 13D.6 节另从第 10.10 节的秩下界出发，用平行线分层处理任意有限个辅助点。]

#sub[自己动笔　·　基础计算]

#drill("13D",1,false)[把图 13D-3 中的两条路改成夹角为 $120 degree$ 的两条路，仍各带一位。运给 $A$ 的位数分别取 $1$ 和 $1/2$。请分别判断，把集合点放在 $A$ 是否最省。这里的半位只当作权重。]

#drill("13D",2,false)[表 13D-1 里仍取 $k=6$，若两处各内移 $1/3$，求总费用。先不用小数，判断这个数是否严格介于最优值和内移 $1/2$ 的费用之间。]

#sub[概念辨析]

#drill("13D",3,false)[有人看过图 13D-4 后说，只要左右展平秩为 1，整张表就能写成四个向量的张量积。用本章的目标 $Y$ 检验。若他的推论不成立，缺少了哪一步？]

#drill("13D",4,false)[表 13D-2 第一行为什么不扣 10？若保留那一行的资料，能不能也扣 10？请对照 $K_A$ 的定义判断，再说说所得下界会增加多少。]

#fresh()
#sub[方法选择]

#drill("13D",5,false)[同一张桌子上，指定的 $Z$ 仍是第 13D.5 节那一张。这次准用四组线相加。只知道每组费用都不超过 $W$。用哪一个方向的切割，能证明 $W>16$？若每组各自另选辅助点，推理还成立吗？]

#drill("13D",6,false)[将第 13D.5 节的 $E$ 单独取出。先用图 13D-4，按五位外线计算，所得上界是 32。现在只用前八个坐标，把外线改成三位。求新上界。再换一种接法，用不超过 24 的费用做出 $E$，并证明一组线不能再省。]

#drill("13D",7,false)[把指定的 $Z=Y-c E$ 按上下展平。设 $v$ 是 1024 维列向量，在 $(i,i)$ 且 $0≤i<8$ 的八个位置填 1，其余位置填 0。证明展平矩阵是 $I_1024-c v v^T$。先把 $c$ 看成任意实数，找出它不可逆的情形。报告里的那一个 $c$ 对应的秩是多少？]

#sub[独立证明]

#drill("13D",8,false)[现在只知道 $b=5,q=45,ε≤1/128$，并且 $G,L$ 各自的左右展平秩都是 64。目标仍是 $Y$，并未指定两张误差表。它们能否恰好相消？

进一步证明，$G+L$ 的左右展平秩至少为 64，因而一组线的费用仍不低于 $4 log_2 63$。提示　$32L$ 的每一项都是整数。它最多能有几个非零格？这对一个秩为 64 的矩阵意味着什么？]

#drill("13D",9,false)[把图 13D-4 的四个顶点改成水平边长为 $a$、竖直边长为 $d$ 的矩形，$a,d>0$。每条外线带 $n>0$ 位，中间带 $k≥0$ 位。求固定这种接法时的最小费用，并指出两处集合点何时合并。先用 $a=4,d=1$ 核对你的答案，再检验 $k=0$ 的情形。]

#go("13D")

#deep("E",[张量秩与算术近似])

把一根带一位号码的线从一米拉到三米，张量的秩会变吗？

把三个人安置在数轴上的 $0,1,3$ 三点，依次叫作 $A,B,C$。第一张表让 $A,B$ 共享一位，第二张表让 $A,C$ 共享一位。没有拿到号码的人总写 0。图中请看每一行有几个号码可选，它沿着哪一段路传送。

#sketch(280,100,((42,24,234,24,gray),(42,76,234,76,gray),(42,24,106,24),(42,76,234,76,warm)),
((42,24),(106,24),(234,24,gray),(42,76),(106,76,gray),(234,76)),
((37,3,[$A$]),(101,3,[$B$]),(229,3,[$C$]),(36,80,[$0$]),(102,80,[$1$]),(231,80,[$3$]),(137,28,[两种取值]),(137,55,[两种取值])))
#figcap("图 13E-1")[上排的表是 $e_0 tensor e_0 tensor e_0+e_1 tensor e_1 tensor e_0$。下排把第二项换成 $e_1 tensor e_0 tensor e_1$。]

两张表都可以写成两项简单张量之和。把 $A$ 单独切出来，矩阵秩都是 2，所以两张表的张量秩恰好都是 2。换成第 6 章的平面谱值，上排为 1，下排却是 3。

若你交给我的是一个三人共用的二值号码，两张表确实都只需这一个号码。只要让不参加的人把两个基向量都送到 $e_0$ 即可。若你交给我的是一批两人之间的线，我得先问清楚，线接在哪两个人之间。

张量秩和谱值在这道题里给出了不同的比较结果。我们能否从一种比较推出另一种？又该在什么时候把地点的位置考虑进去？

#dsec("E",2,[怎样把两种问法写进同一个式子])

取平面上的有限地点集 $S$，至少有两个点。沿用第 6 章的约定，在复数上计算张量秩 $R(T)$。若允许一次把同一个号码发给所有人，这个号码至少要有几种取值？

假如有 $m$ 种。各地把基向量 $e_j$ 各自送到某个向量 $v_(X j)$，结果就是
$ sum_(j=1)^m prodt_(X in S) v_(X j). $
每一项都是简单张量。反过来，给你这样一个分解，照着每项的因子规定各个基向量的去向就行了。所以非零表所需的最小取值数正好是 $R(T)$。

现在把这同一个转换交给整平面谱系统估价。限制不能增加读数，故非零的 $T$ 满足
$ P(T)≤Δ(S) log_2 R(T). $

这个不等式还可以倒过来用。若能算出 $P(T)$，两边除以 $Δ(S)$，就得到张量秩对数的一个下界。图 13E-1 中 $Δ(S)=3$，上排给出 $1/3$，下排给出 1。上排要想算得更准，可以把 $B$ 移到 $C$ 近旁。因为我们只在问秩，挪动地点没有改变表中的任何数。

#sub[换成一张近似表]

若要求近似，先写 $Y=Z+G+L$，再来问 $R(Z)$ 最小是多少。对每个合格的 $Z$，上面的式子都成立。但不能把右边换成 $R(Z)$，左边却擅自写成 $P(Y)$。把 $P(Y)$ 和 $P(Z)$ 联系起来，正是主定理要做的事。

#note[把输出先乘 3 再除以 3，两步都不影响秩和谱值。可是单独用除以 3 这一步，就能把整数 1 变成不合格的 $1/3$。给定分母条件时，要逐格检查最后交付的表。]

#fresh()
#sub[同一个三角形，三种最低要求]

在单位正三角形上让三人共享同一个 $N=2^n$ 值号码，目标记为 $Y_n$。这等于同时共享 $n$ 个独立比特。先把不许有误差的答案写出来。

#tab3(3,[提供的资源],[计量办法],[所需的量],
[全体共享号码],[取值数的对数],[$n$],
[按平面谱值计价],[半周长乘位数],[$3n/2$],
[只准用两人线],[逐线加总费用],[至少 $3n/2$])
#figcap("表 13E-1")[取 $n=1$，允许辅助点，精确做出目标的一组线最少要花 $sqrt(3)$，见第 13C.3 节。]

第一行的上界来自把 $N$ 个对角格逐个写出，下界来自任意一次单点展平。第二行来自第 6.8 节。第三行由限制单调性得到。请留意末行那个“至少”。即使第二行的谱值已经算得分毫不差，第三行的最优布线仍得另找。

从现在起允许双误差。每回事先给定两个整数 $b_n≥0,q_n≥1$，要求
$ Y_n=Z_n+G_n+L_n, quad ε_n=norm(L_n)_F/sqrt(N)→0. $
其中 $Z_n$ 逐格至多用 $b_n$ 位二进制小数，$G_n$ 逐格是 $2^(q_n)$ 的整数倍。除极限条件外，不另指定误差趋零的速度。

先问第一行平均每份还要多少位，再问第二行。譬如一张表能由 8 项简单张量相加得到，把它连做十份便有 $8^10$ 项。如果把十份放在一起，另找了一张合格的近似表，只须 $2^25$ 项，那么十份共花 25 位，平均每份花 2.5 位。这里是先取对数，再除以份数。

两地的办法能不能照搬？那里只须对准矩阵的行号和列号。现在要让三个下标恰好相同，试着凑指数时，麻烦就来了。

#dsec("E",3,[三人中暂时请走一人])

先试最省事的办法。固定 $C$ 的号码为 1。只剩目标中的一个对角格，矩阵秩只有 1。我们希望留下整个 $I_N$，所以应当把 $C$ 的所有切片加起来。第 13C.8 节已经碰到过这个困难，误差同号时也会跟着加起来。

让 $C$ 对每一片独立选正负号 $s_k$，再由 $A$ 把第 $i$ 行乘 $s_i$。于是任意一张表 $T$ 变成矩阵
$ T'_(i j)=s_i sum_(k=1)^N s_k T_(i j k). $
目标的对角线上，每个 1 乘了两次相同的符号，恰好恢复 $I_N$。所有系数都是整数，整除和分母条件都能保住。

还有误差。把一个格子的平方展开，外面的 $s_i^2$ 等于 1，里面 $s_k s_l$ 在 $k≠l$ 时平均为零，得到
$ EE abs(L'_(i j))^2=sum_k abs(L_(i j k))^2. $
逐格相加，至少有一种选法使 $norm(L')_F≤norm(L)_F$。每一回都固定这样一种选法。目标范数仍为 $sqrt(N)$，相对误差没有增加。

#sub[这一步保住了多少]

记 $B_n=1+b_n/q_n$，$A_n=max(0,n-log_2 B_n)$。第 13A.4 节告诉我们，充分大时 $log_2 rk(Z'_n)≥A_n-1$。每项简单张量至多给出一个秩一矩阵，故
$ log_2 R(Z_n)≥A_n-1. $

同一次收缩是局部线性操作。$C$ 只留一个固定向量，$A,B$ 相距 1，故 $P(Z_n)≥P(Z'_n)=log_2 rk(Z'_n)$。这一次也只能给出 $A_n-1$。让 $C$ 退出以后，三角形的半周长从 $3/2$ 变成了 1。

#dsec("E",4,[能否用一项同时照顾许多对角格])

先把位数的限制放到一旁。想做一张简单张量，使得对角格上恰好等于 1，其余格子或是很小，或是很大的 2 的幂。后两种数恰好可以分别交给 $L$ 和 $G$ 处理。

两地时我们曾让两个指数互为相反数。现在有三地，不妨让前两人使用同一套指数，第三人把这套指数各乘以 $-2$。给每个号码 $i$ 另编一个整数 $a_i$，令
$ Z_(i j k)=2^(t a_i) 2^(t a_j) 2^(-2t a_k), quad t≥1 "为整数". $
三个因子各用一个下标，的确只花了一项。对角格的总指数为零。还有哪些格子也会等于 1？

先用三个号码，编成 $0,1,2$。只看 $k=2$ 那一片，也就是第三人用编码 1 的情形。下表在每一格填的是总指数除以 $t$ 后的数。请数数看，有几个零。

#align(center,[$ mat(-2,-1,0;-1,0,1;0,1,2) quad quad mat(-2,-1,1;-1,0,2;1,2,4) $])
#figcap("图 13E-2")[左边依次用 $0,1,2$，右边把最后一个编码改成 3。两边的行号和列号仍从 1 到 3。]

左边的右上角来自 $0+2-2 dot 1=0$。我们希望那一格为 0，实际却填了 $2^0=1$，把 $t$ 增大到一万也没有用。右边这一格变成 $2^t$，只要 $t≥q_n$ 就可归入整除误差。

还要查其余两片。最小数不能是另外两个数的平均值，最大数也不能。因此 $0,1,3$ 确实可用。一般要求就是编码各不相同，且没有三个不同的数构成等差数列。

#fresh()
#sub[给这个办法算一遍账]

为了能分成大小相同的块，试用四个号码，取编码 $0,1,3,4$。检查可能的中项 1 和 3，另外两个不同的数都凑不出所需的和 2 或 6。取 $n=3$，即 $N=8$，把号码分成前四个和后四个。各块都从头使用同一套编码。

#tab3(3,[三个下标的位置],[填入 $Z$ 的数],[用几项],
[都在前半],[$2^(t(a_i+a_j-2a_k))$],[一项],
[都在后半],[同样的公式],[一项],
[跨越两半],[0],[无需另加])
#figcap("表 13E-2")[把每块的三个因子各自在块外补零，再将两项相加。跨块的格子在每一项里至少有一个因子为零。]

设 $q=5$。取 $t=6$。总指数最低是 $-8t=-48$，所以 $b=48$ 就够。正指数至少为 6，逐格把 $-Z$ 记到 $G$ 上。负指数处把 $-Z$ 记到 $L$ 上。八个对角格不必修正。如此便有 $Y=Z+G+L$，请注意两次负号。

负指数处每格至多 $1/64$。粗略地把全部 $8^3$ 格都按这个数算，得到
$ norm(L)_F/norm(Y)_F≤sqrt(8^3)/64 dot 1/sqrt(8)=1/8. $

原来要写八个简单张量，现在写两个就行。能否只写一个？对这张已经造好的 $Z$ 不行。每块只取第一个下标，即三地都仅保留号码 1 和 5，便得一个二值共享表。它的秩是 2。因此刚才两项已经最少。

若问是否另有一张合格的一项表，这个论证就答不上来了。这和第 13D 章末尾碰到的是同一件事。

#fresh()
#sub[按块大小写出通式]

一块若能装下 $2^r$ 个号码，就能省下 $r$ 位。这里 $0≤r≤n$，因为原来有 $2^n$ 个号码，现在要分成 $m=2^(n-r)$ 块。设已有 $2^r$ 个合用的编码，都在 $[0,M]$ 里。

该怎样选 $t$？正指数至少为 $t$，所以要 $t≥q_n$。负指数处每格至多 $2^(-t)$，按刚才的粗算法，相对误差至多为
$ sqrt(N^3) 2^(-t)/sqrt(N)=2^(n-t). $
取 $t=n$ 只得到 1，取 $t=2n$ 就降到了 $2^(-n)$。所以以下选 $t=max(q_n,2n)$。最坏的负指数不低于 $-2t M$，还要查 $b_n≥2t M$。

#result("分块构造")[若上面的位数足够，就能造出一张表，满足
$ ε_n≤2^(-n), quad log_2 R(Z_n)=n-r, \
P(Z_n)=3/2(n-r). $]

最后一个等号也能直接证明。$m$ 项分解使三人共享 $m$ 值号码足以生成这张表。反过来，每块只留一个相同的代表，跨块处全为零，块内保留的是一个对角格，正好得到 $m$ 值共享表。两个方向都是局部映射，谱值相同。

#sub[编码太长怎么办]

可惜手头只有四个编码。若想装下 $2^r$ 个号码，试用 $1,2,4,8,…$。它们当中确实没有三项等差，可是最后一个就到了 $2^(2^r-1)$。而光是把 $2^r$ 个不同的非负整数摆下，只需走到 $2^r-1$。能否把最大编码压到接近后者的地步？

#dsec("E",5,[让编码短一些])

先试一个很小的例子。用四进制，每位只写 0 或 1。两位数连同前面的零，共有 $00,01,10,11$，化成十进制是 $0,1,4,5$，与第 13E.4 节的 $0,1,3,4$ 稍有不同。若两数相加等于第三个数的两倍，因为没有进位，每一个数位上都有 $x+y=2z$。而 $x,y,z$ 只准取 0 和 1，所以三者相同。

照此做 $r$ 位，得 $2^r$ 个数，最大数小于 $4^r$。我们想让最大数的二进制位数从 $2r$ 降到只比 $r$ 多一点。哪里浪费了位置？每两位二进制数只用了一位。改用更大的进制，例如十六进制，每位允许写 0 到 7，就能用四位装下三位的信息。

不进位仍然有保证。可是 $1+3=2 dot 2$，一个数位上就会出错。怎样再筛一次？

#sub[看三个两位数]

把每位当成一个坐标。下表中，第一行和第三行逐项取平均，正好得到第二行。请算最后一列，看看要是只许取同一个平方和，中间一行会不会混进来。

#tab3(3,[第一位],[第二位],[平方和],
[$1$],[$3$],[$10$],
[$2$],[$2$],[$8$],
[$3$],[$1$],[$10$])
#figcap("表 13E-3")[两端平方和相等，正中的数却被排除了。十六进制下这三个数分别是 19、34 和 49。]

只要两端不同，这种差距就一定出现。把各位写成向量 $u,v$，展开平方得
$ norm((u+v)/2)^2=(norm(u)^2+norm(v)^2)/2-norm(u-v)^2/4. $

#fresh()
#sub[筛过一遍，还够不够用]

假设有 $h$ 位二进制数可填到一个数位里，再空出一位防止进位，底数就是 $2^(h+1)$。暂用 $d$ 个这样的数位。全部 $2^(h d)$ 种填法按平方和分组，平方和从 0 到 $d(2^h-1)^2$，至多有 $d dot 2^(2h)$ 组。最大一组至少有
$ 2^(h d)/(d dot 2^(2h))=2^(h(d-2))/d $
个数。按上页的恒等式，这一组没有三项不同的等差数。

现在才来选 $h,d$。我们希望 $h d$ 接近 $r$。空位要花 $d$ 位，分组又大约花 $2h$ 位。让二者都与 $sqrt(r)$ 差不多，就不会有一项单独吃掉 $r$ 的固定比例。试取
$ h=ceil(sqrt(r)), quad d=h+5, quad r≥1. $

为什么多取五位？分组先扣两位，还要除以 $d$。余下三位提供 $2^(3h)$ 倍的选择，足以抵消 $h+5$。当 $h=1$ 时 $8≥6$，以后左边每步乘 8，右边只加 1。因此最大组至少有 $2^(h^2)≥2^r$ 个数。

#result("可用的最大编码")[从最大组中任选 $2^r$ 个数就够。每个数都小于
$ 2^((h+1)(h+5))≤2^(r+8sqrt(r)+12). $
末步把 $h$ 放大成 $sqrt(r)+1$ 再展开。]

这就是第 20 章会再用到的贝伦德构造。这里从希望节省的位数 $r$ 往回选参数。真要给四个号码编数，请仍用上节的 $0,1,3,4$。这个一般估计在小数目下十分宽松。

#dsec("E",6,[每一份究竟能省下多少位])

举例说，假定 $q_n=1$，$b_n=2^floor(n/2)$。第 13E.3 节说，平均每份至少要留下约半位。要逼近这个数，分块时就得让 $r$ 接近 $n/2$。直接取 $r=floor(n/2)$ 能行吗？

先看看我们已经证明的充分条件。取 $t=2n$，想让 $2t M≤b_n$，用刚才的最大编码来保证，就需要
$ r+8sqrt(r)+12+log_2 (4n)≤floor(n/2). $
直接代入当然过不了。既然只希望 $r/n$ 趋近 $1/2$，把头一项往下调，给后面的项留出位置就行。

#sub[一般情形也照这个办法]

令 $u_n=log_(2)(1+b_n/q_n)$。注意 $t=max(q_n,2n)≤2n q_n$，所以只要
$ 4n M≤b_n/q_n=2^(u_n)-1. $
方便起见，令 $4n M≤2^(u_n-1)$，并要求 $u_n≥1$。这样就把末尾减去的 1 也照顾到了。又因 $r≤n$，把所有额外开支都按 $n$ 算，记
$ c_n=8sqrt(n)+13+log_(2)(4n). $

现在就按下面的式子选取块的大小。
$ r_n=max(0,floor(min(n,u_n)-c_n)). $
若 $r_n≥1$，必有 $r_n+c_n≤u_n$。把 $c_n$ 展开，便得上面所需的界。若 $r_n=0$，不用编码，照抄原表，误差为零。

#note[这里有两处有意多留了余量。一处用 $n$ 替换了根号里的 $r$。另一处在 $u_n$ 远大于 $n$ 时，仍从 $n$ 中扣除 $c_n$。我们只要最后每份多花的位数趋于零。]

#fresh()
#sub[把上界、下界和各自的量词放在一起]

记 $A_n=n-min(n,u_n)$。把一个数向下取整，至多损失一位。若取整后还是负数，换成 0 只会增大 $r_n$。因此
$ n-r_n≤A_n+c_n+1. $

给定任意一列合格的近似，只要 $n$ 充分大，收缩给出的下界就成立。要证明上界，只须找出一列近似。上页已经逐块写出了它的各个分量。把两种估计合在一起。

#result("三人共享号码的秩")[给定整数 $b_n≥0,q_n≥1$，在第 13E.2 节的误差条件下，
$ log_2 R(Z_n)≥A_n-1 quad "（每列最终都成立）", \
log_2 R(Z_n)≤A_n+c_n+1 quad "（有一列处处成立）". $
若 $u_n/n→λ$，则 $(log_2 R(Z_n))/n$ 所能达到的最低极限为 $max(0,1-λ)$。]

末句这样读。任一列的下极限都不小于这个数。对刚才构造的那一列，两个估计都适用。除以 $n$ 后，因 $sqrt(n)/n$ 和 $log_(2)(n)/n$ 都趋于零，两边夹出同一个极限。因此确有一列能达到它。

回头看开头的例子，$floor(n/2)≤u_n≤floor(n/2)+1$，所以平均每份能从一位降到半位。若 $b_n/q_n=n^4$，则 $λ=0$，平均连固定的百分之一位都省不下来。第三个人的加入增加了构造的难度，却没有改变第 13A.4 节的这个极限。

#note[不能把“最终”删掉。在指定的某一回把 $Z_n$ 换成 0，令 $L_n=Y_n$，其余各回不动，仍然有 $ε_n→0$。极限条件本身限制不了预先指定的单独一回。]

#dsec("E",7,[秩已经算准了，几何问题还差多少])

仍假设 $u_n/n→λ$，记 $ρ=max(0,1-λ)$。有人提议，把刚求出的答案乘 $3/2$，这不就是三角形的答案吗？

先找找这个乘法在哪里成立。对我们造出的分块表，每块恰好贡献一项，块与块互不混杂。从每块各取一个代表就能恢复共享号码，所以对这列特定的表，确有
$ P(Z_n)/n→3ρ/2. $

但是，对别人交来的表，你到哪里去找那些互不混杂的块？第 13E.2 节只给出 $P(Z_n)≤3/2 log_2 R(Z_n)$。即使知道秩很大，也不能就此断定谱值很大。第 13E.3 节向另一个方向估计，能保证的是每列都有
$ liminf_(n→∞) P(Z_n)/n≥ρ. $

现在两端都能处理。若 $λ≥1$，两个数都是 0。若 $b_n/q_n→0$，则 $λ=0$，下界只有 1，不过可以直接请第 13.5 节帮忙，把下界提高到 $3/2$。取原表便能达到它。

#sub[夹在两端中间的一道题]

取 $b_n=q_n=1$。现在 $u_n=1$，所以 $ρ=1$。第 13.5 节却要求比值趋于零，不能照搬。不妨试一试，有限份数的第 13.2 节能不能给出比 1 更好的下界？

先算最麻烦的一项。把任意一张误差表的三个下标都送到正三角形的重心。每条路长 $1/sqrt(3)$，每个下标有 $n$ 位，因此第 13D 章的单点办法给出
$ K_G,K_L≤(sqrt(3)-3/2)n. $

#fresh()
#sub[把误差项逐个留下来]

令 $d=sqrt(3)-3/2$，$α_n=log_(2)(1+3ε_n)$。现在 $β_n=1/2$，$θ_n=1/2-α_n$。因为 $ε_n→0$，只要 $n$ 充分大，分母 $θ_n$ 就是正的。把上页算出的费用代到第 13.2 节，再除以 $n$，得到
$ P(Z_n)/n ≥ 3/2- ((α_n+1/2)d+3/(2n) log_2 3)/(1/2-α_n). $
熵按三个位置的最大值 $log_2 3$ 估计。分子中的 $α_n d$ 和最后一项都趋于零。还剩 $d/2$，要除以同样趋于 $1/2$ 的分母。于是
$ liminf_(n→∞) P(Z_n)/n≥3/2-d=3-sqrt(3). $

这个数约为 1.268。下图表示目前用书里的方法能把最低可能的下极限限制在哪一段。请特别看第二次估计排除了哪些数。

#sketch(290,93,((21,35,269,35,gray),(21,61,154,61,gray),(154,61,269,61,warm),(21,28,21,69,gray),(269,28,269,69,gray),(154,32,154,69,gray)),
((21,35),(269,35),(154,61,warm),(269,61,warm)),
((15,9,[$1$]),(254,9,[$1.5$]),(129,72,[$3-sqrt(3)$]),(51,40,[排除]),(186,40,[仍待比较])))
#figcap("图 13E-3")[上排只用一次收缩。下排橙段是进一步估计后留下的范围。右端有例子，左端只有不等式。]

#note[*本书的研究题*　仍取 $b_n=q_n=1$。能否找出一列近似使下极限严格小于 $3/2$？或者证明办不到？这里只说明本章的两种方法在何处停住，并未断言文献中无人解决此题。]

#dsec("E",8,[七个地点，十三条线])

最后来看一道确实在研究文献中提出的问题。先弄清它问的是哪一种代价，然后看看算术条件能给出什么信息。

左边五个点，两两都连一根二值线。右边另画一个三角形，和左边共用一个点 $c$。请沿着每条线看两端的颜色，数数有多少条线的端点颜色不同。两线只在图上交叉，没有圆点的地方不增设地点。

#sketch(282,132,((30,32,30,101),(30,32,100,12),(30,32,100,121),(30,32,155,67),(30,101,100,12),(30,101,100,121),(30,101,155,67),(100,12,100,121),(100,12,155,67),(100,121,155,67),(155,67,245,22),(155,67,245,111),(245,22,245,111)),
((30,32,warm),(30,101,warm),(100,12,sea),(100,121,sea),(155,67,sea),(245,22,warm),(245,111,warm)),
((6,22,[$a_1$]),(6,97,[$a_2$]),(108,0,[$a_3$]),(108,110,[$a_4$]),(151,72,[$c$]),(254,12,[$b_1$]),(254,105,[$b_2$])))
#figcap("图 13E-4")[这是一幅连接图，线的长短暂时不计。橙色与青色表示切割的两侧。]

左边共有 $5 dot 4/2=10$ 条，右边有 3 条。设左边五点有 $j$ 个涂橙色，恰好切到 $j(5-j)$ 条，至多 6 条。右边至多切到 2 条。图中的涂法使两个最大值同时取到，所以这张图的最大切割数为 8。

记全部十三条线的张量积为 $T$。做 $n$ 份时，刚才一刀切断 $8n$ 个比特，切割秩为 $2^(8n)$。逐个写出所有号码组合，又只需 $2^(13n)$ 项。于是
$ 8≤1/n log_2 R(T^(tensor n))≤13. $

#fresh()
#sub[把图上的点随意移动，能越过 8 吗]

仍在复数上取秩。记 $τ$ 为上页中间一项的极限。极限存在，因为把两份分解相乘，项数相乘，取对数后得到次可加数列。也可固定块长 $k$，写 $n=j k+r$，$0≤r<k$。记 $a_n=log_2 R(T^(tensor n))$，约定 $a_0=0$，则
$ a_n/n≤j a_k/n+13r/n. $
固定 $k$ 令 $n$ 增大，上极限至多 $a_k/k$。对 $k$ 取下确界，又没有一项能低于这个下确界，这就证明了存在性。

试把七个地点放进平面，按第 13E.2 节来估计 $τ$。分子是十三条线的长度之和，分母是七点凸包的半周长。能不能把分子拉得足够长、把分母压得足够小，使这个商超过 8？

固定一个投影方向。把七点投到直线上，在最左、最右的投影之间移动一刀。每两处相邻投影间，横跨这一段的线至多有八条。逐段乘上段长并相加，就有
$ sum_"各边" "投影长度"≤8 dot "七点的投影宽度". $
按第 13B.1 节对方向积分，两侧带着相同的系数，得到
$ sum_"各边" "边长"≤8Δ(S). $

而且 8 可以任意逼近。把两种颜色的点各自聚到相距 1 的两小段上，保持七点互异且共线。小段缩短时，八条跨色线的长度趋于 1，其余趋于零，半周长趋于 1。

所以用平面重新摆放七个点，再把总线长除以半周长，这种办法已经用到了极限。它给出 8，仍不能说 $τ=8$。要证等号，还欠一个相应的分解上界。

#fresh()
#sub[什么是文献中的问题，什么是我们加的条件]

文献 [12] 第 33 页，定理 8.15 之后，作者特意说明上面这张图的 $τ$ 仍待确定。文中还给出了依赖另外几项结果的更窄估计。这是该版本对问题的记录。书里刚刚证明的 $8≤τ≤13$ 只用了初等方法。

#sub[加上算术条件以后]

把图上的二值线仍看作十三个独立号码。现在每回近似 $T^(tensor n)$，要求第 13.5 节的 $b_n/q_n→0$ 和 $ε_n→0$。若把允许的近似表都考虑在内，记
$ σ=inf_((Z_n)) liminf_(n→∞) (log_2 R(Z_n))/n. $
这里先固定符合要求的位数序列，对每一列近似求下极限，再对所有合格的列取下确界。取零误差就得到 $σ≤τ$。

反过来，仍用图 13E-4 的切割。第 10.10 节说，近似表的这次切割秩至少为
$ 2^(8n) (1-ε_n^2) (1-log_(2)(1+ε_n/sqrt(1-ε_n^2))/q_n)/(1+b_n/q_n). $
$2^(8n)$ 后面的整个因子趋于 1，最终超过 $1/2$。取对数再除以 $n$，得到 $σ≥8$。合起来便是
$ 8≤σ≤τ≤13. $

#note[*再想一步*　若能证明 $τ=8$，这条不等式就会同时确定 $σ$。若只证明 $σ=8$，能否得到同样的结论？还不能。反过来，若能把 $σ$ 的下界提高到严格大于 8，就连精确问题也得到改进。]

这一回读到一个算术近似的结论，你可以先把误差都取成零，看它会顺便解决什么精确问题。若精确问题本身还没有着落，就知道提议中的哪一步值得格外仔细地检查了。

#fresh()
#sub[本章结论与证明范围]
#scope("书内证明","s13E.3",[13E.3–13E.6　三人共享号码的秩])[随机符号收缩给出下界，借助无三项等差数列的分块构造得到同阶上界。精确确定的是 $(log_2 R(Z_n))/n$ 的最低极限。]
#scope("引用","s13E.7",[13E.7　单位正三角形上的谱值])[采用第 6.8 节的定价和第 13.2 节的主定理。$b_n=q_n=1$ 时本章只给出范围。]
#scope("未决问题","s13E.8",[13E.8　七点图的渐近秩])[文献 [12] 第 8 节定理 8.15 后讨论的是 $τ$。本章另加双误差条件定义 $σ$，书内证明两者的初等界和这类平面估计的局限。]

#sub[自己动笔　·　基础计算]
#drill("13E",1,false)[图 13E-1 中把 $B$ 移到 2，另外两人不动。算两张表的秩、谱值以及谱值除以半周长的商。]
#drill("13E",2,false)[用编码 $0,1,3,4$，取 $q=5,t=6$。第三人用编码 3，前两人分别用编码 0 和 4 时，$Z$ 里填什么？误差记在哪一项？第三人改用编码 1 呢？]
#sub[概念辨析]
#drill("13E",3,false)[第 13E.3 节中，每一回都可以自由挑选使误差小的符号。能否让 $G,L$ 分别选各自最有利的符号？若固定全用正号，举一张误差表说明范数可能变大。]
#drill("13E",4,false)[设 $u_n/n→1$。第 13E.6 节能否保证有一列近似的秩最终一直等于 1？取 $q_n=1$，$b_n=2^(n-floor(sqrt(n)))-1$ 检验。]

#fresh()
#sub[方法选择]
#drill("13E",5,false)[设 $q_n=8,b_n=1$。求 $u_n/n$ 的极限。用第 13E.7 节的办法给出每份谱值下极限的一个下界，并与收缩所得的界比较。]
#drill("13E",6,false)[把图 13E-4 改成两个三角形，它们只共用一个点。求最大切割数。证明无论怎样在平面上摆放这五个互异的点，六条边的总长除以五点凸包的半周长都不超过这个数。]

#sub[独立证明]
#drill("13E",7,false)[给定 $m$ 个互不相交的块。每块各放一项非零简单张量，三个因子都只用本块的坐标。证明所得张量与三人共享 $m$ 值号码可以互相限制。每块是否一定要有一个非零的对角格？]
#drill("13E",8,false)[把三个人改成四个人，仍然共享 $2^n$ 值号码。试把总指数改成 $t(a_i+a_j+a_k-3a_l)$。证明第 13E.6 节有关秩的最低极限仍成立。]

#note[*第 8 题的提示*　要使前三个编码的和等于第四个的三倍时可以逐位比较，现在只空一位可能不够。每位允许填 $0$ 至 $2^h-1$，试用 $2^(h+2)$ 进制。筛选平方和时要用三个向量的平均。还要把 $N^3$ 格改成 $N^4$ 格重新计算误差。]
#drill("13E",9,false)[任取有限个顶点，至少两个，给每条边一个非负权。令 $K$ 为所有二分法中跨越两侧的边权和的最大值。证明把各点放在平面上，所有边的加权长度之和除以全体顶点的凸包半周长，所得商的上确界是 $K$。若不许两点重合，这个上确界是否一定能取到？试考察两条互无公共端点的边，各重 1。]
#go("13E")

#start(14,[绝对值与乘积公式])

第 13 章一面要求误差小，一面允许加上 $2^q$ 的整数倍。后者看起来可以很大。能否也用一种距离来表示这项要求？

若只知道除以 8 的余数，能区分 5 和 77 吗？两数都余 5，改成除以 16 才能分开。这是因为 $77-5=72=2^3 dot 9$。一个整数除以 $2^k$ 的余数恰由二进制的末 $k$ 位决定，不够 $k$ 位就在前面补零。两数的差能被 $2^k$ 整除，等价于这 $k$ 位完全相同。

我们希望相同的末位每多一位，距离就减半。请用这个约定核对后两行。

#align(center,table(columns:4,align:center,stroke:0.4pt+gray,inset:6pt,[两个数],[差的绝对值],[相同末位数],[新距离],[5，77],[72],[3],[$1/8$],[5，69],[64],[6],[$1/64$],[5，133],[128],[7],[$1/128$]))

例如 $69-5=2^6$，$133-5=2^7$。表里最后一对按普通距离最远，按新距离最近。对相同的两个数，任意多位都相同，规定距离为零。

#sub[前面整除误差的另一种说法]
若整数 $g$ 能被 $2^q$ 整除，它与 0 的新距离就不超过 $2^(-q)$。这解释了第 9 章为什么容许某些通常绝对值巨大的数充当误差。

能把这一定义推广到分数吗？若改用其他进制，哪些性质还能保留？

#fresh()
#sub[为什么要用素数作底]

先试四进制。对非零整数 $m$，设能连续除尽 $k$ 个 4，暂把它到 0 的距离定为 $4^(-k)$。例如 8 能除一次，距离为 $1/4$。32 能除两次，距离为 $1/16$。

第 9 章常要把误差乘上一个系数。我们希望能把两个因子各自到 0 的距离相乘，就得到积到 0 的距离。请先遮住表的最后一列，用前两列的数相乘，再揭开核对。

#align(center,table(columns:4,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[整数],[$2$],[$2$],[$2 times 2$],[按 4 计],[$1$],[$1$],[$1/4$],[按 2 计],[$1/2$],[$1/2$],[$1/4$]))
#figcap("表 14-1")[同样是 $2 times 2$，按 4 计算的距离不满足乘法公式。]

按 4 计算，两因子的距离相乘得 1，积的距离却是 $1/4$。原因是 4 可以分成两个 2，分别来自两个因子。换成素数 $p$ 就不会有这种情况。下页给出证明。

#sub[那分数该怎么办]
先按 2 计算。由 $8 times 1/8=1$，若要保持乘法公式，就得让 $1/8$ 到 0 的距离等于 8，恰为整数 8 到 0 的距离的倒数。

一般地，$b dot (a/b)=a$。这个等式决定了 $a/b$ 到 0 的距离。还要验证的是，若把 $a/b$ 改写成 $2a/(2b)$，结果不变。

#fresh()
#metadata(none)<ix-14.1-2>
#sub[素数整除一个积，为什么必定整除某个因子]

例如 5 整除 $3n$。怎样消去 3？不能说 5 整除 $3n$ 就可以先除以 3，那正是要证明的事。试把 3 的倍数和 5 的倍数相加，凑出 1。由 $2 times 3-5=1$，
$ n=2(3n)-5n. $
右边两项都是 5 的倍数，故 5 整除 $n$。

换成素数 $p$ 和整数 $m$，假定 $p$ 不整除 $m$。要照刚才的办法做，就得找整数 $u,v$ 使 $u m+v p=1$。怎样保证总能找到？

考察形如 $u m+v p$ 的正整数。这个集合含有 $p$，所以有最小的数，记为 $d$。用 $d$ 除 $m$，写成
$ m=q d+r, quad 0≤r<d. $
由于 $d=u m+v p$，余数 $r=m-q d=(1-q u)m-q v p$ 仍有要求的形式。若 $r>0$，它比 $d$ 小，矛盾。所以 $d$ 整除 $m$。同理 $d$ 整除 $p$，故 $d$ 只能是 1 或 $p$。后者与假设矛盾，于是 $d=1$。

若 $p$ 整除 $m n$，将 $1=u m+v p$ 两边乘 $n$，就得到 $p$ 整除 $n$。因此从两个非零整数中分别除尽因子 $p$ 后，剩下的两个数相乘也不再含因子 $p$。这就是乘积中素因子次数相加的依据。

#sec("14.2",[有理数的素因子次数])

分数到 0 的距离应当等于分子到 0 的距离除以分母到 0 的距离。拿 $x=-72/25$ 来试。把负号放在旁边，分子里有三个 2、两个 3，分母里有两个 5。用负指数记分母，得到

$ abs(x)=2^3 dot 3^2 dot 5^(-2). $

#result("定义 14.1")[对素数 $p$ 和非零有理数 $x$，把分子中因子 $p$ 的个数减去分母中的个数，记为 $v_p (x)$。规定 $abs(x)_p=p^(-v_p (x))$，并另定 $abs(0)_p=0$。这叫 $p$ 进绝对值。]

若 $a/b=c/d≠0$，则 $a d=b c$。由整数乘积中次数相加，$a$ 与 $d$ 中的次数之和等于 $b$ 与 $c$ 中的次数之和。移项后两种写法的次数差相同。刚才的 $x$ 满足

$ abs(x)_2=1/8, quad abs(x)_3=1/9, quad abs(x)_5=25. $

例如 $v_(5)(x)=-2$，故 $abs(x)_5=5^(-(-2))=25$。其他素数处的绝对值全为 1。

#sub[两个分数相乘]
分子相乘时次数相加，分母相乘也相加。相减后得 $v_p (x y)=v_p (x)+v_p (y)$。故

$ abs(x y)_p=abs(x)_p abs(y)_p. $

若有一个因子为零，最后这条等式直接成立。前面的次数公式暂时只对非零数使用。

// HISTORY 14
#fresh()
#metadata(14)<hist14>
#metadata(14)<padic>
#story([数学史　·　第 14 章],[为什么把很大的差看成很小],2)

要在纸上算出二分之一，写个小数就够了。可把题目稍改一下。找一个整数，把它翻倍，要求所得的数除以 5 余 1。再把 5 改成 25、125。能不能每回只添一位，已经写下的数字一个也不用擦？

先填 3，因为两倍是 6。下一位要添 5 的倍数。若写 $3+5t$，翻倍后减去 1，得到 $5(1+2t)$。要再多一个因子 5，就选 $t=2$。请你接着试。以下是本书设计的例子。

$ 3, quad 3+2 times 5=13, quad 13+2 times 25=63. $

这三个数离二分之一按通常距离越来越远。可是把它们翻倍再减去 1，差恰好是 5、25、125。按 5 进绝对值来量，原数与二分之一的距离依次为 $1/5,1/25,1/125$。分母里的 2 不改变读数。我们现在量得出每添一位究竟准了多少。两个数低位越像，差就越容易被高次幂整除。

十九世纪末，亨泽尔把研究函数的一种办法带进数论。研究函数在某点附近的情形，可以按离开该点的增量的一次、二次、三次幂往下展开。亨泽尔研究代数数时，改用一个固定素数的各次幂来展开。后来 Kürschák 用一种衡量大小的规则说明了这类展开的收敛性。

回看刚才的算式，五进制的末位是 3，接着向左写 2，再写 2。若两倍减 1 恰好是 $5^n$，添上 $2 times 5^n$ 后，这个差就成了 $5^(n+1)$。这样一直写下去有什么含义？第 14.6 节会用极限回答。

#cap[#link("https://www.deutsche-biographie.de/gnd118800337.html")[哈塞《亨泽尔传》]　#link("https://link.springer.com/article/10.1365/s13291-022-00262-8")[奥斯瓦尔德等《局部与整体原理百年》第 2 节]]

#fresh()
#metadata(14)<p14>
#story([人物　·　第 14 章],[旧书扉页上的日期和明信片上的问题],3)

我们怎么会知道，一个学生在哪一天买了一本旧书？

在哥廷根一家旧书店里，哈塞发现了亨泽尔的《数论》，当即买下。那本书后来到了数学家罗凯特手里。翻开扉页，哈塞亲笔写的名字旁边还记着日期，1920 年 3 月 20 日。两个月后，哈塞已经到马尔堡去跟这本书的作者学数学了。

同年 12 月 2 日，亨泽尔在给哈塞的明信片上提了个问题。大意是，逐个质数考察，再加上通常的实数这一边，还需要补上什么，才能从各处的消息回到有理数？哈塞后来写道，给他关键启发的正是明信片末尾的那个问句。

先试试本书这道小题。圆 $x^2+y^2=3$ 明明经过 $(sqrt(3),0)$。沿着圆走一圈，能找到横纵坐标都是分数的点吗？

把两坐标写成 $a/c,b/c$，其中 $a,b,c$ 是整数，$c>0$。若三者有公因子，先把公因子约尽。清掉分母，得

$ a^2+b^2=3c^2. $

右边有个 3。试把左边除以 3 看余数。平方只能余 0 或 1，两项的和要余零，就得各自余零。于是 $a,b$ 都是 3 的倍数，左边便能被 9 整除。再看右边，$c^2$ 能被 3 整除，连 $c$ 也得是 3 的倍数。这和刚才约尽了相矛盾。

只检查素数 3 就排除了所有有理数解。反过来，如果每一处都有解呢？回到清分母以前的方程。把左边的 $x^2+y^2$ 换成任意有理系数二次型，也就是用有理数作系数，把 $x^2,x y,y^2$ 这类二次项加起来，变量还可以更多。右边给一个非零有理数。哈塞在博士论文中证明，这类方程只要在实数和每个 $p$ 进数域中各有解，就一定有有理数解。各处甚至可以用不同的解。第 14.6 节会说明 $p$ 进数域是怎样得到的。

#cap[#link("https://perso.univ-rennes1.fr/alain.herreman/sources/Roquette_hist_valuation.pdf#page=18")[罗凯特《赋值理论史》第 18 至 20 页]　#link("https://link.springer.com/article/10.1365/s13291-022-00262-8")[奥斯瓦尔德等《局部与整体原理百年》第 3 至 5 节]]
// ENDHISTORY

#sec("14.3",[强三角不等式])

算 $24+40$。两项各有三个因数 2，和却有六个。再算 $24+16$。这次一项有三个，另一项有四个，结果有三个。哪些情形能多出因数？

例如 $24+40=2^(3)(3+5)$，括号里又有三个因子 2。换成 $24+16=2^(3)(3+2)$，括号里是一奇一偶的和，不再含有 2。先提出两项共有的因子，再看剩下的两项，便能说明这一区别。

#result("命题 14.2")[对任意有理数 $x,y$，
$ abs(x+y)_p<=max(abs(x)_p,abs(y)_p). $
当两项的 $p$ 进绝对值不等时，必取等号。]

*证明*　先设 $x,y,x+y$ 都非零。记 $k=min(v_p (x),v_p (y))$，提出共同的 $p^k$。例如 $x=1/6,y=1/4,p=2$ 时，$k=-2$，有 $x=2^(-2) dot 2/3$，$y=2^(-2) dot 1$。

一般地，提出 $p^k$ 后两项的次数都非负。约分后记为 $a/b,c/d$，分母都不含 $p$。于是
$ x+y=p^k (a d+b c)/(b d). $
分母 $b d$ 仍不含 $p$，故 $v_(p)(x+y)≥k$。因 $p^(-t)$ 随 $t$ 增大而减小，
$ abs(x+y)_p≤p^(-k)=max(abs(x)_p,abs(y)_p). $
若两项次数不同，$a,c$ 中恰有一个含因子 $p$，所以 $a d+b c$ 不含 $p$，上式取等号。若原来有一项为零，等号也成立。若 $x+y=0$，两项绝对值相等，左端为零。证毕。

#fresh()
#metadata(none)<ix-14.3-1>

#sub[为什么可以叫作距离]
一般说，距离须非负，且只有相同的点距离为零。交换两点，距离不变。最后，还要验证三角不等式，即经由第三点分两段计算，总长不小于直接算出的距离。

令 $d_p (x,y)=abs(x-y)_p$。前两条由定义得到，因为交换次序只改变差的符号。把 $x-z$ 写成 $(x-y)+(y-z)$，用命题 14.2，
$ d_(p)(x,z)&≤max(d_(p)(x,y),d_(p)(y,z)) \
&≤d_(p)(x,y)+d_(p)(y,z). $
第一行甚至只要两段中较长的那一段，所以称为*强三角不等式*。

#sub[怎样翻译回整除条件]
对整数 $m,n$ 和非负整数 $k$，
$ d_(p)(m,n)≤p^(-k) quad ⇔ quad p^k " 整除 " m-n. $
若 $m≠n$，两边都表示 $v_(p)(m-n)≥k$。若 $m=n$，差为零，两边仍成立。特别地，$m,n$ 除以 $p^k$ 所得余数相同，就说明它们在这个距离下足够接近。

#note[分数 $8/5$ 的 2 进绝对值是 $1/8$，但 $8/5$ 不在 $8 ZZ$ 里。把距离改写成整数整除条件时，先看对象是不是整数。]

#fresh()
#metadata(none)<ix-14.3-2>
#sub[画一次分组图，读出六段距离]

把 $1,5,9,13$ 写在数轴上，1 离 5 最近。改用 2 进距离，和 1 最近的还是 5 吗？与其逐对相减，不如先按余数分组。

下图从上到下，除数依次为 4、8、16。线表示一组数怎样分成小组，线段的长短没有意义。先从底部的 1 和 9 沿线向上找，在哪一层第一次相遇？再把 9 换成 5。

#sketch(296,123,((134,13,66,48),(162,13,230,48),(66,58,25,91),(66,58,107,91),(230,58,189,91),(230,58,271,91)),((25,91),(107,91),(189,91),(271,91)),((102,0,[除以 4 都余 1]),(38,46,[除以 8 余 1]),(203,46,[除以 8 余 5]),(22,97,[1]),(104,97,[9]),(185,97,[5]),(266,97,[13])))
#figcap("图 14-1")[最下一行的数都小于 16，除以 16 的余数就是它们本身。]

1 和 9 到除以 8 时仍在一起，除以 16 时分开，所以距离是 $1/8$。5 和 13 也是如此。若左右各选一个数，除以 4 时还在一起，除以 8 时就分开了，所以其余四段距离都是 $1/4$。

现在只留下 $1,5,9$。两条边长 $1/4$，另一条长 $1/8$。最长的边出现了两次。这个现象是偶然的吗？

若三个点之间有一段严格长过另外两段，把这条长边的两端看成起点和终点，经过第三点绕一次。第 14.3 节的强三角不等式说，长边不能超过另外两段中的较大者，立刻矛盾。所以最长距离必定至少出现两次。

#note[因此若已知三个点间的两段距离分别为 $1/4$ 和 $1/8$，第三段就只能是 $1/4$。]

#sec("14.4",[乘积公式与整数下界])

仍取 $-72/25$。通常的绝对值记作 $abs(x)_infinity$。让它和刚算过的三个读数相乘，

$ 72/25 times 1/8 times 1/9 times 25=1. $

#result("乘积公式")[对于每个非零有理数 $x$，
$ abs(x)_infinity product_(p " 为素数") abs(x)_p=1. $]

*证明*　每个大于 1 的整数都可分解成素数的积。若它本身是合数，就拆成两个更小的正因子，反复分解直至全是素数。分解中 $p$ 出现的次数由 $v_p$ 唯一确定，这在第 14.1 节已证明。对分子、分母分别分解，就得到
$ abs(x)_infinity=product_p p^(v_(p)(x)). $
各素数处的因子恰好是相应因子的倒数，逐一相消即得。一个固定分数只涉及有限个素因子，余下的因子全是 1。

在本书的归一化约定下，通常绝对值对应*无穷处*，每个素数对应一个*有限处*，统称为有理数的*处*，记作 $v$。取对数得 $sum_v log_2 abs(x)_v=0$。要求 $x≠0$，因为零的对数没有定义。

#sub[从各素数处的绝对值估计通常大小]
设 $x$ 是非零整数，且 $abs(x)_2≤1/8$，$abs(x)_3≤1/9$。整数没有分母，其他有限处的绝对值都不超过 1。于是 $1≤abs(x)_infinity/(8 times 9)$，即 $abs(x)_infinity≥72$。取 $x=72$ 能达到。

若允许分母，$-72/25$ 就是反例。它在 5 处的绝对值为 25，所以上述推导只能给出下界 $72/25$。

#sec("14.5",[高度和公共分母])

同一个数写成 $72/25$ 和 $144/50$，分子分母的大小不同。怎样度量写出这个数需要多大的整数？乘积公式只给出 1，因为各处大于 1 的因子和小于 1 的因子刚好抵消。试试只保留大于 1 的因子。

#result("定义 14.3")[本节 $h$ 表示有理数的对数高度，与第 13 章的熵无关。定义
$ h(x)=sum_v log_2 max(1,abs(x)_v). $
若 $x=a/b$ 已约分，$b>0$，则 $h(x)=log_2 max(abs(a),b)$。]

*证明*　先设 $x≠0$。每个整除 $b$ 的素数都不整除 $a$，所以这些处有 $abs(x)_p=p^(v_(p)(b))$，其余有限处均不超过 1。前者相乘恰好等于 $b$。加上无穷处的贡献就有
$ h(x)&=log_2 b+log_2 max(1,abs(a)/b) \
&=log_2 max(b,abs(a)). $
对零用 $0/1$ 代入，两边都是 0。

#fresh()
#metadata(none)<ix-14.5-1>
#sub[各项分开计算，为什么会高估分母]

现在给你一列数 $(3/4,5/6,-7/3)$。要把它们同时写成整数除以一个数，最小正公分母是 12。对应的分子是 $9,10,-28$。因此同时记录分母和三个分子，最大绝对值为 28。

若把三个分母相乘，会得到 $4 times 6 times 3=72$。问题在于同一个素数的幂被重复计算了。整数 $d$ 能清去全部分母，当且仅当每个最简分母都整除 $d$。所以对每个素数取分母中出现的最高次数即可。例中只需 $2^2$ 和 $3^1$，相乘得到 12。

#sub[一张表的书写规模]
按文献 \[1\] 第 16.2 节的有理数域情形，对非空有限有理数表 $A$，设最小正公分母为 $d$，写

$ sizeop(A)=log_2 d+log_2 max(1,max_(a in A) abs(a)). $

本例中最大绝对值为 $7/3$，故 $sizeop(A)=log_(2)(12 times 7/3)=log_2 28$。分母只计一次。一般地，设 $a_j=b_j/d$，就有
$ sizeop(A)=log_2 max(d, max_j abs(b_j)). $
这个量同时反映公共分母与通分后分子的大小。第 17 章会讨论另一种高度，它允许整张表同时缩放。

#fresh()
#metadata(none)<ix-14.5-2>
#sub[第十一章的高度怎么变了]

把 $-13/8$ 写在纸上。有人说它的高度不超过 3。你照本节公式一算，得到 $log_2 13$，介于 3 和 4 之间。谁算错了？

先不要四舍五入，看看两次到底测了哪些数。

#align(center,table(columns:3,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[用处],[比较的数],[结果],
[第 11 章的系数界],[$13/8$ 与 $8$],[$2^3$ 够用],
[本节的对数高度],[$13$ 与 $8$],[$log_2 13$]))

用它乘一个误差项时，通常大小只会放大到原来的 $13/8$ 倍，整除性最多损失分母中的三位。于是第 11 章分别看通常大小和最简分母。要把这个数写在一张表里，却要容纳整数 13 和 8。这里量的是第二件事。

#sub[一个界能替另一个界作保证吗]

设 $x=a/b$ 是最简二进有理数，$b>0$。若第 11 章给出非负上界 $h_0$，我们知道 $abs(x)<=2^(h_0)$ 和 $b<=2^(h_0)$。相乘才得到 $abs(a)<=2^(2h_0)$，故本节的 $h(x)<=2h_0$。

反过来，若 $h(x)<=H$，则 $b<=2^H$，且 $abs(x)<=abs(a)<=2^H$，所以 $H$ 也是第 11 章可用的上界。

#note[试用 $15/4$。系数界最小可取 2，本节对数高度为 $log_2 15$，接近 4。只含这个数的表的书写规模也等于 $log_2 15$。]

#sec("14.6",[极限依赖所用的距离])

把 $1+5+25+125+ dots.h$ 的前 $n$ 项相加。第一项部分和为 1，随后是 6、31、156。它们离 $-1/4$ 越来越远吗？

$ S_n=(5^n-1)/4, quad S_n+1/4=5^n/4. $

通常距离是 $5^n/4$，随 $n$ 增大而增大。分母 4 不含因子 5，所以 5 进距离恰为 $5^(-n)$。例如要求误差小于 $1/1000$，因 $5^4=625<1000<3125=5^5$，从第 5 项起就符合要求。

#result("定义 14.4")[若对每个正数 $epsilon$，都能找到正整数 $N$，使 $n>=N$ 时 $abs(x_n-a)_p<epsilon$，就说 $x_n$ 在 $p$ 进距离下收敛到 $a$。]

一般地，任给 $ε>0$，先选正整数 $N$ 使 $5^N>1/ε$。对所有 $n≥N$ 就有 $5^(-n)≤5^(-N)<ε$。因此按 5 进距离，这列部分和收敛到 $-1/4$。

#sub[能否不预先知道极限]
若任给 $ε>0$，能选 $N$ 使所有 $m,n≥N$ 都有 $abs(x_m-x_n)_p<ε$，就称它为*柯西列*。收敛列一定是柯西列。事实上，若两项到极限的距离都小于 $ε$，由强三角不等式，两项之间的距离就小于 $ε$。

反过来，在有理数中，柯西列未必有有理数极限。把所缺的极限补齐叫作*完备化*。通常距离给出实数域 $RR$，$p$ 进距离给出 $QQ_p$。下面先证明有一个极限确实缺失，再说明怎样补上它。



#fresh()
#sub[有理数里真会缺一个极限吗]

要在有理数里解 $x^2=2$，平常会算 $1.4,1.41,1.414,...$。这些小数的平方越来越接近 2。改用 7 进距离，也能一位一位找吗？

第一位需要 $x^2-2$ 能被 7 整除。试出 $x_1=3$，因为 $9-2=7$。下一步若乱换一个数，连已经对上的第一位都可能丢掉。保留这一位就写成 $3+7t$。展开得

$ (3+7t)^2-2=7(1+6t+7t^2). $

要求多一个因子 7，只须 $1+6t$ 能被 7 整除。选 $t=1$ 得 $x_2=10$。再把 $10+49t$ 平方减 2，除以 49 后余下 $2+20t+49t^2$。因 $20$ 除以 7 余 6，这次取 $t=2$，得到 $x_3=108$。请比较表的末两列，哪一列决定保留几位，哪一列检验精度是否提高？

#align(center,table(columns:4,inset:5pt,stroke:none,fill:(x,y)=>if y==0 {pale},[步数],[新数],[新添的一位],[$x_j^2-2$],[1],[3],[3],[$7$],[2],[10],[$1 times 7$],[$2 times 49$],[3],[108],[$2 times 49$],[$34 times 343$]))

#fresh()
#sub[为什么每次都能继续]

*归纳假设*　已有整数 $x_j$，除以 7 余 3，且 $x_j^2-2=7^j b$，其中 $b$ 是整数。我们希望保留已有的 $j$ 位，再添一位 $t$，使平方与 2 的差被 $7^(j+1)$ 整除。于是试取 $x_(j+1)=x_j+7^j t$，其中 $0≤t≤6$。展开得到
$ (x_(j+1)^2-2)/7^j=b+2x_j t+7^j t^2. $
末项已被 7 整除。因为 $2 x_j$ 除以 7 余 6，右端与 $b-t$ 除以 7 的余数相同。取 $t$ 为 $b$ 除以 7 的余数即可。新数仍除以 7 余 3，归纳假设在下一步也成立。

*检验柯西条件*　若 $m>j$，把差写成
$ x_m-x_j=sum_(i=j)^(m-1)(x_(i+1)-x_i). $
每项都被 $7^j$ 整除，故 $abs(x_m-x_j)_7≤7^(-j)$。给定 $ε>0$，选 $N$ 使 $7^(-N)<ε$，再取 $m>j≥N$，就得到了所需的估计。

*排除有理数极限*　若它趋于有理数 $a$，则 $x_j^2-a^2=(x_j-a)(x_j+a)$ 趋于零，因为第二因子的 7 进绝对值至多为 $max(1,abs(a)_7)$。而 $abs(x_j^2-2)_7<=7^(-j)→0$。故 $abs(a^2-2)_7$ 不超过这两项误差中较大者，只能为零。于是 $a^2=2$，第 14.7 节将排除这种可能。

#fresh()
#metadata(none)<ix-14.6-3>
#sub[用数列表示还没有的数]

把每个有理数 $a$ 写成常数列 $a,a,…$。对刚才构造的数列，也允许直接用整列表示一个新数。这样做会有重复。例如 $1$ 和 $1+7^n$ 给出的两列，在 7 进距离下越来越近，理应表示同一个数。

固定素数 $p$。对两列有理柯西列 $(u_n),(v_n)$，规定当 $abs(u_n-v_n)_p→0$ 时，它们表示同一个数。这个规定可以传递，因为
$ abs(u_n-w_n)_p≤max(abs(u_n-v_n)_p,abs(v_n-w_n)_p). $
把代表同一个数的列归为一类，记作 $[u_n]$。怎样定义两类之间的距离？取
$ d([u_n],[v_n])=lim_(n→∞) abs(u_n-v_n)_p. $
右边是在通常的实数中取极限。它一定存在，因为由三角不等式，
$ abs(abs(u_n-v_n)_p-abs(u_m-v_m)_p)
≤abs(u_n-u_m)_p+abs(v_n-v_m)_p. $
右端随 $m,n$ 一起增大而趋于零。实数中的柯西列都有极限。把式中第 $m$ 项改成另一对代表列的第 $n$ 项，同样可知换代表不改变结果。

这样得到的距离仍满足强三角不等式，只需对有理数的强三角不等式取极限。它为零恰好表示两列属于同一类。下一步要核对原来缺失的极限是否真的补上了。

#fresh()
#metadata(none)<ix-14.6-4>
#sub[新加的数够不够]

若 $U=[u_n]$，把有理数 $u_j$ 看成常数列，就有
$ d(u_j,U)=lim_(n→∞) abs(u_j-u_n)_p. $
给定 $ε>0$，由柯西条件，可使所有充分大的 $j,n$ 满足右端取极限前的量小于 $ε/2$。固定这样的 $j$，让 $n→∞$，得到 $d(u_j,U)≤ε/2<ε$。所以 $u_j→U$。这里预留一半，是因为取极限时严格不等号可能变成等号。

若新空间里的 $U_j$ 又组成柯西列，逐个选有理数 $a_j$ 使 $d(a_j,U_j)<1/j$。由三角不等式，
$ d(a_j,a_k)≤1/j+d(U_j,U_k)+1/k. $
故 $(a_j)$ 是有理柯西列，已知它收敛到 $A=[a_j]$。由 $d(U_j,A)≤1/j+d(a_j,A)$，原列也收敛到 $A$。这就证明了完备性。

#sub[为什么可以在新空间中相乘]
有理柯西列的 $p$ 进绝对值有界。固定足够靠后的一项，往后的各项到它的距离小于 1，前面只剩有限项。设两列的绝对值都以 $C$ 为上界，则
$ abs(u_n v_n-u_m v_m)_p ≤ C max(abs(u_n-u_m)_p,abs(v_n-v_m)_p). $
这是把中间项 $u_n v_m$ 加进来再减去的结果。因此逐项相乘仍给出柯西列。换代表时用同样的估计，乘积也不变。

#fresh()
#sub[能否除以一个新加的非零数]

要定义 $1/U$，试取 $1/u_n$。有两个疑问。列中会不会有零？即使不为零，取倒数后会不会失去柯西条件？

由 $U≠0$，距离 $d(U,0)=r>0$。由于 $abs(u_n)_p→r$，充分靠后的项都满足 $abs(u_n)_p≥r/2$。因此从某项起可以取倒数，前面有限项任填有理数，不改变所代表的数。对足够大的 $n,m$，
$ abs(1/u_n-1/u_m)_p
=(abs(u_m-u_n)_p)/(abs(u_n)_p abs(u_m)_p)
≤4/r^2 abs(u_m-u_n)_p. $
所以倒数列仍为柯西列。把第二个数换成另一代表列的第 $n$ 项，同样得到两列倒数代表同一个数。它与原数相乘后，从某项起恒为 1。

逐项加减只要用三角不等式即可。结合律、交换律和分配律在每一项上成立，故对这些新数也成立。这样构造的数域就是 $QQ_p$。

在 $QQ_7$ 中，先前的 $x_j$ 已有极限 $U$。按逐项相乘的定义，$U^2=[x_j^2]$。因 $abs(x_j^2-2)_7≤7^(-j)$，这一类恰好是常数列 2 所在的类。因此 $U^2=2$。

#fresh()
#metadata(none)<ix-14.6-6>
#sub[同一条数轴上，为什么还要问两个数是否线性无关]

前面在两种距离下都遇到了方程 $x^2=2$。先回到通常的实数，试用第一章的办法给 $3+5sqrt(2)$ 写坐标。只用一个基向量 1 够不够？

如果可以乘任意实数，当然够。把 1 乘以 $3+5sqrt(2)$ 就得到了原数。不过，若想把计算交给一台只会处理分数的机器，这个办法等于把原来的难题又交还给它。

约定每次只许乘有理数。试用两个数 $1,sqrt(2)$ 作基向量，分别记下用了几倍，$3+5sqrt(2)$ 就能写成一对有理数 $(3,5)$。再加上 $2-sqrt(2)$，坐标变成

$ (3,5)+(2,-1)=(5,4). $

乘法怎么办？把括号乘开，暂时多出一项。由于 $sqrt(2)^2=2$，这一项仍可以合并到第一栏。

$ (3+5sqrt(2))(2-sqrt(2))=6+7sqrt(2)-10. $

乘积的坐标是 $(-4,7)$。四个输入数 $3,5,2,-1$ 都是有理数，计算中也没有用到根号的近似值。

在线性组合中，用来乘向量的数叫作标量。说“在有理数域上”时，标量只许取有理数。原来写得出的关系 $sqrt(2) dot 1-sqrt(2)=0$，现在第一项的系数不合要求了。

#note[要把这两栏当作坐标，还得证明同一个数不能有两种不同的填法。要让机器也能做除法，还得检查取倒数后是否仍只用这两栏。下面分别检查。]

#sec("14.7",[有理数的有限扩张])

把 $sqrt(2)$ 添到有理数中，允许四则运算。会出现什么？考虑 $a+b sqrt(2)$，其中 $a,b$ 有理。两数相乘时 $sqrt(2)^2$ 化成 2。除法只需考虑非零数的倒数。

$ (a+b sqrt(2))^(-1)=(a-b sqrt(2))/(a^2-2b^2). $

若分母为零且 $b$ 非零，则 $a/b$ 为正或负的 $sqrt(2)$。这不可能，因为若 $sqrt(2)=m/n$ 已约分，$m^2=2n^2$ 迫使 $m$ 为偶数，代回又迫使 $n$ 为偶数。若 $b=0$，分母为零又要求原数为零。因此这类数确实够用。

#result("定义 14.5")[本书的数域指包含 $QQ$ 的复数子域 $K$，并且把 $K$ 看作以有理数为标量的向量空间时，维数有限。这个维数称为扩张次数。子域包含 0、1，允许加减乘和除以非零元。]

刚才的例子记为 $QQ(sqrt(2))$。$1,sqrt(2)$ 张成全域，且有理系数关系 $a+b sqrt(2)=0$ 只允许 $a=b=0$。因此次数为 2。

#sub[到底往哪里添了一个根]
上节的极限放在 $QQ_7$ 里，这一页的正平方根放在实数里。两个地方都能解 $x^2=2$。如果把有理系数表达式里的 $sqrt(2)$ 全换成上节得到的根，加法和乘法的计算表仍旧成立。你在这里已经遇到了下一章要学的一个想法，同一套代数关系可以在不同的地方实现。

#fresh()
#tag[第 14 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","c14",[14.1–14.3 乘法与加法])[用最小正整数证明素数整除积的判据，再由通分推出强三角不等式和取等的充分条件。]

#scope("引用","p14",[人物史话　哈塞的局部与整体原理])[只讨论有理二次型，原理的历史及文献见人物页所引奥斯瓦尔德等第 3 至 5 节。圆的例子在书内证明。]

#scope("书内证明","s14.4",[14.4–14.5 乘积与高度])[由素因子次数导出乘积公式和公共分母算法。书写规模取文献 [1] 第 16.2 节的有理数情形。]

#scope("书内证明","s14.6",[14.6 完备化])[构造无有理数极限的 7 进柯西列。以实数的完备性为前提，用数列构造完备数域，核对距离和乘除法。]

#scope("书内证明","s14.7",[14.7 二次扩张])[给出倒数公式，由有理数中不存在 2 的平方根证明基的线性无关性。]

#v(12pt)
#sub[自己动笔　·　基础计算]

给每个分数留一行。第一栏写素因数的次数，第二栏写读数，最后一栏才记对数。遇到负指数时看一眼第一栏，你就能分清它来自分母还是来自绝对值定义中的负号。

#drill(14,1,false)[列出 $-18/35$ 的非 1 读数，验乘积公式，求高度。]
#drill(14,2,false)[把 $3/8,5/12,-1/6$ 写成同一最小正分母下的三个分数，算出这张表的 $sizeop$。]
#drill(14,3,false)[求 $1+4+ dots.h +4^(n-1)$ 的 2 进极限。距离严格小于 $1/256$ 最早从哪项开始？]
#fresh()
#sub[概念辨析]
#drill(14,4,false)[若 $abs(x)_3=9$，$abs(y)_3=3$，求 $abs(x-y)_3$。如果两个读数都是 9，结果还有唯一的值吗？]
#drill(14,5,false)[有人要把命题 14.2 右边的最大值改成较小值。请用 $x=9,y=3$ 检验，并指出原证明哪一步只够推出较大的读数。]

#note[*自查*　第 1 题把 1 以外的读数相乘，若得不到 1，先不要翻答案。把分数倒过来，逐项检查两张读数表中的同一栏是否互为倒数。第 3 题请写出最后一个不合格的下标。]

#sub[方法选择]
#drill(14,6,false)[$x$ 是非零有理数，已知 $abs(x)_2<=1/8,abs(x)_3<=1/9$，最简正分母不超过 10。求 $abs(x)_infinity$ 的最小值。只把上界 10 直接代入够吗？]
#drill(14,7,false)[找一个介于 0 与 80 之间的整数，它的平方除以 81 余 7。要求此数除以 3 余 2。请依次写出模 9、27、81 的解，并说明每次添上的是哪一位。]
#sub[独立证明]
#drill(14,8,false)[从分组图得到启发。若 $d_p (x,y)<=r$，证明满足 $d_p (z,x)<=r$ 的点，恰好也是满足 $d_p (z,y)<=r$ 的点。]
#drill(14,9,false)[用各处读数证明，对任意有理数 $x,y$，$h(x y)<=h(x)+h(y)$。举一个不取等号的例子。]
#drill(14,10,false)[若一列有理数在 5 进距离下同时趋于 $a,b$，证明 $a=b$。据此说明第 14.6 节的例子中为何能从平方的两个极限推出等式。]
#go(14)

#start(15,[数域的迹与有理逼近])

第 13 章要求近似表的每个数都能写成分母为 2 的幂的分数。现在有一张表，里面却出现了 $5+2 sqrt(3)$。把根号换号，得到 $5-2 sqrt(3)$。怎样利用这两个数得到有理数？

先试乘法，得 $25-12=13$。再试加法，得 10。两种运算都消去了根号。不过一张表常常是几张简单表的和。能否先对每张简单表做同样的运算，再把结果相加？

#sub[怎样把一个数写成两个有理数的组合]
按上章的方法，令 $K$ 为所有 $a+b sqrt(3)$ 组成的集合，这里 $a,b$ 是有理数。这样的写法唯一。若两种写法中 $b$ 不同，移项相除就会得到 $sqrt(3)$ 是有理数。可是若 $sqrt(3)=m/n$，其中 $m,n$ 互素，则 $m^2=3n^2$。由 3 是素数知 $3$ 整除 $m$，写 $m=3k$ 代回得 $n^2=3k^2$，又有 $3$ 整除 $n$，矛盾。

记 $x=a+b sqrt(3)$，其*共轭*为 $x'=a-b sqrt(3)$。因系数唯一，$x'$ 也唯一。刚才两种算法给出

$ tr(x)=x+x'=2a, quad N(x)=x x'=a^2-3b^2. $

若 $x≠0$，则 $x'≠0$，否则由表示的唯一性知 $a=b=0$。所以 $x^(-1)=x'/N(x)$ 仍在 $K$ 中。两个这样的数相加、相减、相乘也仍在 $K$ 中。因此 $K$ 是数域，写作 $QQ(sqrt(3))$，一组有理数基是 $1,sqrt(3)$。

#fresh()
#metadata(none)<ix-15.1-1>
#sub[把几张表先加起来，结果会变吗]
上页的 $tr(x)$ 叫作 $x$ 的*域迹*，$N(x)$ 叫作*域范数*。若把每一格都换成它的域范数，只要检查两个 1 相加，就会发现
$ N(1)+N(1)=2, quad N(1+1)=4. $
若改用域迹呢？设 $y=c+d sqrt(3)$，$r,s$ 是有理数。只取常数项的两倍，得到
$ tr(r x+s y)&=2(r a+s c) \
&=r tr(x)+s tr(y). $
这个等式逐格都成立。所以先把表相加再逐格取迹，和先逐格取迹再把表相加，结果完全相同。这里必须说清楚系数取自哪里。例如 $tr(sqrt(3) dot 1)=0$，而 $sqrt(3) tr(1)=2 sqrt(3)$。带根号的乘数不能随意移到迹的外面。

#sub[域范数保留了什么信息]
把 $x y$ 展开，含根号的一项变号就得到 $x'y'$。因此 $N(x y)=x y x'y'=N(x)N(y)$。域范数可能为负，例如 $N(sqrt(3))=-3$，不能用它衡量误差的长度。

若 $a,b$ 是整数且 $x≠0$，则 $a^2-3b^2$ 是非零整数。于是
$ abs(x')=abs(N(x))/abs(x)≥1/abs(x). $
例如 $x=2-sqrt(3)$ 时等号成立。第 15.3 节要让一个量很小，这个不等式说明，另一个量同时会变得很大。

#sec("15.2",[嵌入与矩阵的迹])

如果数域中出现好几个根号，先给哪些根号换号，哪些组合能相加，未必一眼看得出来。能不能只用有理数运算来算迹？固定 $x=a+b sqrt(3)$，考虑把 $y$ 送到 $x y$ 的映射。由分配律知它是有理数域上的线性映射。先算基向量的像。

$ x dot 1=a+b sqrt(3), quad x dot sqrt(3)=3b+a sqrt(3). $

把两列坐标并排，就得到矩阵

$ M_x=mat(a,3b;b,a). $

它的主对角线元素之和叫矩阵的迹，等于 $2a$。它的行列式为 $a^2-3b^2$。前面算过的两个数又出现了。对一般数域，可以用乘法映射的矩阵迹来定义域迹。

#sub[给根号换号为什么可行]
从数域到复数域的单射，若保持 1、加法和乘法，称为*嵌入*。由 1 连加得到正整数，再取相反数和商，可知每个有理数在嵌入下都不变。$sqrt(3)$ 的像的平方必须为 3，只可能是 $±sqrt(3)$。原样保留和给根号换号都符合要求。以乘法为例，

$ (x y)'=(a c+3 b d)-(a d+b c)sqrt(3)=x'y', $

其中 $y=c+d sqrt(3)$。在这个例子中，两个嵌入所得的数之和恰等于乘法矩阵的迹。

#note[对张量“逐格取域迹”，每一格都会留下一个有理数。对方阵“取矩阵迹”，最后只留下一个数。读下一节时先看清输出的形状。]

#fresh()
#metadata(none)<ix-15.2-1>
#sub[换一组基，主对角线上的数还一样吗]

用 $1,1+sqrt(3)$ 作新基。由于 $sqrt(3)=(1+sqrt(3))-1$，第一列变成 $(a-b,b)$。第二列该怎么算？先用旧坐标相乘，

$ x(1+sqrt(3))=(a+3b)+(a+b)sqrt(3). $

把 $sqrt(3)=(1+sqrt(3))-1$ 代入上式，常数项成为 $(a+3b)-(a+b)=2b$。所以新矩阵为

$ mat(a-b,2b;b,a+b). $

两个对角元都可能变，和却仍是 $2a$。回到第 2.16 节。若新坐标乘 $R$ 变回旧坐标，同一个线性映射的新矩阵就是 $R^(-1) M R$。

#sub[把末尾的因子挪到最前面]
对任意两个同阶方阵 $A,B$，把乘积的对角格展开，

$ tr(A B)=sum_i sum_j A_(i j) B_(j i)=sum_j sum_i B_(j i) A_(i j)=tr(B A). $

中间只交换了有限个数的相加顺序和两个数的相乘顺序。矩阵本身未必能交换。现在把 $R^(-1) M$ 看成一整块，把最后一个 $R$ 挪到最前面，就有

$ tr((R^(-1) M) R)=tr(R (R^(-1) M))=tr(M). $

因此只要计算的是同一个乘法映射，取域迹时选哪组有理数基都可以。

#fresh()
#metadata(none)<ix-15.2-2>
#sub[两个根号能用一个数来表示吗]

要研究同时含有 $sqrt(2)$ 和 $sqrt(3)$ 的数，能否找到一个 $t$，只用有理数和 $t$ 做四则运算，就把这两个根号都算出来？若能，以后只要弄清嵌入把 $t$ 送到哪里，两个根号的去向就都确定了。

试把两个数相加，取 $t=sqrt(3)+sqrt(2)$。要把和拆开，还缺两数的差。能不能用已知的和求差？

$ (sqrt(3)+sqrt(2))(sqrt(3)-sqrt(2))=3-2=1. $

所以差就是 $1/t$。把和与差相加、相减，得到

$ sqrt(3)=(t+1/t)/2, quad sqrt(2)=(t-1/t)/2. $

这就证明 $QQ(sqrt(2),sqrt(3))=QQ(t)$。等号左边指把两个根号都添入有理数后，允许四则运算所得到的全体数。右边有了 $t$ 就能算出两个根号，左边有了两个根号也能算出 $t$。

再找一个只含有理系数、以 $t$ 为根的方程。由 $t^2=5+2sqrt(6)$，把 5 移到左边再平方，得到

$ (t^2-5)^2=24, quad t^4-10t^2+1=0. $

#note[这次只找到了一个满足要求的方程。要断定四次已经是最低次数，还需要排除所有次数更低的有理系数方程。下一页就从“次数最低”这个要求入手。]

#fresh()
#metadata(none)<ix-15.2-3>
#sub[一般数域中，怎样由嵌入求迹]
下面把二次域中的等式推广一步。先说明这里引用的一条代数定理。*本原元定理*说，每个数域 $K$ 都能由一个数 $t$ 在有理数域上生成，即 $K=QQ(t)$。这个结论保证几个不同的根号可以合并处理。前面二次域的例子可直接取 $t=sqrt(3)$，不需要这条定理。一般情形需要用到有限扩张的可分性，本节不证明本原元定理。

先在 $1,t,t^2,…$ 中找第一个可由前面各项线性表示的数 $t^d$。由于数域的维数有限，这个过程必会停止。把等式移项，得到首项系数为 1 的有理系数多项式 $f$，次数为 $d$，且 $f(t)=0$。这样选 $d$，保证了两件事。

第一，$1,t,…,t^(d-1)$ 线性无关。用 $f(t)=0$ 降次，任意多项式在 $t$ 的值都落在这组数张成的空间中。这个空间还容许除以任意非零元素 $x$。因为乘 $x$ 是空间到自身的线性映射，核为零，有限维数下它的像就是全空间，故有 $y$ 满足 $x y=1$。这就证明了它是 $K$ 的一组基。

第二，$f$ 不能分成两个次数都较小的有理系数多项式的积。否则代入 $t$，至少一个因子为零，和 $d$ 的选择冲突。

我们接下来要把 $t$ 换成 $f$ 的各个复根。先要弄清它们有没有重根。

#fresh()
#metadata(none)<ix-15.2-4>
#sub[为什么每个复根恰好贡献一项]
由代数基本定理，$f$ 按重数共有 $d$ 个复根。若有重根，它也是导数 $f'$ 的根。对 $f,f'$ 做多项式带余除法，每次将原除数作为被除数，余式作为新除数，直至余式为零。公共根每一步都保留在非零余式中。最后一个非零余式反过来整除前面各项，因有根，次数至少为 1，又不超过 $f'$ 的次数 $d-1$，与上页第二点矛盾。因此有 $d$ 个不同的根 $t_1,…,t_d$。

任一嵌入必须把 $t$ 送到某个 $t_i$。反过来，把 $x=h(t)$ 送到 $h(t_i)$ 就给出一个嵌入 $σ_i$。理由是用 $f$ 降次不改变各根处的值，故加法、乘法都保留。非零数与其倒数的像相乘得 1，所以非零数不会变成零，映射是单射。

令矩阵 $V$ 的第 $i$ 行为 $(1,t_i,…,t_i^(d-1))$。它作用在 $x$ 的坐标列上，恰好给出全部 $σ_(i)(x)$。若 $V c=0$，以 $c$ 为系数列的次数小于 $d$ 的多项式有 $d$ 个不同的根。每个根都能提出一个一次因子，故只有零多项式才可能如此。因此 $V$ 可逆。

先乘 $x$ 再取各嵌入，与先取各嵌入再分别乘 $σ_(i)(x)$ 等价。记 $D$ 为以 $σ_(i)(x)$ 为对角元的对角矩阵，便有 $V M_x=D V$。由迹在换基下不变，得到
$ tr(x)=tr(M_x)=tr(V M_x V^(-1))=sum_(i=1)^d σ_(i)(x). $
这就说明了为什么可以用各个嵌入的像相加来计算域迹。

#fresh()
#metadata(none)<ix-15.2-5>
#sub[取迹时消去的系数怎样求回来]

设 $T=A+sqrt(3)B$，$A,B$ 的每个元素都是有理数。逐格取迹得 $2A$。无论怎样改变 $B$，结果都一样。只知道 $tr(T)$，就无法确定 $B$。

试着先给每格乘一个数。乘 5 后再取迹，结果是 $10A$，仍不含 $B$。要保留 $B$，须使 $sqrt(3)B$ 变成有理数表，所以试乘 $sqrt(3)$。下图从左向右读。从同一张 $T$ 出发，观察取迹前各自的常数项。

#sketch(292,105,((36,49,109,17),(36,49,109,82,warm),(185,17,223,17),(185,82,223,82,warm)),((36,49,sea),(223,17,sea),(223,82)),((2,43,[$T$]),(66,2,[原样]),(45,83,[乘 $sqrt(3)$]),(115,10,[逐格取迹]),(115,75,[逐格取迹]),(237,11,[$2 A$]),(237,76,[$6 B$])))
#figcap("图 15-1")[上行的常数项为 $A$，下行的常数项为 $3B$。取迹后各乘 2。]

下行利用了 $sqrt(3)T=3B+sqrt(3)A$。现在给定有理数 $r,s$，能否只取一次迹就得到 $r A+s B$？

把 $2A$ 和 $6B$ 分别乘 $r/2$ 和 $s/6$ 再相加。由于取迹保持有理系数的线性组合，可以把两次运算合并成

$ tr((r/2+s/6 sqrt(3))T)=r A+s B. $

下一页要额外要求乘数的两个系数都是整数。你可以先猜一猜，上式的分母会怎样限制我们选择 $r,s$。

#sec("15.3",[带整除要求的乘数])

我们希望一张表取迹后，每一格都能被 4 整除，这样就能把它用作第 13 章的整除误差。先考虑一格 $x=a+b sqrt(3)$，其中 $a,b$ 是任意整数。能否选定整数 $u,v$，使 $xi=u+v sqrt(3)$ 接近 1，且对所有这样的 $x$，都有 $tr(xi x) in 4 ZZ$？

先算一般式，$tr(xi x)=2u a+6v b$。取 $x=1$ 检查，$u$ 必须为偶数。取 $x=sqrt(3)$ 检查，$6v$ 必须被 4 整除，故整数 $v$ 也得是偶数。反过来，两者都是偶数时一般式必被 4 整除。若允许分数，$u=2,v=2/3$ 也使结果等于 $4a+4b$，这时便不能说 $v$ 是偶数。

给定偶数 $v$，应选最靠近 $1-v sqrt(3)$ 的偶数 $u$。当 $v=2$ 时取 $u=-2$，所得乘数约为 1.46。取 $v=4$ 时，$1-4sqrt(3)≈-5.93$，所以取 $u=-6$，得到

$ xi=-6+4sqrt(3) approx 0.92820, $
$ xi'=-6-4sqrt(3) approx -12.92820. $

差额 $delta=1-xi=7-4sqrt(3)$ 约为 0.07180。它与共轭的乘积恰好为 $delta delta'=49-48=1$。

#sub[为什么不把两个读数同时调到 1 附近]
若 $0<xi<2$ 且 $0<xi'<2$，那么 $0<tr(xi)<4$。这和代入 $x=1$ 的要求矛盾。我们必须安排好另一个嵌入上的代价。

#fresh()
#metadata(none)<ix-15.3-1>
#sub[不靠逐个试，能不能找到更准的乘数]

假定我们还没碰见 $-6+4sqrt(3)$。已知 $u,v$ 必须都是偶数，又希望 $xi=u+v sqrt(3)$ 接近 1。换个目标，找一个很小的正数 $delta=1-xi$。它的常数项要奇，根号前的系数要偶。

若找到一个在 0 与 1 之间的数，可以反复平方使它趋于 0。先求最小的正整数 $m$，使 $m-sqrt(3)>0$，得 $m=2$。可 $2-sqrt(3)$ 的常数项是偶数，根号前的系数是奇数，恰好颠倒。试把它平方，

$ (2-sqrt(3))^2=7-4sqrt(3). $

设 $a$ 奇、$b$ 偶。平方后的常数项 $a^2+3b^2$ 仍奇，根号前的 $2a b$ 仍偶。再平方 $j$ 次得到 $(7-4sqrt(3))^(2^j)→0$。乘数可任意接近 1，另一处会怎样？请比较表中同一行两数的乘积和同一列两数的变化。

#align(center,table(columns:3,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[误差],[原嵌入],[共轭嵌入],[$7-4sqrt(3)$],[$0.07180$ 左右],[$13.93$ 左右],[$97-56sqrt(3)$],[$0.00515$ 左右],[$193.99$ 左右]))
#figcap("表 15-1")[每行后两列的精确值之积都是 1。第二行的两数分别是第一行两数的平方。]

若另一处有 $0.001$ 的误差，乘上第二行对应的 $abs(xi')=abs(1-delta')$，误差就接近 $0.193$。只提高第一处的精度，最后的误差反而可能变大。

下面仍用第一行。我们先去看另一处误差为什么也会进到同一个等式里。

#sec("15.4",[一张表如何给出整除误差])

取 $Y=I_2$，令 $E$ 只在右上角为 1，其余为 0。把 $delta=7-4sqrt(3)$ 填进右上角，得到 $T=Y+delta E$。给所有格子的根号换号，得到 $T'=Y+delta' E$。

先求 $G=tr(xi T)$，约定对每格分别做运算。对角元给出 $tr(xi)=-12$，右上角给出

$ tr(xi delta)=2(-6) dot 7+6 dot 4 dot (-4)=-180. $

因此有精确等式

$ G=xi T+xi'T'=mat(-12,-180;0,-12). $

每个格子都属于 $4 ZZ$，包括 0。因为 $xi$ 靠近 1，$T$ 靠近 $Y$，所以 $xi T$ 也靠近 $Y$。从上式解出 $xi T=G-xi'T'$，再在两边加上 $Y-xi T$，得到

$ Y=underbrace((-xi'T'),A)+G+underbrace((Y-xi T),R). $

#sub[检查这三个量的性质]
$R=delta Y-xi delta E$，由两个矩阵的非零位置不重合，有 $norm(R)_F=delta sqrt(2+xi^2)<0.13$。$G$ 已满足整除要求。$A$ 仍含有根号。第 13 章要求第一项的分母能由二的幂统一控制，故还不能把 $A$ 当作 $Z$。

#note[为什么移项时要保留负号？用左上角检验，$12.92820-12+0.07180$ 约为 1。把第一项写反，连数量级都对不上。]

#fresh()
#sub[为什么要把共轭项移到另一边]

既然 $T$ 已经接近 $Y$，为什么还要用 $A=-xi'T'$？先把近似精度与表示一张表的难度分开。下表第二列列出每张表可能有用的地方，第三列说明单用它还缺什么。

#align(center,table(columns:(auto,auto,auto),stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[现成的表],[可以指望的性质],[还缺哪一点],[$T$],[靠近目标],[未必容易表示],[$T'$],[可能容易表示],[未必靠近目标],[$G$],[每格被 4 整除],[通常大小难控制]))

试着只挑 $T'$ 和 $G$ 来拼出一个接近 $Y$ 的数。先给 $T'$ 随便放个系数 $c$，不猜符号。把手上唯一知道的等式代入，

$ G+c T'=xi T+(xi'+c)T'. $

我们能控制 $xi T$，却不知道 $T'$ 究竟有多大。为了消去 $T'$，令 $xi'+c=0$，便得到 $c=-xi'$。再把差额 $Y-xi T$ 补上，等式就成立了。

#sub[为什么一开始要给所有格子乘同一个数]
如果每格各挑一个 $c$，表的表示可能被破坏。全 1 的二阶方阵秩为 1，四个格子都乘 2，秩还是 1。若只给右下角乘 2，行列式立刻变为 1，秩升到了 2。

选定统一乘数，就能让一个地点做一次数乘。逐格舍入却可能改变矩阵的秩。这是下一章要处理的问题。

#sec("15.5",[舍入后重建精确等式])

利用 $A=xi T-G$，无需直接计算大数的乘积。两个不同的非零数分别为 $12+xi$ 和 $180+xi delta$。把它们乘上 16，四舍五入到整数，再除以 16，得到

$ Z=mat(13-1/16,180+1/16;0,13-1/16). $

用 $1.73205<sqrt(3)<1.73206$ 可得 $0.9282<xi<0.92824$，故 $14.85<16xi<14.86$，$1.06<16xi delta<1.07$。两数分别舍入为 15 和 1，这就解释了对角元和右上角的取值。原等式中的 $A$ 换成 $Z$，和就多了 $Z-A$，因此误差必须改为

$ L=R+(A-Z)=Y-G-Z=1/16 (Y-E). $

因此 $Y=Z+G+L$ 精确成立。逐格相加可以核对。此时 $q=2,b=4$，通常的相对误差为

$ norm(L)_F/norm(Y)_F=sqrt(3)/(16 sqrt(2)). $

#sub[这一次计算说明了多少]
我们造出了一个同时含有两种误差的等式。若想靠它突破几何下界，马上会遇到两个问题。$Z$ 的两行仍然无关，秩和 $Y$ 相同。并且 $b/q=2$，仅此一次计算，谈不上比值趋于零。

若恰好知道另一个嵌入上的 $T'$ 很容易表示，乘一个非零常数可以保留这个优点。逐格舍入就未必了。下一章先用一张秩一表找出问题所在。

#sec("15.6",[从嵌入误差反算所需的精度])

设 $T'=V+E_1$，其中 $V$ 是一张已有简单表示的表。代入前面的迹公式，得到

$ Y=-xi' V+G+(Y-xi T-xi'E_1). $

现在还要把 $-xi' V$ 舍入为 $Z$。记舍入的差为 $D=-xi' V-Z$。这样
$ L=(Y-xi T)-xi' E_1+D. $
先用三角不等式，再用数乘的长度公式，便有
$ norm(L)_F≤norm(Y-xi T)_F+abs(xi')norm(E_1)_F+norm(D)_F. $
换一组假设练习反推精度。若 $abs(xi')<13$，第一项至多为 0.02，最后一项至多为 0.01，要使总误差至多为 0.08，就可以要求中间一项至多为 $0.08-0.02-0.01=0.05$。令 $norm(E_1)_F≤0.05/13$ 就够了。这组假设与上节的数值例子无关。



#sub[乘数是不是越接近 1 越好]
若同一个近似表在另一个嵌入上有 $0.001$ 的误差，取第一个乘数，误差放大后不到 $0.013$。改用第 15.3 节续页里精度更高的第二个乘数，单凭这个误差上界就无法保证守住 $0.05$。要决定是否继续平方，先问另一处究竟能做多准。

#fresh()
#metadata(none)<ix-15.6-1>
#sub[实嵌入与复嵌入的区别]
上面的例子在指定嵌入处要求乘数靠近 1。如果嵌入的像含有非实数，还能这样选吗？

例如 $i^2=-1$。在 $QQ(i)$ 中，把 $i$ 送到 $i$ 或 $-i$，得到一对共轭复嵌入。$2+3i$ 在两处的像为 $2+3i,2-3i$，相加是 4。一般说，$z$ 与共轭 $overline(z)$ 相加得 $2 Re(z)$，这里 $Re(z)$ 表示实部。因此若 $T$ 靠近实数表 $Y$，还要把共轭一项一并算入，乘数就应靠近 $1/2$。例如取 $T=1+0.01 i$，乘数取 1，两个像相加得 2，取 $1/2$ 才得到目标 1。

#sub[怎样同时满足许多处的要求]
先看整数。如果要求 $x$ 除以 4 余 1，就只能在 $…, -3,1,5,9,…$ 中选。任给一个实数，总有一个候选数与它相距至多 2，因为相邻两项的间距为 4。若把允许的距离缩小到 1，以 3 为中心就找不到这样的数。

数域上也有类似问题。有限处指定整除条件，其他各处规定允许的距离，能否找到同一个乘数？文献 [1] 第 16.2 节的覆盖引理给出一组充分条件。原证明先用中国剩余定理合并有限处的限制，再在各嵌入构成的空间中寻找格点，须用到分式理想、对偶格与覆盖半径。这里仅说明它的用途。原文第 16.3 节用它选择乘数，实嵌入与复嵌入的区别正体现在所选的中心上。

#fresh()
#tag[第 15 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","c15",[15.1 二次域的迹与范数])[证明表示唯一、域迹对有理系数线性、域范数可乘，并由整数性推出共轭绝对值的下界。]

#scope("书内证明","s15.2",[15.2 乘法矩阵])[证明迹在换基下不变。以本原元定理和代数基本定理为前提，证明域迹等于全部复嵌入的像之和。]

#scope("书内证明","s15.3",[15.3 整除与逼近])[给出整系数二次域乘数的奇偶判据，用反复平方构造趋近于 1 的乘数，估计另一嵌入的放大倍数。]

#scope("书内证明","s15.4",[15.4–15.6 误差分解])[在二次域例子中逐项核对取迹、移项和舍入后的等式，证明三项误差的上界。]

#scope("引用","s15.6",[15.6 多处同时逼近])[文献 [1] 第 16.2 节覆盖引理及第 16.3 节选取乘数的步骤。需分式理想和格的几何。]

#v(12pt)
#sub[自己动笔　·　基础计算]
先把纸分成左右两栏，左栏写 $x$，右栏写 $x'$。遇到整除要求时把两栏相加，遇到一个读数很小时把两栏相乘。做到第 4 题，试着移开草稿纸，凭记忆画出第 15.2 节的两条线路。

#drill(15,1,false)[取 $x=2+sqrt(3)$。写出乘法矩阵、迹、范数，并用它们检查 $x^(-1)$。]
#drill(15,2,false)[逐格取迹时，若 $T=A+B sqrt(3)$，其中 $A,B$ 是有理数表，求 $tr((2-sqrt(3))T)$。再找一个乘数，使逐格取迹的结果是 $3A-2B$。]
#drill(15,3,false)[用 $delta=7-4sqrt(3)$，只做整数运算求 $delta^2$ 和 $1-delta^2$。后者能满足第 15.3 节的整除要求吗？]
#fresh()
#sub[概念辨析]
#drill(15,4,false)[设 $x in QQ(sqrt(3))$。有同学说，只要 $tr(x)=0$，就能断定 $x=0$。给出反例。若再知道 $tr(sqrt(3)x)=0$ 呢？]
#drill(15,5,false)[第 15.5 节中，若只把 $A$ 换成 $Z$，仍保留旧误差 $R$，最后三项的和与 $Y$ 相差什么？为什么不能看着差值小就说相等？]

#sub[方法选择]
#drill(15,6,false)[要使 $tr((u+v sqrt(3))x)$ 对所有 $x=a+b sqrt(3)$ 均为 12 的倍数，整数 $u,v$ 的充要条件是什么？这里 $a,b$ 也取整数。]
#drill(15,7,false)[若 $abs(xi')<=20$，总预算 $1/16$，第一项和舍入各占 $1/64$，给出 $norm(E_1)_F$ 的充分上界。]
#drill(15,8,false)[若 $0<d<1$，已知一种估计给出的总误差上界为 $d+0.001(1/d-1)$。取 $d=7-4sqrt(3)$ 与其平方分别估算。选哪一个更稳妥？两次上界能用来断定实际误差的大小次序吗？]
#sub[独立证明]
#drill(15,9,false)[若整数 $u,v$ 使所有整数系数 $x$ 都有 $tr((u+v sqrt(3))x)$ 被 4 整除，证明 $0<abs(1-xi)<epsilon$ 时必有 $abs(xi')>1/epsilon-1$。其中 $xi=u+v sqrt(3)$。]
#go(15)

#start(16,[插值与数域转移])

在上一章，我们用迹构造了分母能控制的数。现在要同时控制一张表里所有数的分母，还要保留表的低秩结构。最直接的办法是逐个四舍五入。试把 $0.7$ 和它的平方填进对称矩阵，

$ A=mat(1,0.7;0.7,0.49). $

行列式等于零。若把每个格子都舍入到最接近的整数，就得到 $mat(1,1;1,0)$，行列式变为 $-1$。原来只需一个外积，舍入后反倒要两个。

还有另一种做法。注意 $A$ 来自一个参数 $z=0.7$。定义

$ Phi(z)=vec(1,z) mat(1,z). $

先把 $z$ 舍入为 1，再算整张表。得到四个 1，仍有秩 1。这样仍有原来的外积分解，误差却需要另外检查。尤其是右下角，从 0.49 变为 1，比直接舍入离原值还远。

#sub[如果多留几位呢]
取 $z=11/16$，得到 $z^2=121/256$。原参数只需四位二进制小数，结果要八位。若式子含有更高次幂，分母还会更长。

有没有一种办法，既能给分母规定上限，又能估计新表至多需要多少个简单张量？我们先用插值解决这个问题，再看这种估计在研究两个嵌入上的逼近时有什么用。

#sec("16.2",[对全部参数都有效的上界])

比较下面两个多项式矩阵。

$ Phi(z)=mat(1,z;z,z^2), quad Psi(z)=mat(1,z;z,1). $

取 $z=1$，看到的是同一张表。但令 $z=0$，左边秩为 1，右边秩为 2。若两地点距离为 1，谱值 $P$ 等于秩的二进制对数。所以对所有复数 $z$，能保证 $P(Phi(z))<=0$，却不能保证 $P(Psi(z))<=0$。

只知道某张表在 $z=1$ 时秩为 1，无法判断它在 $z=0$ 时的秩。插值要在不止一个点求值。为此，我们希望有一个对所有参数都成立的上界。

如果有四个参数，这样的上界还存在吗？试把两个向量分别写成参数的函数，

$ vec(z_1,z_2) mat(z_3,z_4)=mat(z_1 z_3,z_1 z_4;z_2 z_3,z_2 z_4). $

每一格都是两个参数相乘。任取四个复数，整张表的秩总不会超过 1。一支向量恰为零时，秩还会降到 0。若只检查其中一组参数，很容易把这个对所有输入都成立的保证漏掉。

#fresh()
#metadata(none)<ix-16.2-1>
#sub[哪些量需要估计，哪些参数可以改变]

给出目标表，还要写清用的是哪一个公式、代入的是哪一组数。再把问题做得越来越大，能否一直把公式的次数和系数控制住？

#result("定义 16.1")[按文献 \[1\] 定义 16.1，给张量 $V$ 提供上界为 $u$ 的多项式证书，须给出整系数多项式组成的张量 $Phi$ 和参数 $z$，满足 $V=Phi(z)$，并且对每个复参数组 $z'$ 都有 $P(Phi(z'))<=u$。还须符合下述规模条件。]

先看一格 $3 z_1^2 z_2-5 z_2^2$。第一项把指数相加得 3，第二项是 2，取最大的 3 叫作总次数。系数绝对值之和是 $3+5=8$。为什么要同时限制这两个数？次数影响插值的取值点个数，系数大小会影响截断误差。

以正整数 $J$ 标记一系列问题。必须能找到一个关于 $J$ 的固定多项式 $B(J)$，同时适用于这次应用中的所有证书。对每一格，总次数不得超过 $B(J)$。若系数绝对值之和为 $M$，还要求 $log_2 (1+M)$ 不超过 $B(J)$。刚才一格只需比较 3 和 $log_2 9$。给出的每个参数还须满足

$ log_2 max(1,abs(z_i))<=2^(B(J)). $

最后一条只检查给出的 $z$，谱值却要检查全部 $z'$。零表按 $P(0)=-infinity$ 处理。参数允许大得多，这与求和法则有关。以后把参数写成二进制，位数会影响插值所需的取值次数。就算要取 $2^(B(J))$ 次，求和费用里出现的也是它的对数 $B(J)$。

*例*　固定线网，把每处操作的矩阵元看成变量。展开后的每一格由乘法与加法给出。换参数仍能使用同一张线网，因此同一个几何上界适用。规模条件须另行核算。

#sec("16.3",[插值为什么能取回系数])

给你一张随 $t$ 变化的表 $W(t)=A+t B+t^2 C$。知道 $W(1)$ 和 $W(-1)$，相减得 $2B$。知道 $W(0)$，就能再算出

$ C=(W(1)+W(-1))/2-W(0). $

这三个常数乘数可以用于每一个格子。若换成 $0,1,2$ 三个取值点，乘数要怎样重新找？

先造一个在 1 取值为 1、在另外两点都为零的多项式。零点给出 $t(t-2)$，在 1 的值为 $-1$，故将它除以 $-1$ 即可。现在就能把办法推广。

#result("插值公式")[设 $W$ 的每格次数至多为 $d$。取互异的 $t_0,...,t_d$，对每个 $j$ 定义
$ l_j (t)=product_(i!=j) (t-t_i)/(t_j-t_i). $
则 $W(t)=sum_(j=0)^d l_j (t)W(t_j)$。]

*证明。* 在 $t=t_k$ 处，右侧只有第 $k$ 项留下，恰好是 $W(t_k)$。两边之差每格次数至多为 $d$，却有 $d+1$ 个不同的根，只能恒为零。这一步由因式定理反复提出一次因子就能看出。

要取回任意一个系数，把各个 $l_j$ 的对应系数乘到 $W(t_j)$ 上，再求和就行。

#fresh()
#metadata(none)<ix-16.3-1>
#sub[怎样从想要的系数倒推乘数]

先不用公式。仍取 $W(t)=A+t B+t^2 C$。要靠 $W(0),W(1),W(2)$ 拼出 $B$，手边只有三个可调的乘数。把它们记成 $a,b,c$，先不管正负。 下表中，先让每个乘数乘上对应的取值式，再按列求和。应当使哪些列的和为零？

#align(center,table(columns:5,stroke:none,inset:(x:10pt,y:4pt),fill:(x,y)=>if y==0 or y==4 {pale},[用哪张表],[乘数],[$A$ 前],[$B$ 前],[$C$ 前],[$W(0)$],[$a$],[$a$],[$0$],[$0$],[$W(1)$],[$b$],[$b$],[$b$],[$b$],[$W(2)$],[$c$],[$c$],[$2c$],[$4c$],[所求],[],[$0$],[$1$],[$0$]))
#figcap("表 16-1")[例如第三次取值有 $c W(2)=c A+2c B+4c C$，这就给出了倒数第二行。]

先看最后两列，$b+2c=1$，$b+4c=0$。相减得 $2c=-1$。于是 $c=-1/2$，$b=2$。现在才用到第一张表，它只负责消掉常数项，取 $a=-b-c=-3/2$。

拿 $W(t)=Phi(t)$ 试一试。三张表各自都是秩一表，却拼出了

$ -3/2 W(0)+2 W(1)-1/2 W(2)=mat(0,1;1,0). $

这个和的秩是 2。可见分别取系数会破坏秩一性质。不过，由插值可得一个上界，三个乘数分别并入三个外积，秩至多为 3。遇到难以直接求秩的表，可以先试着用这个上界。

#note[遇到取系数的问题，先写最后一行。要取 $A+2B-3C$，就把三个目标数换成 $1,2,-3$。其余各行可以原封不动地用。]

#sec("16.4",[截短二进制小数的代价])

把 $5/8$ 写成 $1/2+1/8$，给每个二进制位配同一种变量，得到 $z(t)=t+t^3$，最后取 $t=1/2$。用它生成

$ W(t)=mat(1,t+t^3;t+t^3,t^2+2t^4+t^6). $

若按次数只保留 0、1、2 次项，代回就得到 $Z=mat(1,1/2;1/2,1/4)$。这一步是截断多项式。若系数很大，不能把它当成逐格把二进制展开截断，进位还会改变结果。

把 $W(t)$ 写成 $sum_(k=0)^6 t^k W_k$。我们需要的是 $W_0+W_1/2+W_2/4$。由于插值公式里的每一项都乘同一张 $W(t_j)$，三次取系数的乘数可以事先合并。总共七张取值表就够了。

#sub[代价能怎样估计]
若七张表都有谱值上界 $u$，参与点集半周长为 $Delta$，第 7 章的求和界给出 $P(Z)<=u+Delta log_2 7$。本例中可以直接看出 $Z$ 的秩为 1，精确值更小。

这条通用估计有一个优点。哪怕截断后找不到生成它的原参数，仍可用原来的多项式插值。若 $z=5/2$，可写 $z(t)=t^(-1)+t$，在 $t=1/2$ 取值。代入 $Phi$ 后最低次幂是 $-2$。整表乘 $t^2$ 就能插值。因原参数在 0 处无定义，只选非零点 $t_j$。乘 $t_j^2$ 不改谱值，取系数时把次数往回挪两位即可。

#fresh()
#metadata(none)<ix-16.4-1>
#sub[哪一位的进位改变了答案]

再算一次，改取 $z=3/4$，于是 $z(t)=t+t^2$。假定小数只想留两位二进制。参数已经只有两位，留下它再算平方，得到 $9/16$，还是得用四位。

把右下角 $(t+t^2)^2=t^2+2t^3+t^4$ 的系数按位填入第一行。注意浅橙色的一栏，先把 2 进位和直接删去这一栏，左边各会留下多少？

#align(center,table(columns:5,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale} else if x==3 {rgb("#f9ede3")},[算法],[$1/2$],[$1/4$],[$1/8$],[$1/16$],[展开 $(t+t^2)^2$],[0],[1],[2],[1],[进位之后],[1],[0],[0],[1],[进位后留两位],[1],[0],[—],[—],[先删三、四次项],[0],[1],[—],[—]))
#figcap("表 16-2")[两个八分之一等于一个四分之一，和原有的四分之一相加，正好等于二分之一。]

所以逐格截去两位以后的数字，右下角是 $1/2$。按幂次删项，右下角是 $1/4$。两次操作都把非对角元保留在 $3/4$，得到的矩阵行列式分别是 $-1/16$ 和 $-5/16$。两张表都有秩 2。

#sub[为什么还选误差较大的办法]
按幂次留下哪些项，我们能预先写在上一节表格的最后一行，因而能算出对所有格子通用的一组乘数。进位却要看各格的实际数值。靠插值获得表示的代价是，我们还得另外估计被删去多少。

这里被删掉的是 $2t^3+t^4$，代回得 $5/16$。若各次系数绝对值之和至多为 $M$，删去 $k$ 次以上的项（含 $k$ 次），误差就至多为 $M 2^(-k)$。这也是定义里要管住系数的一个原因。

#sec("16.5",[两个嵌入不能各自随意逼近])

在两个嵌入上给出的误差上界，会不会彼此矛盾？先试一个能用行列式处理的例子。设 $T$ 为二阶方阵，每格形如 $a+b sqrt(3)$，其中 $a,b$ 是整数。用 $T'$ 表示逐格把 $sqrt(3)$ 换成 $-sqrt(3)$ 的结果。若 $T$ 各格离 $I_2$ 对应元素至多 $1/10$，则

$ 0.9^2-0.1^2<=det T<=1.1^2+0.1^2. $

记 $x=det T$，于是 $0.80<=x<=1.22$。换号保持加法和乘法，所以 $x'=det T'$。由第 15 章，$x x'$ 是非零整数。故

$ abs(det T')>=1/1.22>0.8. $

再要求 $T'$ 每格都离某个秩一矩阵 $V$ 不超过 $0.01$，且 $V$ 各格的绝对值都不超过 8。这两个要求能同时满足吗？

取 $V$ 中一对相乘的数 $c,d$。分别改动 $r,s$ 后，乘积的变化量至多为

$ abs(c s+d r+r s)<=2 dot 8 dot 0.01+0.01^2. $

行列式是两个乘积之差，所以 $abs(det T'-det V)<=0.3202$。由于 $det V=0$，刚才的下界与这个上界矛盾。

#note[在第一个嵌入上控制行列式，再用乘积的整数性得到第二个嵌入上的下界。对于多个地点的张量，还没有一个这样的行列式可用。下节要比较的是几何泛函值。]

#sec("16.6",[阿基米德处的转移定理])

先把表缩到只有一格，填上 $2+sqrt(3)$。假如只问这一格同零相差多少，答案似乎只有一个，约为 $3.73$。可是在第 15 章，我们还学过一种把数域 $QQ(sqrt(3))$ 里的数写成实数的办法。把每个 $a+b sqrt(3)$ 都送到 $a-b sqrt(3)$，照样保留加法和乘法。这时同一格离零只有约 $0.27$。

本节说的两“处”，指的就是用这两种办法量大小。要量一整张表，先选定一个办法，对每一格都照办。这样得到的两张实数表记作 $T$ 和 $T'$。给定第一张，第二张也就定了。要是允许另挑一张 $T'$，第一张表算得再准，对第二张表又能有什么约束呢？

#sub[先读一组数，再读定理]

我们希望第一张表很接近指定的 $X$，第二张表很接近某张费用较低的 $V$。要省下多少，近到什么程度，才会发生矛盾？下面用正整数 $J$ 排列一系列要求。按下页的取法，先算第二项。

$ s=2^2=4, quad g=1/2, quad Q=2 dot 4 dot 2^4=128. $

这里 $g$ 是想省下的费用，$s$ 限制每格的大小，$Q$ 决定第二张表要算得多准。代进去，每格绝对值至多 $2^4=16$，第二张表允许的误差却只有 $2^(-128)$。

再算第三项。$s=8$，$g=1/3$，$Q=1296$。要省的费用少了，第二处要求的精度却高得多。这两项只用来读懂条件。能不能选出无穷多个不同的 $J$，对每一个都找到合格的表？下页的定理回答了这个问题。

#fresh()
#metadata(none)<ix-16.6-1>

把来自实数或复数通常绝对值的处叫阿基米德处。若一个 $d$ 次数域的 $d$ 个嵌入都落在实数里，每个实处在乘积公式中占的权重是 $1/d$，详见第 17.3 节。$QQ(sqrt(3))$ 的两个实处各占一半。

取文献 \[1\] 定理 16.4 的一个特例。固定非空的共享张量乘积 $X$，所有参与点的凸包半周长在 1 到 3 之间，记 $w=P(X)$。令正整数 $J$ 增长，取 $s=2^J$，$g=1/J$，$Q=2s J^4$。

#result("引用 16.2")[任取固定的多项式规模上界 $B(J)$。不存在无界的 $J$ 序列，能在每一步找到与 $X$ 同形的 $T_J,V_J$，让以下三条同时成立。下文对这一步简写 $T=T_J,V=V_J$。]

#tag[条件 1]　$T$ 的元素均为 $a+b sqrt(3)$，$a,b$ 是整数。$T,T'$ 的元素绝对值都不超过 $2^s$，两张表各有上界 $w+1$ 的证书。

#tag[条件 2]　第一处满足 $norm(T-X)_F<=2^(-s^(1/5))$。

#tag[条件 3]　第二处有 $norm(T'-V)_F<=2^(-Q)$，并且 $V$ 有上界 $w-g$ 的证书。

原定理要求另一处的权重 $rho$ 和精度 $Q$ 满足 $rho Q≥H/g^4$，$H$ 管整表的大小。这里每格都是代数整数，因为它满足首项系数为 1 的整系数方程 $(x-a)^2-3b^2=0$。没有分母费用，故可取 $H=s$。代入得 $rho Q=Q/2=s J^4$，恰好够用。

固定 $B$ 后，存在 $J_0$，当 $J≥J_0$ 时，即使每次重新挑表，这三条也无法同时满足。定理没有给出具体的 $J_0$。

#sec("16.7",[把一个很小的差距累积起来])

设每份目标的值为 $w$。若某一项由 $t$ 个各有上界 $w-g$ 的因子相乘得到，它的值至多为 $t(w-g)$。有 $m$ 个这样的项相加，求和界告诉我们

$ P(Z)<=t w-t g+Delta log_2 m. $

取 $g=1/8$，$Delta=2$，$m=t+1$。当 $t=8$，节省了 1，费用却超过 6。当 $t=256$，节省了 32，费用不到 18。因为 $(log_2 (t+1))/t$ 趋零，足够多的份数可以抵过这项费用。

#sub[从四份张量到一般的张量幂]
在另一处，把 $T'=V+E$ 取张量幂后展开。含许多 $E$ 的项可以借助很高的精度控制通常误差。留下的项有许多 $V$，从而保存一部分优势。取迹产生整除项，插值则帮助缩短分母。各项的数目以及放大后的误差仍需分别估计。

文献 \[1\] 引理 16.2 的证明中，整除位数与分母位数按下式选择，

$ q=floor(s^(1/10)), quad b=ceil(s^(1/20)). $

两者都增大，$b/q$ 却趋零。前面各项代价控制好后，第 13 章的双误差下界与节省的谱值相冲突。

#note[这里仅说明证明思路。要同时控制各嵌入上的误差，还须证明某些代数整数能在一处接近指定值，在其他处满足给定上界。这一步需要格与对偶格的覆盖估计，见文献 [1] 引理 16.3 及定理 16.4 的证明。]

#fresh()
#metadata(none)<ix-16.7-1>
#sub[误差很小，为什么还要分组]

把 $T'=V+E$ 只乘四份。暂设 $norm(V)_F<=1$，$norm(E)_F<=1/100$。若把所有含 $E$ 的项都删去，误差能保证小于千分之一吗？看一眼只含一次 $E$ 的项。

$ E V V V, quad V E V V, quad V V E V, quad V V V E. $

这里相邻字母表示张量积。四个位置有次序，通常不能把这四项写成第一项的四倍。即便每项至多百分之一，加起来也只能保证不超过百分之四。若 $V,E$ 是数 1 和 0.01，单是这四项就恰好达到百分之四。

要保证总误差小于千分之一，至少还得留下一部分含 $E$ 的项。按 $E$ 的个数分组，把下表每列的项数乘以每项的长度上界。

#align(center,table(columns:6,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[$E$ 的个数],[0],[1],[2],[3],[4],[项数],[1],[4],[6],[4],[1],[每项长度上界],[1],[$10^(-2)$],[$10^(-4)$],[$10^(-6)$],[$10^(-8)$]))
#figcap("表 16-3")[先选出放 $E$ 的位置，再用弗罗贝尼乌斯范数对张量积的乘法性。]

现在保留前两组，删掉后三组。总误差至多为

$ 6 dot 10^(-4)+4 dot 10^(-6)+10^(-8)<0.001. $

留下的五项每项都至少有三份 $V$。可是还有 $E$ 怎么办？大小只能管误差，乘上非零小数并不会把矩阵的秩降下来。

换回 $E=T'-V$。例如，$E V V V$ 拆成 $T' V V V$ 和 $-V V V V$。前一项可以用一次 $w+1$ 和三次 $w-g$，后一项有四次 $w-g$。若 $g=1/8$，前者为 $4w+5/8$，仍然超过 $4w$。四份只是演示拆法。一般 $t$ 份中有 $k$ 份 $T'$，上界是 $t w-t g+k(1+g)$。要使这一项的上界低于 $t w$，须有 $k<t g/(1+g)$。两者的差还要大于求和引起的增量。

#fresh()
#metadata(none)<ix-16.7-2>
#sub[怎样同时估计一组项]

若把 $k$ 限制到 $t g/(1+g)$ 以下，却容许它任意接近这个数，上界就可能只比 $t w$ 小一点。取一半作上限怎么样？令
$ m=floor((t g)/(2(1+g))). $
先保留至多含 $m$ 个 $E$ 的项，再将每个 $E$ 换成 $T'-V$。展开后 $T'$ 的次数 $k$ 至多为 $m$。于是每一项的上界至多为
$ t w-t g+m(1+g)≤t w-t g/2. $

还要算项数。原来含 $j$ 个 $E$ 的项有 $binom(t,j)$ 个。每个这样的项又产生 $2^j$ 项，重复的也算在内。于是总项数为
$ M=sum_(j=0)^m binom(t,j)2^j. $

以 $g=1/8,t=36$ 为例，$m=2$。即使只保留这三组，也有 $1+72+2520=2593$ 项。若 $Δ=2$，仅用求和界就要加上 $2 log_2 2593>22$，远大于预留的 $t g/2=2.25$。

这个估计失败在什么地方？我们只考虑了每一项的上界。还须把 $m$ 取得更小，才有希望同时控制项数。另一方面，$m$ 太小又会增大删去部分的误差。条件 3 中的高精度正是为了允许这样的选择。

#sec("16.8",[有限素数处的转移])

若 $a$ 除以 125 余 7，$(a-7)/125$ 就是整数。减去一份已知的局部近似，可以把原本会出现的分母消去。文献 \[1\] 定理 16.7 研究一个多地点的情形。

仍用第 16.6 节的固定 $X,w,s,g$，这次只取有理数域，固定一个素数 $p$，令 $Q=s^2$。把原文的参数空间取为一个点，局部多项式取为常值 $U$。得到如下特例。

#result("引用 16.3")[任取固定的多项式规模上界 $B(J)$。不存在无界的 $J$ 序列，能在每一步找到与 $X$ 同形的有理张量 $T_J,U_J$ 同时满足下列条件。简写 $T=T_J,U=U_J$。]

#tag[条件 1]　$sizeop(T)<=s$，且 $norm(T-X)_F<=2^(-s^(1/5))$。

#tag[条件 2]　$sizeop(U)<=Q$，且每个位置都有 $abs(T_i-U_i)_p<=2^(-Q)$。

#tag[条件 3]　$U$ 在复数上有上界 $w-g$ 的多项式证书，规模统一受控。

为何取 $Q=s^2$？原定理要求素数处的精度比 $s$ 多出一个超过 $J$ 的任何固定次幂的因子，同时 $log_2 Q$ 仍有关于 $J$ 的多项式上界。这里 $Q/s=2^J$，而 $log_2 Q=2J$，两条都合格。只在有理数域里算，选定的 $p$ 处权重为 1。原文还要在复数上做高精度逼近。这里常值多项式 $U$ 本身就有证书，逼近误差为零。

#note[第 2 条比较 $p$ 进距离，第 3 条要求复数上的表示。一般情形还要从局部参数恢复复数上的多项式估计，需用到代数扩张和多元插值。见文献 [1] 引理 16.6、定理 16.7。]

#sec("16.9",[综合练习　选择合适的取值点])

若 $W(t)=A+t B+t^2 C+t^3 D$，我们只想要 $B$。把 $t$ 与 $-t$ 的结果相减再除以 $2t$，得到

$ V(t)=(W(t)-W(-t))/(2t)=B+t^2 D. $

代入 1 和 2 得 $V(1)=B+D$，$V(2)=B+4D$，所以 $B=(4V(1)-V(2))/3$。这次真正用到了 $W$ 的四次取值。若已知 $D=0$，一次正负配对就够了。

设四次求值各有谱值上界 6，参与点半周长为 2。用四项的估计是 $6+2log_2 4=10$，若确实只用两项，估计降为 8。不能因为把两次求值装进一个字母 $V$ 就少算一次。

#sub[再问一次　四次能不能省成三次]
如果让你自己挑三个互异实数 $r,s,t$，能否只用三次取值就取回 $B$？想象一张三次式的表在这三处全为零。它只能是 $(x-r)(x-s)(x-t)$ 乘某张常表，因此它的一次项由 $r s+r t+s t$ 决定。

若这个数不为零，零表和这个多项式乘以非零常表在三点的取值相同，一次项却不同。若它恰好为零呢？先用三次取值插出二次式，原式与它之差在三点消失，一次项便真的相同。第 10 题请你选出这样的一组点。

#fresh()
#tag[第 16 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","s16.2",[16.2–16.4 插值与截断])[证书条件取自文献 [1] 定义 16.1。用因式定理证明插值公式，再按幂次截断，分别估计项数和误差。]

#scope("书内证明","s16.5",[16.5 二次域的例子])[用行列式与共轭的乘积为非零整数，排除给定两种逼近同时成立的可能。]

#scope("证明思路","s16.7",[16.7 误差分组])[推导保留项的项数和上界。要同时控制迹与误差，还须调用文献 [1] 引理 16.2、16.3。]

#scope("前沿待核","s16.6",[16.6、16.8 两种转移])[引用文献 [1] 定理 16.4、16.7 的特例。书内核算参数，未重证依赖对偶格覆盖和多元插值的一般结论。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(16,1,false)[把 $z=3/4$ 代入 $Phi$，把四个数各自舍入到最近的整数。再把 $z$ 改成 $2/3$ 重做一次。哪一次改变了秩？]
#drill(16,2,false)[给 $W(t)=A+t B+t^2 C$。用 $W(0),W(1),W(2)$ 取回 $A+2B-3C$，求三个乘数。]
#drill(16,3,false)[在第 16.6 节取 $J=4$，算出 $s,g,Q$。另作一次参数演算。若换到四个嵌入都是实嵌入的四次数域，只选另一实处，权重为 $1/4$。要保持 $rho Q=s J^4$，新 $Q$ 应是多少？]
#fresh()
#sub[概念辨析]
#drill(16,4,false)[两地点相距 1。有人给出 $Psi(1)$ 的秩一分解，想以第 16.2 节的 $Psi$ 为公式提供上界 0 的证书。问题在哪儿？换一个公式还有机会吗？]
#drill(16,5,false)[在 $p=3$ 时，把 $U=mat(1,0;0,3)$ 逐格模 3，得到秩一表。能用它断言 $U$ 在复数上有秩一分解吗？]

#sub[方法选择]
#drill(16,6,false)[取 $g=1/8,Delta=2$，$t$ 为 16 的倍数。若 $m=2^(t/16)$，节省量与求和损失的差为多少？]
#drill(16,7,false)[在第 16.5 节将 $V$ 各格的大小上限改为 25，误差改为 $0.005$。原来的矛盾是否还在？若误差仍为 $0.01$，同一估计还能否得出矛盾？]
#drill(16,8,false)[若 $W$ 的每格所有系数绝对值之和至多为 40，代入 $t=1/2$。按第 16.4 节的通用估计，要保证每格误差至多 $1/1000$，最早可从哪次开始删？若有 100 格，要保证整表的弗罗贝尼乌斯误差至多 $1/1000$ 呢？]
#sub[独立证明]
#drill(16,9,false)[沿用第 16.9 节的三次式，给出用 $W(0),W(1),W(-1)$ 表示 $C$ 的公式。为何这三次取值无法唯一确定 $B$？]
#drill(16,10,false)[挑三个互异实数（其中两个取 1 和 2），证明三次取值可以取回任意次数至多为三的多项式表的一次项。写出你的具体公式。]
#go(16)

#start(17,[局部谱值与整体高度])

先用有理数计算这两个矩阵的秩。再把每个元素换成它除以 2 的余数，在模 2 的意义下重新计算秩。

$ A=mat(1,0;0,2), quad B=mat(1,0;0,1024). $

两张表原来的秩都是 2，模 2 后都降为 1。只看这两次的秩，分辨不出 $2$ 和 $1024$ 各含多少个因子 2。

行列式倒能分清。$det B=2^10$，在通常的绝对值下是 1024，在 2 进绝对值下是 $1/1024$。这两个数相乘等于 1，其他各处的绝对值都是 1。这就是第 14 章的乘积公式。取对数以后，一处的 $10 ln 2$ 与另一处的 $-10 ln 2$ 相加得零。

#sub[如果表多出一列呢]
给 $B$ 添一列零，秩照旧。可是三列两行的表已经没有同样的行列式可用。若换成三阶张量，还须先选定沿哪个方向展平。

本章介绍*阿代尔比较*。这里的“阿代尔”是说，对同一张表，同时考虑通常绝对值和各个素数给出的大小。把这些信息同第六章的几何位置结合起来，我们能得到什么不等式？到第 17.9 节再用所得公式比较 $A$ 和 $B$。

#note[*本章换用自然对数*　整体谱值 $H$ 和局部谱值 $italic("P")_v$ 都用 $ln$ 计。以前相距 1 的两点共享一比特读作 1，现在读作 $ln 2$。只需把原来以 2 为底的对数乘以 $ln 2$。]

#sec("17.2",[实嵌入与复嵌入])

在实数里，平方等于 2 的数有两个。要是把 2 改成 $-1$，实数里就连一个也找不到了。这样一来，遇到方程 $x^2+1=0$，上一节数嵌入的办法还能用吗？

#sub[暂时只学复数的四则运算]

引入一个新符号 $i$，规定 $i^2=-1$。把两个有理数 $a,b$ 按顺序记成 $a+b i$，两式相等要求两对相应的系数分别相等。加法和乘法先照多项式的规则来算，每逢 $i^2$ 就换成 $-1$。例如

$ (2+i)(1+3i)=2+7i+3i^2=-1+7i. $

这样得到的数全体记作 $QQ(i)$。若允许 $a,b$ 是任意实数，就得到复数全体 $CC$。复数可以画成平面上的点 $(a,b)$，到原点的距离就是它的绝对值，也叫模。

为什么 $QQ(i)$ 也能做除法？试算 $1/(2+i)$。要把分母中的 $i$ 消掉，平方差公式恰好用得上。

$ 1/(2+i)=(2-i)/((2+i)(2-i))=(2-i)/5. $

一般地，$a+b i$ 与它的*共轭复数* $a-b i$ 相乘得到 $a^2+b^2$。只要 $a,b$ 不全为零，除法就能照样做完，结果的两个系数仍是有理数。

现在 $i$ 和 $-i$ 都满足原方程。把 $i$ 换成 $-i$，点 $(a,b)$ 就变成 $(a,-b)$。比较一下这两点到原点的距离，看看第 16 章的两种量法在这里还有没有区别。

#fresh()
#metadata(none)<ix-17.2-1>

仿照第 15 章处理 $sqrt(3)$ 的办法，把 $sqrt(2)$ 送到 $sqrt(2)$ 或 $-sqrt(2)$，会把 $1+sqrt(2)$ 读成两个绝对值不同的数。现在把问题换成 $i^2=-1$。在 $K=QQ(i)$ 中，$a+b i$ 的两种读法为 $a+b i$ 和 $a-b i$，而

$ abs(a+b i)=sqrt(a^2+b^2)=abs(a-b i). $

这个等式对所有有理数 $a,b$ 都成立。两种嵌入给出了同一种大小。把这样得到的每一种通常的绝对值叫作一个*无穷处*。每个实嵌入单算一处，一对互为共轭的非实嵌入合算一处。 下面两个数域都有两个嵌入。先数一数每一处代表几个嵌入，再除以 2，就能算出第三列的权重。

#align(center,table(columns:3,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[数域],[无穷处],[对应权重],[$QQ(sqrt(2))$],[两个实处],[$1/2,1/2$],[$QQ(i)$],[一个复处],[$1$]))
#figcap("表 17-1")[两行的扩张次数都是 2。一个复处代表两个嵌入，所以占两份。]

没有实嵌入的数域叫作*全虚数域*。在 $QQ(i)$ 里，无论怎样嵌入，都得把 $i$ 送到平方为 $-1$ 的数。实数里找不到，所以它是全虚数域。表的第一行则有两个实嵌入。

本章引用的定理要求全虚数域。开头两张表虽然只有整数，我们把它们放进 $QQ(i)$ 就满足了这个条件。一般地，可以给原数域添上 $i$。这样得到的数域照样没有实嵌入。

#sec("17.3",[各处的局部权重])

若把同一个有理数放进更大的数域，能让它的总读数保持原值吗？无穷处可以数嵌入，质数的那一项该给谁？把 $p$ 进绝对值从有理数延伸到数域 $K$，可能有几种不同的延伸。每一种叫一个*有限处*。若 $v$ 在有理数上给出的正是 $p$ 进绝对值，就说 $v$ 在 $p$ 上方。特别地，$abs(p)_v=1/p$，这一点不因延伸而变。

用 $v_0$ 表示有理数上的一处。记 $K_v$ 和 $QQ_(v_0)$ 为相应的完备化。在 $K$ 中取以 $abs(x-y)_v$ 衡量的柯西列，把缺少的极限补进来，就得到 $K_v$。定义这一处的权重为

$ n_v=([K_v:QQ_(v_0)])/([K:QQ]). $

方括号表示维数。例如 $[K:QQ]$ 是把 $K$ 看成有理向量空间时的维数。无穷处的分子，实处是 1，复处是 2。这里引用数域的两个基本事实。每个固定的 $v_0$ 上方，权重之和等于 1。对 $K$ 中每个非零数 $c$，还有加权乘积公式

$ sum_v n_v ln abs(c)_v=0. $

#sub[在新数域里验一次]
取 $K=QQ(i)$，$c=1+i$。无穷处的绝对值是 $sqrt(2)$。在任一有限处，用 $(1+i)^2=2i$ 和 $abs(i)_v^4=abs(i^4)_v=1$，便知 $abs(1+i)_v^2=abs(2)_v$。所以在 2 上方，读数都是 $1/sqrt(2)$，其余有限处都读 1。于是总和为

$ ln sqrt(2)+ln(1/sqrt(2))=0. $

同一质数上方的相同读数可以合并。所有质数的权重却不能一起当成 1，光是 2 和 3 上方就各有一整份。

#fresh()
#metadata(none)<ix-17.3-1>
#sub[同一个 5，怎么会有两处]

在 $QQ(i)$ 里，能把 $i$ 送到一个 5 进数吗？若能，那么这个数的平方加 1 必须等于零。先把要求放宽，找一个整数 $y$，使 $y^2+1$ 能被 5 整除。逐一代入余数 0 至 4，余数 2 和 3 都行。

试从 2 出发。$2^2+1=5$，还差一个因子 5 才能被 25 整除。保留原来的余数，改试 $2+5t$。代进去得

$ (2+5t)^2+1=5(1+4t+5t^2). $

取 $t=1$，括号里是 10。这就找到了 7。升到 125 呢？从 $7^2+1=25 times 2$ 出发，试 $7+25t$。这回要让 $2+14t$ 被 5 整除，所以取 $t=2$，得到 57。

#sub[能否一直选到下一位]
设 $y^2+1=5^j b$，其中 $j>=1$。展开得

$ (y+5^j t)^2+1=5^j (b+2y t+5^j t^2). $

只看除以 5 的余数。$y$ 一直余 2，$2y$ 就一直余 4，相当于 $-1$。所以让 $t$ 取 $b$ 除以 5 的余数即可。

从第 $j$ 步起，再往后改多少次，和这一步的差总是 $5^j$ 的倍数。按第 14.6 节，这列数在 $QQ_5$ 中有极限 $rho$。又因 $abs(y^2+1)_5<=5^(-j)$，极限满足 $rho^2+1=0$。另一个根 $-rho$ 正好从余数 3 起步。这就找到了两个根，但还要说明它们给出的绝对值不同。

#fresh()
#metadata(none)<ix-17.3-2>
#sub[把两处的权重算出来]

把 $a+b i$ 分别送到 $a+b rho$ 和 $a-b rho$，再取 5 进绝对值，得到两种量法 $v_+$ 和 $v_-$。代入后加法与乘法都照常，因为两根都满足 $i$ 的方程。非零数也不会被送到零。它和它的倒数相乘得到 1，送过去以后乘积仍为 1。两种量法真有差别吗？

$ abs(2+i)_(v_+)=abs(2+rho)_5=1. $

这是因为 $rho$ 从余数 2 起步，$2+rho$ 余 4。又有 $(2+rho)(2-rho)=5$，所以 $abs(2+i)_(v_-)=abs(2-rho)_5=1/5$。

两种读法都把 $QQ(i)$ 放进 $QQ_5$，也都保留每个有理数。只用有理数取极限就能得到整个 $QQ_5$，所以两种完备化都是 $QQ_5$。权重公式分子是 1，分母是 2。两份 $1/2$ 已凑足 1，5 上方恰有这两处。

#sub[为什么在 2 上方分不开]
模 4 的平方只能余 0 或 1。若有 $x in QQ_2$ 满足 $x^2=-1$，就有 $abs(x)_2=1$。取趋向 $x$ 的有理数。由绝对值的连续性，它们的大小趋向 1，又只能取 2 的整数次幂或零，故最终都等于 1。约成最简分数 $a/b$，分子分母都是奇数。于是

$ a^2+b^2 equiv 2 quad ("模" 4), quad abs((a/b)^2+1)_2=1/2. $

这就不可能趋向零。若 $v$ 在 2 上方，$K_v$ 里有由有理数补齐的 $QQ_2$，还多出一个 $i$。故 $1,i$ 在 $QQ_2$ 上线性无关，局部次数至少是 2。单这一处权重就至少是 1，由权重之和可知它恰为 1，且只有这一处。

#sec("17.4",[张量的对数高度])

把 $A$ 的四个格子排成一列 $1,0,0,2$。无穷处照第 9 章求长度，得 $sqrt(1+4)=sqrt(5)$。有限处只取各格绝对值中最大的一个。整数的有限处读数都不超过 1，第一格又恰好是 1，所以这里处处得到 1。

表的所有格子同除以 2，通常长度也缩小到原来的一半。若要比较两张表的相对比例，就希望这种整体缩放不影响结果。对一般的非零张量 $T$，用 $j$ 给格子编号。记

$ F_v (T)=cases(
 sqrt(sum_j abs(T_j)_v^2) & "无穷处",
 max_j abs(T_j)_v & "有限处"
), quad h_F (T)=sum_v n_v ln F_v (T). $

后一项叫作本章的*对数高度*。这里还用到一个数论事实，每个非零代数数在几乎所有有限处的绝对值都是 1，即只有有限多个例外。表里格子有限，所以真正需要相加的非零项也只有有限个。刚才算得 $h_F (A)=ln sqrt(5)$。

#sub[把每个格子都除以 2]
无穷处的长度缩成 $sqrt(5)/2$。在 2 上方，第一格变成 $1/2$，读数是 2，恰好抵消前面的缩小。其他有限处不变。故两张表一样高。一般地，$c!=0$ 时，各格绝对值都乘了 $abs(c)_v$，所以 $F_v (c T)=abs(c)_v F_v (T)$。取对数再加权，

$ h_F (c T)=h_F (T)+sum_v n_v ln abs(c)_v=h_F (T). $

#note[第 14 章量一个分数时要把它同 1 一起比。本章若表里只有一个非零格子，高度就是 0。若想保留相对大小，可以把 1 也放进表里。无论哪张非零表，高度都不小于零。任选一个非零格子 $c$，每处都有 $F_v (T)>=abs(c)_v$，再用乘积公式即可。]

#fresh()
#metadata(none)<ix-17.4-1>
#sub[面对一排分数，先找分母还是先找质数]

试算 $T=(1/6,1/10)$。无穷处得到 $sqrt(34)/30$。除了无穷处，哪些地方需要计算？分子都是 1，只有分母中的素因子可能改变格子的大小。下表分两列列出它们的大小，每行取两者中较大的数填在最后一列。

#align(center,table(columns:4,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[位于哪一处上方],[$abs(1/6)_v$],[$abs(1/10)_v$],[$F_v (T)$],[2],[2],[2],[2],[3],[3],[1],[3],[5],[1],[5],[5]))
#figcap("表 17-2")[每一行只取一次最大值。两个分母都含有 2，这一行仍只贡献一个因子 2。]

三组权重各自的和为 1。把对数合并，得到

$ h_F (T)=ln(sqrt(34)/30 times 2 times 3 times 5)=ln sqrt(34). $

还有个简便算法。把整张表乘 30，留下的是 $(5,3)$，长度正好是 $sqrt(34)$。若先乘 60 呢？$(10,6)$ 的通常长度多了一个因子 2，两个格子在 2 上方的大小却都只有 $1/2$，又消掉了。

#sub[能不能干脆跳过逐个质数的计算]
给一张非零有理数表，先同乘一个公分母，再把所有整数格子除以它们的正最大公因数。这两步都不改变高度。现在任取一个质数 $p$，必有某格不能被 $p$ 整除。该格在 $p$ 上方读作 1，其余各格都不超过 1。

因此最后只需把这张整数表的通常长度取自然对数。整条路的关键，是把同一个数乘到每个格子上。若每格各乘各的分母，$(1/6,1/10)$ 会变成 $(1,1)$，连答案也跟着变了。

#fresh()
#metadata(none)<ix-17.4-2>
#sub[先合并还是先取最大值]

试算 $QQ(i)$ 上的 $T=(2+i,2-i)$。两格的通常大小都是 $sqrt(5)$。在 5 上方，第 17.3 节已算出第一格的两个读数。第二格只要把 $rho$ 和 $-rho$ 的位置互换，读数也正好交换位置。 这两个处都在 5 上方，能否先把它们合并？请比较中间两列，看看每行的最大值来自哪一格。

#align(center,table(columns:5,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[处],[$n_v$],[$abs(2+i)_v$],[$abs(2-i)_v$],[$F_v (T)$],[$infinity$],[1],[$sqrt(5)$],[$sqrt(5)$],[$sqrt(10)$],[$v_+$],[$1/2$],[1],[$1/5$],[1],[$v_-$],[$1/2$],[$1/5$],[1],[1],[其余有限处],[$n_v$],[1],[1],[1]))
#figcap("表 17-3")[在 5 上方，每行都能找到一个 1。两行取到最大值的格子恰好不同。]

最后一行怎么填？有限处的强三角不等式给出 $abs(2±i)_v<=max(abs(2)_v,abs(i)_v)=1$。在 5 以外，两格相乘得 5，当地大小为 1。两个不超过 1 的正数相乘得 1，就只能都等于 1。

沿表的最后一列往下读，得到

$ h_F (T)=ln sqrt(10)+1/2 ln 1+1/2 ln 1=ln sqrt(10). $

假如先沿第一格那一列，把 5 上方的对数合起来，得到 $1/2 ln 1+1/2 ln(1/5)=-1/2 ln 5$。第二格也一样。再挑两者中较大的一个，总高度就会错算成 $ln sqrt(2)$。

哪一步丢掉了信息？合并以后看不出每一处该挑哪一格。请按定义先在每一个有限处挑好最大的格子，然后才取对数，乘权重，相加。

#fresh()
#sub[平面上的地点和数域的处]

把矩阵 $A$ 的行放在甲地，列放在乙地，甲、乙相距 1。若把乙地移远一倍，刚才求出的 $h_(F)(A)$ 会变吗？

不会。矩阵的系数一个也没有动，每一处的长度都不变。可是两地共享一个号码的几何代价却变成原来的两倍。可见只用高度还不够。

现在让两地的距离仍然是 1，把第二行除以 2。矩阵变成 $I_2$，仍可用一次可逆的局部操作恢复 $A$，第六章的几何代价不变。高度呢？两张表在一切有限处的长度都是 1，可是通常的长度分别为 $sqrt(5)$ 和 $sqrt(2)$，所以
$ h_(F)(A)=ln sqrt(5), quad h_(F)(I_2)=ln sqrt(2). $

#note[甲、乙是平面上的两个地点，决定下标放在哪里。无穷处和 2 上方的处，决定如何量同一个系数。每一处都要看完整的矩阵，包括甲、乙两地的下标。]

下一节的整体泛函 $H$ 反映几何限制，局部泛函 $italic("P")_v$ 还会受系数在 $v$ 处大小的影响。后者的下标 $v$ 指明采用哪一种绝对值。

#sec("17.5",[整体泛函与局部泛函])

把第二行除以 2，在通常长度下不会放大任何输入向量，但在 2 上方可把 $(0,1)$ 的长度从 1 变成 2。这个差别决定了哪些局部操作可以直接用于比较。下面列出第 17.6 节所引定理给出的规则。

*整体谱值 $H$*　给每个地点放一个带基的有限维空间。同一地点的下标可以联合处理。$H$ 在各地的线性映射下不会增加，非零数乘不改变它。把所有位置放大 $t>0$ 倍，非零张量的读数乘 $t$。在平面上共享 $d$ 值号码，读数为 $Delta(I) ln d$。两地矩阵因此按距离乘秩的自然对数计量。

*局部谱值 $italic("P")_v$*　把系数放在完备化 $K_v$ 中再量。给定 $lambda>0$，非零标量 $c$ 的读数是 $lambda ln abs(c)_v$。若在一个地点施加的线性映射把每个向量的当地长度都保持或缩小，局部谱值就不会增加。这里长度按第 17.4 节的 $F_v$ 来量。

两种读数遇到零张量都记作 $-infinity$，对张量积都相加。若把非零张量的一个 $q$ 值下标移动距离 $r$，两种读数的改变量的绝对值都不超过 $r ln q$。

对非零标量，$H(c)=0$。把整张表乘上一个数，等于和一个单格表做张量积。对非零 $c$，局部谱值满足

$ italic("P")_v (c T)=italic("P")_v (T)+lambda ln abs(c)_v. $

#note[比如把整张表除以 2，通常读数少 $lambda ln 2$，在 2 上方却多出同样的量。下标 $v$ 提醒我们，$italic("P")_v$ 和第六章取上确界的 $P$ 用法不同。]

#sec("17.6",[各处期望的加权比较])

某处有两种量法。第一种以 $1/4$ 的机会被选中，对手里的表读出 10。第二种以 $3/4$ 的机会被选中，读出 6。平均读数叫作期望，记号 $EE$ 提醒你按概率加权。本例的期望是 $10/4+3 times 6/4=7$。

定理允许每一处有无穷多种局部泛函。此时期望是按概率分布求积分，可以先按有限情形理解。先在每一处求期望，再乘这一处的权重。抽到某个泛函的概率和数域权重是两件事。

#note[*引用　张量的阿代尔比较定理*　以下是文献 [3] 定理 A.1 中要用的部分。固定全虚数域 $K$。存在一个整体几何泛函 $H$。对每个 $lambda>0$，在每一处 $v$ 都存在局部泛函 $italic("P")_v$ 的概率分布。它们满足上一页的规则和后面的直和规则。对每个放在平面上、系数属于 $K$ 的非零张量 $T$，都有
$ italic("P")_v (T)<=H(T)+lambda ln F_v (T), $
$ sum_v n_v (EE italic("P")_v (T)-H(T))>=0. $]

同一个 $H$ 适用于所有正参数。各处的分布可以随参数改变。它们具有平移不变性，即把平面上的所有地点平移同一个向量，所得读数的分布不变。第一式对分布支持中的每一种量法都成立，第二式约束它们的平均表现。若分布只有有限种选择，支持就是所有能以正概率抽到的选择。

求和时要在每一处先减去 $H(T)$，整串差的收敛也在定理的保证之内。若把正负两部分拆开，单独累加无穷多个 $H(T)$，可能连有限的数都得不到。试取非零标量 $c$，这时 $H(c)=0$，第二式恰好就是乘积公式乘以 $lambda$。

#fresh()
#sub[只给了上界，怎样找出一个下界]

先让问题里只有三个未知数，暂时去掉权重。已知 $x+y+z>=0$，又有 $x<=2,y<=5,z<=3$。要给 $x$ 找一个一定成立的下界。能不能就把 2 改成 $-2$？

试取 $y=5,z=3$，就算 $x=-8$，三数相加仍是零。反过来，$x>=-(y+z)>=-8$。所以这确实是最好的下界。现在改个问法，$x$ 离自己的上限 2 至多能差多少？ 图中三条数轴的单位长度相同。后两行取到上限时，第一行橙色线段表示 $x$ 最多能比 2 小多少。

#sketch(286,98,((32,23,266,23,gray),(32,54,266,54,gray),(32,85,266,85,gray),(176,14,176,91,gray),(32,23,212,23,warm),(176,54,266,54),(176,85,230,85)),((32,23),(212,23),(176,54,sea),(266,54,sea),(176,85,sea),(230,85,sea)),((3,17,[$x$]),(3,48,[$y$]),(3,79,[$z$]),(24,3,[$-8$]),(173,1,[$0$]),(209,3,[$2$]),(273,48,[$5$]),(237,79,[$3$]),(83,5,[相差 10]),(202,36,[取到上限]),(183,67,[取到上限])))
#figcap("图 17-1")[竖线标出共同的零点。第一行从 $-8$ 量到 2，后两行从 0 量到各自的上限。]

写成 $d_x=2-x,d_y=5-y,d_z=3-z$。三个差都非负，且

$ d_x+d_y+d_z=10-(x+y+z)<=10. $

于是 $d_x<=10$，移回去仍得 $x>=-8$。多写三个字母有什么好处？即使有无穷多个非负差，只要总和有限，单挑任何一项仍不会超过总和。也可以一次挑两项、三项。

回到定理，把 $x$ 换成 $EE italic("P")_v (T)-H(T)$，把上限 2 换成 $lambda ln F_v (T)$。有了这个对应，就能逐项估计各处偏差的期望。

#sec("17.7",[局部偏差与概率界])

希望从上界推出下界，先用上界减去实际的局部泛函值，记所得偏差为

$ D_v=H(T)+lambda ln F_v (T)-italic("P")_v (T). $

每种允许的读数都使 $D_v>=0$。先在各处取期望，再加权。把两个已经知道收敛的和写出来，

$ sum_v n_v EE D_v &=lambda h_F (T) \
&quad - sum_v n_v (EE italic("P")_v (T)-H(T)) \
&<=lambda h_F (T). $

最后一步用的是定理的第二式。左边每一项非负，单取其中一项就有 $n_v EE D_v<=lambda h_F (T)$。把 $D_v$ 换回原来的量，得到想要的下界

$ EE italic("P")_v (T)>=H(T)+lambda ln F_v (T)-(lambda h_F (T))/n_v. $

#sub[抽一次，会不会差得特别远]
若某处有十分之一的机会使 $D_v$ 至少达到 100，光这一部分就给期望贡献至少 10。写 $"Pr"$ 表示概率。任取 $a>0$。因为 $D_v>=0$，舍去 $D_v<a$ 的那部分不会使总和增大。余下的每份都至少是 $a$，故

$ a dot "Pr"(D_v>=a)<=EE D_v<=(lambda h_F (T))/n_v. $

第一个不等号叫作马尔可夫不等式。若改用能取负值的量呢？让它有一成机会取 100，九成机会取 $-20$，期望只有 $10-18=-8$，连 10 都保不住。再看第二个不等号，权重越小，给单处留的余地越大。若概率上界超过 1，仍以 1 为准。

#fresh()
#sub[把两个 1 放在同一地点会怎样]

设现在只有一个地点，把两个标量 1 排进两个坐标，得到 $u=(1,1)$。在有限处，它的长度仍然是 1。在无穷处，它的长度变成 $sqrt(2)$。局部泛函的规则能不能把读数唯一确定下来？

从 1 出发做复制，$x mapsto (x,x)$。在有限处，这一步不增加向量的长度。再做投影 $(x,y) mapsto x$，也不增加长度。于是

$ 0=italic("P")_v (1)>=italic("P")_v (u)>=italic("P")_v (1)=0. $

在无穷处，复制使长度增加到原来的 $sqrt(2)$ 倍。这里允许在完备化 $K_v=CC$ 中操作，即使 $sqrt(2)$ 不在原来的 $QQ(i)$ 里也能用。把复制改成 $x mapsto (x/sqrt(2),x/sqrt(2))$，得到单位向量 $u_0$。接下来需要一个不会放大的映射把 $u_0$ 送回 1。只取第一个坐标，现在只能得到 $1/sqrt(2)$。下图两条箭头各表示一个映射。请先沿下方的箭头代入 $u_0$，再检查这个映射对任意向量是否都不增加长度。

#sketch(295,66,((36,17,235,17),(235,50,36,50,warm),(225,12,235,17),(225,22,235,17),(46,45,36,50,warm),(46,55,36,50,warm)),((36,17,sea),(235,50)),((13,24,[$1$]),(244,24,[$u_0$]),(88,0,[复制后同除以 $sqrt(2)$]),(89,31,[相加后除以 $sqrt(2)$])))
#figcap("图 17-2")[上方的映射把 1 送到 $u_0$，下方的映射把 $u_0$ 送回 1。]

考察 $(x,y) mapsto (x+y)/sqrt(2)$。由 $abs(x+y)^2<=2(abs(x)^2+abs(y)^2)$，这一步确实不会放大。于是 $italic("P")_v (u_0)=0$，再乘回 $sqrt(2)$，得到 $italic("P")_v (u)=(lambda/2)ln 2$。

现在想一想，若仍照第 7 章只按地点间的距离合并，单个地点的尺度为零，两个零只能合出零。下一页无穷处的尺度一定还要多出一部分才行。

#sec("17.8",[直和的局部公式])

分处两地的两个标量块各自很容易量，怎样把它们的读数合成对角矩阵的读数？第七章做直和，先除以地点尺度，把对数还原，相加后再取对数。改用自然对数，同样的程序把两块的读数 $a,b$ 合成

$ s ln(e^(a/s)+e^(b/s)) quad (s>0). $

若 $s=0$，规定取两数中较大的一个。比如有限处只有一个地点时，就用这条规定。多块就把括号里换成相应的和。这里用的直和必须在指定地点集 $S$ 的每一个地点分块，$S$ 要包含各块所有非平凡的地点。 下表中哪一行能解释上一节的 $lambda ln sqrt(2)$？

#align(center,table(columns:2,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[用哪种读数],[文献 [3] 定理 A.1 给出的尺度 $s$],[整体的 $H$],[$Delta(S)$],[有限处的 $italic("P")_v$],[$Delta(S)$],[无穷处的 $italic("P")_v$],[$Delta(S)+lambda/2$]))

*试做一个二值号码*　两个单格 1 的读数都是零。把 $a=b=0$ 代入，得到 $s ln 2$。若两地点相距 1，有限处读出 $ln 2$，无穷处却读出 $(1+lambda/2) ln 2$。

多出的那一项从哪里来？同时看这两份系数，无穷处的长度是 $sqrt(2)$，因而 $lambda ln sqrt(2)=lambda/2 ln 2$。有限处把两个 1 取最大，仍是 1，没有这笔增加。

#note[乘积与直和的规则要分开用。若只把两个单格 1 做张量积，得到的仍是单格 1，所有读数都是零。给它们各自留一个坐标块，才会得到上面的二值号码。]

#sec("17.9",[对角矩阵的局部值])

回到相距 1 的两点，取 $lambda=2$。矩阵 $A$ 的非零格子是两个分开的标量块 1 和 2。它们在每一处的读数都已确定，直和的算法也已经定好。尽管定理给出的是一族量法，对这张表，每一种都得给同一个答案。

无穷处的尺度为 $s=1+2/2=2$。标量 1 的读数是 0，标量 2 的读数是 $2 ln 2$。照上一页的算法，

$ italic("P")_infinity (A)=2 ln(e^(0/2)+e^((2 ln 2)/2))=2 ln 3. $

这里 $K=QQ(i)$ 只有一个无穷处。在 2 上方的每一处，尺度变为 1，且 $abs(2)_v=1/2$。所以

$ italic("P")_v (A)=ln(1+e^(2 ln(1/2)))=ln(5/4). $

其余有限处都把 2 读作大小 1。那里的两块各得 0，合起来为 $ln 2$。

#sub[右下角再多放几个因子]
将右下角的 2 换成质数 $p$ 的正整数次幂 $p^m$，把矩阵记作 $A_m$。在 $p$ 上方，若允许 $lambda$ 取任意正数，公式变成

$ italic("P")_v (A_m)=ln(1+p^(-m lambda)). $

随着 $m$ 增大，这个数严格减小。此时 $F_v (A_m)=1$，而 $H(A_m)=ln 2$，所以这处的偏差严格增大。开头的 $B$ 就是 $p=2,m=10$。仍取 $lambda=2$，在 2 上方它只得到 $ln(1+2^(-20))$。矩阵的秩和模 2 后的秩都没有变，这个读数却把两张表分开了。

#sec("17.10",[综合练习　估计余量])

继续看 $A$，仍取 $lambda=2$。两点相距 1，秩为 2，故 $H(A)=ln 2$。无穷处 $F_infinity (A)=sqrt(5)$，有限处 $F_v (A)=1$。先求出每处的偏差，

$ D_infinity &=ln 2+2 ln sqrt(5)-2 ln 3=ln(10/9), \
D_v &=ln 2-ln(5/4)=ln(8/5) quad (v " 在 2 上方"). $

其他处的偏差都为零。每处读数固定，所以期望就是读数本身。两组权重各为 1，偏差总和为 $ln(16/9)$。上界为 $2h_F (A)=ln 5$。相减还余 $ln(45/16)$。这部分去了哪里？

再看第 17.7 节中被减去的那一串差。无穷处给出 $2 ln 3-ln 2$，在 2 上方合计给出 $ln(5/4)-ln 2$，加起来恰是 $ln(45/16)$。它正是上界与偏差加权和之差。

#sub[怎样检查整页的对数]
先不按小数算。把三个结果分别还原成乘法，应该有

$ (10/9 times 8/5) times 45/16=5. $

左侧第一个括号量的是各处偏差，第二个因子来自比较定理的第二式。若你算出的第二个因子小于 1，先回去检查减号的方向。若你在同一质数上方找到了两处，也要检查是否把同一份数重复计算了。

#fresh()
#tag[第 17 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("引用","s17.3",[17.3 局部次数与乘积公式])[一般数域的局部次数之和与加权乘积公式按文献 [3] 第 A.1 节的约定使用，依赖数域的完备化理论。书内具体求出 5 在 $QQ(i)$ 中的两处。]

#scope("书内证明","s17.4",[17.4 高度])[在乘积公式的前提下证明整体数乘不改变高度，并给出非零有理数表的简化算法。]

#scope("前沿待核","s17.5",[17.5–17.6、17.8 阿代尔比较])[文献 [3] 定理 A.1 给出整体泛函、局部泛函的分布及直和规则。其构造用到格的高度、迹和概率测度，见原文 A.2–A.10。]

#scope("书内证明","s17.7",[17.7、17.9 局部偏差])[以比较定理为前提，从非负偏差推出期望下界与概率上界，并用直和公式计算对角矩阵的局部值。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(17,1,false)[在 $QQ(i)$ 中计算 $c=3i$ 的通常大小和各有限处的大小，直接验证加权乘积公式。]
#drill(17,2,false)[对 $T=(2/15,4/21,0)$，先找一张同高度的整数表，再求 $h_F (T)$。]
#drill(17,3,false)[把表换成只有一个非零格子的 $T=(3/2)$。仍在 $QQ(i)$ 中取 $lambda=2$。列出无穷处、2 和 3 上方的局部谱值，求 $h_F (T)$ 与各处偏差。]
#fresh()
#sub[概念辨析]
#drill(17,4,false)[两地相距 1，参数 $lambda=2$。把两个标量 1 做张量积，或在两地同时做直和，各得到什么表？比较两种结果在无穷处的读数。]
#drill(17,5,false)[若一个处的权重为 $1/2$，在那里的两种读数 10 和 6 被抽中的概率分别为 $1/4$ 和 $3/4$，而 $H(T)=8$，这一处给定理第二个和式贡献多少？为何不能把两种读数各乘 $1/2$ 就相加？]

#sub[方法选择]
#drill(17,6,false)[上限 $lambda h_F (T)=0.12$，所看处的权重为 $1/4$。偏差至少为 2 的概率至多是多少？阈值换成 $1/4$ 时还有有效限制吗？]
#drill(17,7,false)[某张表有 $lambda h_F (T)=0.03$。两个不同的处权重都是 $1/2$。它们是否可能各有 $4%$ 的机会使偏差达到或超过 1？若只看第一处，能给出的概率上限是多少？]
#drill(17,8,false)[在相距 1 的两点把 $A$ 的右下角换成 $1+i$，仍取 $lambda=2$。用第 17.3 节算出的大小求各处的 $italic("P")_v$，再求偏差的加权和。]
#sub[独立证明]
#drill(17,9,false)[把第 17.9 节的 $A$ 整体乘以任意非零 $c in K$。证明每处的 $D_v$ 都原样不动。能否只给第二行乘 $c$？]
#drill(17,10,false)[设 $T,U$ 都非零。先证明每一处都有 $F_v (T tensor U)=F_v (T) F_v (U)$。由此分别证明高度 $h_F$ 和偏差 $D_v$ 都对张量积相加。比较偏差时固定同一处和同一个局部泛函。]
#drill(17,11,false)[令 $x$ 为一地点的任意非零向量。在有限处，用复制和投影的想法证明 $italic("P")_v (x)=lambda ln F_v (x)$。怎样处理一个格子都不等于 1 的情形？]
#go(17)

#start(18,[阿贝尔码与切割秩])

#note[*本章回到二进制对数*　$log$ 表示 $log_2$，谱值 $H$ 也用这个单位。两地相距 1，共享一个二值号码，读数从上一章的 $ln 2$ 换回 1。]

有四张卡片，每张写着 0 或 1。前三张可以任意填写，第四张的数字要使四张卡片中 1 的总数为偶数。四个人围桌而坐，每人按顺序拿一张。

假如前三张是 $1,0,1$，最后一张就得放 0。假如第四个人看见自己的牌是 1，他能猜出前三张吗？

把他能想到的情形全列出来。

$ 001, quad 010, quad 100, quad 111. $

还有四种可能。他只知道前三张里有奇数个 1。反过来，若有人收走第二张，剩下三人凑在一起就能把它补回去。第四张叫作*校验位*，不过在补牌这件事上，四张牌的地位完全相同。

#sub[把整桌的可能性记下来]

按座位顺序写成的一个合法串叫作*码字*，合法串的集合叫作*码*，这里记作 $C$。这桌共有 $2^3=8$ 个码字，因为前三位各有两种选法，末位只有一种。

给每个座位配一个二维空间，基向量 $e_0,e_1$ 对应两种牌面。把每个合法串对应的格子填 1，其余填 0，就得到四阶张量

$ T_C=sum_((a,b,c,d) in C) e_a tensor e_b tensor e_c tensor e_d. $

请把桌子从中间分开，一边坐两人。每边都有四种牌面。两边相互核对时，究竟需要分清四种、两种，还是一种情况就够了？

#sec("18.2",[从校验规则到矩阵分块])

左边两张牌当行号，右边两张当列号。两边的顺序都取 $00,01,10,11$。从第一行填起，左边是 $00$，右边就得有偶数个 1，因此头尾两个格子填 1。把四行填完。

$ mat(1,0,0,1;0,1,1,0;0,1,1,0;1,0,0,1). $

第一行和第四行相同，第二行和第三行相同。把行列顺序一齐换成 $00,11,01,10$，表就变了样子。

$ mat(1,1,0,0;1,1,0,0;0,0,1,1;0,0,1,1). $

两个全 1 的方块各留一行一列，剩下 $I_2$。所以这次切割得到的秩为 2。两边只须核对彼此的奇偶性。

#sub[左侧人数增加，秩会不会增大]

改成左边十二人，右边仍是两人。左边有 $2^12=4096$ 种串，分成奇偶两类，各占一半。为什么恰好一半？只翻转第一张牌，就能让偶数类和奇数类一一配对。

因此新表里仍然只有两个全 1 的块，每块现在有 2048 行、2 列。保留两个不同的行，仍能挑出一个二阶单位矩阵。

#note[只要两边都坐了人，无论再加多少把椅子，这个校验码的切割秩始终是 2。下面要追问，哪一条性质使我们能把表整理成这样的方块？]

#fresh()
#metadata(none)<ix-18.2-1>
#sub[看起来差不多的两张表，差在哪儿]

整理四人偶校验码时，两行只要在同一列都有 1，就能合并。对任意矩阵也可以这样做吗？下面两图的行号、列号都从 0 开始，橙点表示 1，其余位置填 0。请看第 0 行和第 1 行，再比较第 1 列。

#sketch(294,114,((33,17,33,97,gray),(73,17,73,97,gray),(113,17,113,97,gray),(33,17,113,17,gray),(33,57,113,57,gray),(33,97,113,97,gray),(181,17,181,97,gray),(221,17,221,97,gray),(261,17,261,97,gray),(181,17,261,17,gray),(181,57,261,57,gray),(181,97,261,97,gray),(33,17,73,17),(33,57,73,57),(33,17,33,57),(73,17,73,57),(181,17,221,17),(181,17,181,57)),((33,17),(73,17),(33,57),(73,57),(113,97),(181,17),(221,17),(181,57),(261,97)),((28,1,[0]),(69,1,[1]),(109,1,[2]),(15,11,[0]),(15,51,[1]),(15,91,[2]),(176,1,[0]),(217,1,[1]),(257,1,[2]),(163,11,[0]),(163,51,[1]),(163,91,[2])))
#figcap("图 18-1")[两张表只在 $(1,1)$ 处不同。去掉这个点，秩会怎样变？]

左图前两行完全一样，第三行另占一列，秩为 2。右图的前两行也共享第 0 列，却不能合并。用第 0 行减去第 1 行，会得到只在第 1 列有 1 的行。现在三行可以化成三支坐标向量，秩升到了 3。

#sub[怎样由三个角确定第四个角]
若已知 $(0,0),(0,1),(1,0)$ 三处有点，我们希望 $(1,1)$ 那里也有点。从 $(0,0)$ 走到 $(0,1)$，位移 $(0,1)-(0,0)$ 只改变了列号。若同一步也能从 $(1,0)$ 走出去，第四角就补齐了。

这就给了我们寻找条件的方向。要能求出两串的差，还要能把这个差加到第三串上。接下来换一种发牌方式，看看怎样让这两步对任意码字都走得通。

#sec("18.3",[阿贝尔群与码])

把四张牌换成四只钟，每只钟只标 0、1、2 三个数。规定四个读数的和必须是 3 的倍数。下面两串都合格。

$ (2,1,0,0), quad (1,0,2,0). $

用第一串逐位减去第二串。第三位得到 $-2$，在三格钟面上要写成 1。结果是 $(1,1,1,0)$，也合格。因为两串的总和相减仍是 3 的倍数，把某一位加减 3 也不影响这个条件。

#sub[保留刚才真正用到的运算]

一个有限的符号集上规定加法。两个符号相加仍在集合内，加法满足交换律、结合律，有一个与任意符号相加都不改变它的零元，每个 $a$ 还有相反数 $-a$，满足 $a+(-a)=0$。这样的结构叫作*有限阿贝尔群*。例如模 2 的余数，模 3 的余数，甚至一对分别按模 2 和模 3 相加的余数都可以。

给每个位置选一个这样的群，按位加减。若非空的码 $C$ 满足任取两串 $u,v in C$ 都有 $u-v in C$，就称它为*阿贝尔码*。代入 $v=u$ 得到零串。再用零串减 $v$，得到 $-v$。最后 $u-(-v)$ 说明相加也行。用群论的话说，$C$ 是各位置符号群的乘积的一个子群。

#note[要分清两种加法。牌面编号可以按模 2 的规则相加，而张量中的系数可以是实数。前者决定哪一格填 1，后者用于矩阵的行运算。]

#fresh()
#metadata(none)<ix-18.3-1>
#sub[乘积里究竟乘了什么]

第一只钟有两格，第二只钟有三格。一共有 $2 times 3=6$ 种读数。把它们全写出来，每一行固定第一只钟的读数。

$ (0,0), quad (0,1), quad (0,2), \
  (1,0), quad (1,1), quad (1,2). $

所谓两个群的*直积*，就是把所有这样的有序对放在一起，规定各位按各自钟面的规则相加。例如

$ (1,2)+(1,1)=(0,0). $

第一位的和是 2，第二位的和是 3，两只钟各转了一圈。这里的乘号说的是取遍两边的一切搭配。运算时仍做加法。

现在只准用第一列中的两串。无论怎样相减，第二位总是零，结果必在第一列中。这两串沿用原来的加法，自己也构成一个群。我们称它为原来那个群的一个*子群*。

多准用一串 $(0,1)$，还行吗？试把它从 $(1,0)$ 中减去。

$ (1,0)-(0,1)=(1,2). $

这串不在允许的三串里。可见，哪怕选出的几串里有零串，也未必是子群。

把允许的串在表中圈出来。刚才三个圈恰好占了一个矩形的三个角。倘若要求圈出的那些串组成子群，就得继续添圈。第四个角是不是也一定要圈上？下一节再来回答。

#sec("18.4",[矩形的第四个角])

把阿贝尔码从任意位置分成两组，甚至可以把第一、三位放左边，第二、四位放右边。左边一串用 $a$ 表示，右边一串用 $b$ 表示。只要 $(a,b)$ 是码字，表里那个格子就填 1。

图中横向排列列号，纵向排列行号，橙点是已经知道的三个 1。沿左边的实线从 $(a,b)$ 走到 $(a',b)$，只改动了左半串。把同样的改动用在右上角，能断定问号处也填 1 吗？

#sketch(232,80,((64,20,173,20),(64,20,64,63),(64,63,173,63,gray),(173,20,173,63,gray)),((64,20),(173,20),(64,63)),((60,0,[$b$]),(170,0,[$c$]),(39,16,[$a$]),(37,59,[$a'$]),(170,58,[?])))
#figcap("图 18-2")[两条竖边代表同一改动，行号从 $a$ 变为 $a'$，列号不变。]

先求改变量，再加到右上角的码字上，

$ (a',b)-(a,b)=(a'-a,0), $
$ (a,c)+(a'-a,0)=(a',c). $

每一步的结果都在码里，所以第四个格子也填 1。任取 $a$ 行已有的 1，在 $a'$ 行的同一列也一定是 1。两行交换再做一次，便知这两行完全一样。

两行若没有共同的 1，它们占用的列就完全分开。因此删去零行零列，再把相同行排到一起，便只剩互不共行、互不共列的全 1 矩形。每块留一行一列，得到单位矩阵。切割秩就等于矩形的块数。

#sec("18.5",[由基数计算切割秩])

假如只告诉你一张表有几行、几列、几个 1，能算出有几个矩形吗？还得知道一件事。各块是否一样大？

固定一个实际出现过的行号 $a$，从中挑出一格 1，列号为 $b$。若这一行还有另一格 1，列号为 $c$，那么

$ (a,c)-(a,b)=(0,c-b). $

所以把整行的合法列号都减去 $b$，就得到行号为零的那一行里的合法列号。倒过来，给零串所在行的任意码字加上 $(a,b)$ 就能回去。这是一一对应，说明各个非零行含有同样多个 1。对列也能照做。

设共有 $r$ 个矩形，每块 $h$ 行、$w$ 列。左边出现过的不同串数记为 $L$，右边记为 $R$。总共有 $|C|$ 个 1。按块数得

$ L=r h, quad R=r w, quad |C|=r h w. $

把头两式相乘，再除以末式，矩形的长和宽都消掉了。

#note[*阿贝尔码的切割秩*　把所有码字分别投影到两侧，重复的串只数一次。切割秩为
$ r=(L R)/|C|. $]

回看四人桌，$L=R=4$，$|C|=8$，所以 $r=2$。若左边一人都没有呢？左半串只有空串这一种，右边保留全部码字。公式给出 $r=1$，正好是把非零张量摊成一行时的秩。

#fresh()
#metadata(none)<ix-18.5-1>
#sub[还没列出码字，能不能先算出块数]

试着设计一个码。左右两人各自还有一张私有的牌，此外两人共用一张牌。把三张牌记作 $u,v,s$，都只取 0 或 1。合法串就是

$ (u,s) quad (s,v). $

这里中间的空隙表示左右分组。总共有八个合法串。左边看到 $(u,s)$，右边看到 $(s,v)$。即使左右两边的串都各有四种，双方需要核对的仍然只有 $s$。请看下表中行号与列号的顺序。浅橙色区域分别对应 $s=0$ 和 $s=1$，找出每一块中可以自由选取的号码。

#align(center,table(columns:5,inset:6pt,stroke:none,fill:(x,y)=>if x==0 or y==0 {pale} else if (x<=2)==(y<=2) {rgb("#faeade")},[左＼右],[00],[01],[10],[11],[00],[1],[1],[0],[0],[10],[1],[1],[0],[0],[01],[0],[0],[1],[1],[11],[0],[0],[1],[1]))
#figcap("表 18-1")[左边按第二位分组，右边按第一位分组。相同的行和列都排在一起。]

这次换个问法。若左右各自从出现过的串中随意取一个，有多少比例能配成合法串？十六次配对有八次成功，一半。若共享牌有三种值，成功的比例就变成三分之一。

一般阿贝尔码的 $L R$ 个格子里，正好 $abs(C)$ 个填 1。等大的 $r$ 个块说明，不管你先挑哪一行，只有全部列的 $1/r$ 能配上它。从这里也能发现 $r=L R/abs(C)$。

#note[如果有一边多加一张自由的牌，整表的合法串数和那一侧的串数同时加倍，块数就不动。试把自由的牌改成两边共享的牌，自己数一下哪几个数加倍。]

#sec("18.6",[三元码的例子])

选两个三格钟面的读数 $a,b$，把它们分给四个人，依次写下

$ a, quad b, quad a+b, quad a-b. $

一切加减都按模 3 做。比如 $a=1,b=2$ 时，整串为 $(1,2,0,2)$。由头两位可以找回 $a,b$，所以一共有九个码字。两串相减，对应的正好是两组 $a,b$ 相减，故这也是阿贝尔码。

假如只给你后两位 $c=a+b$ 和 $d=a-b$，可以找回原来的牌吗？

将两式相加，得到 $2a=c+d$。钟面上怎样除以 2？注意 $2 times 2$ 除以 3 余 1。两边再乘一次 2，便得 $a=2(c+d)$。同理 $b=2(c-d)$。刚才的 $(0,2)$ 果然给出 $a=1,b=2$。

若手上一张原牌和一张和差牌，直接加减就能补回另一张原牌。至此我们证明了，任意两人都能确定整个码字。

#sub[比较两种切割]

单独隔开一人，这边有三种写法，对面有九种，秩为 $3 times 9/9=3$。两人对两人，双方都有九种，秩为 $9 times 9/9=9$。

#note[把 3 换成 2 就出了问题。模 2 时 $a+b=a-b$，只有后两位无法还原原牌。要算切割秩，务必数清每一侧实际出现过几种串。]

#fresh()
#sub[模 4 时，怎样求不同输出的个数]

把三格钟改成四格钟。仍然写 $a,b,a+b,a-b$，沿中间剪开。给你后两位 $(c,d)=(0,0)$。原来的 $a,b$ 是多少？

$(0,0)$ 和 $(2,2)$ 都合格，因为 $2+2$ 是 4 的倍数。由 $2a=c+d$ 无法唯一确定 $a$。要数右边有多少种串，是否必须把十六个输入全部试一遍？

#sub[两个输入何时有相同的输出]
既然 $(2,2)$ 和 $(0,0)$ 的输出相同，给任意 $a,b$ 都加上 2，也不会改变输出。是否还有第三个输入给出同一结果？设两次输入的差为 $(u,v)$。两次输出相同，说明

$ u+v=0, quad u-v=0 quad ("模" 4). $

第二式给 $u=v$，第一式就变成 $2u=0$。在四格钟上只能是 $u=0$ 或 $u=2$。因此每个出现过的输出恰有两个来源。下图的每一组从左到右表示 $(a,b)$ 到 $(a+b,a-b)$ 的对应。先算出 $1+2,1-2$ 的余数，再用 $(3,0)$ 重算一遍。

#sketch(282,78,((51,13,111,38),(51,63,111,38),(198,13,241,38,warm),(198,63,241,38,warm)),((51,13,sea),(51,63,sea),(111,38,sea),(198,13),(198,63),(241,38)),((17,7,[$(0,0)$]),(17,57,[$(2,2)$]),(114,32,[$(0,0)$]),(164,7,[$(1,2)$]),(164,57,[$(3,0)$]),(245,32,[$(3,3)$])))
#figcap("图 18-3")[两对输入各自合到一起。按位相减，两对的差都是 $(2,2)$。]

十六个输入每两个对应一个输出，故输出共有八种。完整码字仍有十六个。于是 $L=16,R=8$，切割秩为 $16 times 8/16=8$。整个计算只用到加减，无须在模 4 下除以 2。

#sec("18.7",[数轴上的切割积分])

让第 18.6 节的四人依次站在数轴的 0、1、4、6 处。把刀放在相邻两人之间，三次切割秩分别为 3、9、3。像第五章那样，每一段用长度乘切割秩的二进制对数，得到

$ 1 log 3+3 log 9+2 log 3=9 log 3. $

这个数真能给出整张码表的谱值吗？第四章的共享号码可以直接认出凸包，这里四个人拿的牌都不同。接下来需要一条定理。

#sub[引用文献 1 附录 A 定理 A.1]

给第 $j$ 位安排地点 $x_j$，位置合在一起记作 $x$。同一地点的下标合并处理。取一个标准高斯向量 $g$，各坐标独立且服从标准正态分布。把投影 $g dot x_j>t$ 的位置放一边，其余放另一边。切割秩记作 $r_g (t)$。

对阿贝尔码 $C$，定义在整个欧氏空间上的任一相容普通谱系统都给出相同的值。用二进制对数计量，有

$ H(T_C;x)=sqrt(2 pi)/2 EE_g integral_(-infinity)^infinity log r_g (t) dif t. $

固定 $g$，积分只要把每段空隙的长度乘相应高度再相加。若所有点沿单位向量 $u$ 共线，原来长 $l$ 的一段，投影后长 $abs(g dot (l u))=l abs(g dot u)$。每段都乘同一个倍数。若顺序颠倒，切口两侧交换，秩不变。这个倍数的平均是多少？

#fresh()
#metadata(none)<ix-18.7-1>
#sub[把积分还原成一张表]

先取数轴上四个点 $0,1,4,6$，暂时固定 $g=-2$。投影依次为 $0,-2,-8,-12$。按从小到大排列后，让 $t$ 从左向右移动。请先看第二行，超过 $t$ 的点数每次少一个，再依照第 18.6 节填写第三行。

#align(center,table(columns:4,stroke:0.4pt+gray,inset:5pt,fill:(x,y)=>if x==0 or y==0 {pale},[阈值所在区间],[$(-12,-8)$],[$(-8,-2)$],[$(-2,0)$],[超过阈值的点数],[3],[2],[1],[切割秩],[3],[9],[3],[区间长],[4],[6],[2]))
#figcap("表 18-2")[最左和最右的无界区间把四点放在同一侧，秩为 1，对数为 0。]

在三个区间内，函数 $log r_(g)(t)$ 都是常数。改变有限个端点上的取值不影响积分，故积分正好是
$ 4 log 3 + 6 log 9 + 2 log 3 =18 log 3. $

刚才的结果比直接在数轴上算出的大一倍，原因是每段长度都乘了 $abs(-2)=2$。接下来对 $g$ 求平均，必须先算清楚这个伸缩倍数的平均值。

#note[本节从高斯切割公式推出数轴算法。原公式还要证明切割积分等于所有相容谱系统的共同值。文献 [1] 附录 A 先研究沿线段复制码字怎样改变谱值，再按投影的先后次序构造上下界。其证明还用到交换矩阵族的同时三角化及凸多面体的几何性质。]

#fresh()
#metadata(none)<ix-18.7-2>
#sub[斜着放的线段怎样校准]

先看水平单位线段。它投下的影子长 $abs(g_1)$，第 5.8 节已知这个数的平均是 $sqrt(2/pi)$。现在把单位线段转到 $y=x$ 的方向。原来的式子变成

$ abs(g dot u)=abs(g_1+g_2)/sqrt(2). $

这两个长度可能差得很远。试取 $g=(1,-1)$，水平线段投下的长度是 1，斜线段却只投出一个点。

#sub[转动的是尺子，还是整张纸]
把坐标轴转一下，令新第一轴顺着 $u$。那么 $g dot u$ 正好是 $g$ 沿新第一轴的坐标。现在只须问，转过坐标轴以后，这一堆随机点的分布变了吗？

把 $d$ 个独立标准正态坐标的密度相乘。在点 $x=(x_1,...,x_d)$，联合密度为

$ (2pi)^(-d/2) e^(-(x_1^2+...+x_d^2)/2). $

旋转既保持到原点的距离，也保持体积。把一个区域整个转过去，里面各处的密度和对应的小块体积都保持原样，落入这一片的概率便不变。这叫*旋转不变性*。所以 $g dot u$ 与 $g_1$ 同分布。

对非零向量 $v$，取 $u=v/norm(v)$，用附录 C.3 的平均值便得

$ sqrt(2pi)/2 EE_g abs(g dot v)=sqrt(2pi)/2 norm(v) sqrt(2/pi)=norm(v). $

这就验证了前面数轴上的算法。即使两段方向不同，只要积分能拆成两段投影长度的和，也可以逐段求平均。两段共用一个 $g$，求和的平均并不要求它们独立。

#sec("18.8",[正方形上的投影])

把第 18.6 节的四个人放在边长为 1 的正方形顶点，沿边依次标为 $A,B,C,D$。猜一猜，算谱值时能不能只量两条对角线？ 左图橙线连接两对相对顶点。右图横向表示阈值 $t$ 递增，纵向表示 $log r_(g)(t)$。请比较只隔开一个顶点、隔开相邻两个顶点时，分别切断了几条橙线。

#sketch(260,104,((18,12,100,12),(100,12,100,94),(100,94,18,94),(18,94,18,12),(18,12,100,94,warm),(100,12,18,94,warm),(151,91,231,91,gray),(151,91,151,65),(151,65,176,65),(176,65,176,39),(176,39,206,39),(206,39,206,65),(206,65,231,65),(231,65,231,91)),((18,12),(100,12),(100,94),(18,94)),((5,2,[$A$]),(104,2,[$B$]),(105,87,[$C$]),(5,87,[$D$]),(177,19,[$2 log 3$]),(146,47,[$log 3$])))
#figcap("图 18-4")[从左到右，切割秩依次为 3、9、3，台阶高度相应为 $log 3,2 log 3,log 3$。]

一条直线若单独隔开一个顶点，就只切开一条对角线。若把四点分成两对，只可能是相邻的两点同侧。为什么？两条对角线有共同的中点，不可能整条落在直线的不同侧。于是两条对角线都被切开了。

第 18.6 节算出的两个秩正是 3 和 9。所以无论怎样投影，台阶高度恰好等于被切开的对角线条数乘 $log 3$。若有投影重合，相应的空隙长为零。

对单条对角线，切开它的门槛区间长度就是两端的投影距离。第 18.7 节公式把这段距离平均并校准，就还原了原长。两条各长 $sqrt(2)$，答案是

$ H(T_C;x)=2sqrt(2) log 3. $

#fresh()
#sub[两条对角线的投影重叠时怎样计数]

用一组坐标检验上面的推导。令正方形的四点依次为 $(0,0),(1,0),$ $(1,1),(0,1)$，取 $g=(3,1)$。暂不把它化成单位向量，第 18.7 节用到的投影本来就允许伸缩。四个数从小到大为

$ g dot A=0, quad g dot D=1, quad g dot B=3, quad g dot C=4. $

先在上图找出两个区间 $A C$、$D B$。任取一个横坐标 $t$，数一数有几段覆盖它。下图的纵坐标就是这个数，暂时省去因子 $log 3$。

#sketch(300,157,((52,25,276,25,gray),(52,25,276,25),(108,55,220,55,warm),(52,97,52,143,gray),(108,97,108,143,gray),(220,97,220,143,gray),(276,97,276,143,gray),(52,143,276,143,gray),(52,143,52,119),(52,119,108,119),(108,119,108,95,warm),(108,95,220,95,warm),(220,95,220,119,warm),(220,119,276,119),(276,119,276,143)),((52,25,sea),(276,25,sea),(108,55),(220,55)),((13,18,[$A C$]),(13,48,[$D B$]),(45,5,[$A$]),(269,5,[$C$]),(102,34,[$D$]),(215,34,[$B$]),(49,67,[0]),(105,67,[1]),(217,67,[3]),(273,67,[4]),(29,88,[2]),(29,112,[1]),(29,136,[0]),(137,106,[两段重合])))
#figcap("图 18-5")[上图给出两条对角线投出的区间。下图每覆盖一次，台阶就增加一个单位。]

在 0 到 1 间，仅 $A C$ 的两个端点被分开。在 1 到 3 间，两对端点都被分开。越过 3 以后，$D,B$ 已经在同侧。按台阶数面积得到 $1 times 1+2 times 2+1 times 1=6$。直接加区间长却只用算 $4+2=6$。两种算法还都要乘 $log 3$。

#sub[为什么不沿四条边来数]
若只隔开一个顶点，会切开两条边，若隔开相邻的一对，仍切开两条边。就算给每条边同一个乘数，也无法同时做出 1 和 2 两种高度。要想到选对角线，可以先画这两种切割，找出哪些线段恰好能让数目跟着翻倍。

#sec("18.9",[综合练习　奇校验])

四人桌改一下规矩，1 的个数必须是奇数。新码里没有零串，拿任意一串减去自己都会出界。能否仍用这一章的公式？

试着只翻转第四张牌。每个奇数串都变成偶数串，再翻一次，原样回来。这是第四个地点交换两个基向量，属于可逆的局部操作。张量的谱值不变，每一刀的秩也不变。

一般地，在各位置选好一串固定增量 $v$，给原来的每个码字都加同一个 $v$，所得集合叫作*陪集* $C+v$。每一位不过做了一次可逆的改名。两边不同串的数目都不变，完整码字数也不变，所以切割秩的计数公式仍然适用。

#sub[怎样辨认藏着的平移]
拿到一个不含零串的非空码 $D$，不妨随手挑一串 $d in D$，把每串都减去 $d$。新集合一定含零串。若它对减法封闭，就已经找到了一个阿贝尔码 $C=D-d$，加回去便有 $D=C+d$。

如果这次减去 $d$ 失败，换另一串会不会成功？假设真有 $D=C+v$，则 $d=c+v$，其中 $c in C$。所以 $D-d=C-c=C$。无论挑哪一串，都应该一次成功。于是我们有了一个只用减法的检验办法。

#fresh()
#tag[第 18 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","s18.4",[18.4–18.6 切割秩])[由码字对减法封闭推出矩形分块，再用平移证明各块等大，得到 $r=L R/abs(C)$。]

#scope("前沿待核","s18.7",[18.7 高斯切割公式])[文献 [1] 附录 A 定理 A.1 给出任意阿贝尔码的共同谱值。一般证明还需沿线段复制码字及同时三角化。]

#scope("书内证明","s18.7",[18.7–18.8 直线与正方形])[以高斯切割公式和标准正态分布的旋转不变性为前提，推出数轴算法和正方形上三元码的对角线公式。]

#scope("书内证明","s18.9",[18.9 陪集])[证明整体平移码字不改变切割秩与谱值，并给出判断一个非空码是否为陪集的充要条件。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(18,1,false)[给四人偶校验码。单独隔开第一人，列出全部行号和列号，求 $L,R,abs(C)$ 以及切割秩。]
#drill(18,2,false)[在模 3 的码 $(a,b,a+b,a-b)$ 里，已知后两位是 $(1,2)$，恢复头两位。若改成模 4，这对后两位能出现吗？]
#drill(18,3,false)[第 18.5 节的例子中，把共享牌 $s$ 的取值数改成 3，私有牌仍各取两值。再在左边增添一张二值私有牌，块数如何变化？]
#sub[概念辨析]
#drill(18,4,false)[只保留两个二进制位上的 $00,01,11$。画出表，算实际秩。若把计数公式硬套进来，会得到什么？从表里指出减法证明失败的那一格。]
#drill(18,5,false)[一个非空码的任意两串相加仍在码里。若每位都取有限阿贝尔群的值，是否还得另查减法封闭？从一串不断加自己想起。]
#drill(18,6,false)[两位码只保留 $00,11$。甲说先把牌名模 2，乙说算秩用实数，两人矛盾吗？若连系数也模 2，矩形法给出的秩会变吗？]

#fresh()
#sub[方法选择]
#drill(18,7,false)[三格钟面上的五位串要求总和除以 3 余 1。沿第二位后面剪开，求 $L,R,|C|$ 和切割秩。若五人站在数轴的 $0,1,2,5,8$ 处，求谱值。]
#drill(18,8,false)[把第 18.6 节的四人放到边长为 3 和 4 的长方形上，求谱值。下图灰线表示边，青线表示两条对角线，从左往右只移动 $C$。再把点沿边依次变成 $(0,0),(4,0),(3,3),(0,3)$，原来的算法还行吗？最后把第三点移到 $(1,1)$。找一刀，两条对角线都没被切断，秩却为 9。改连哪些线段能算出新的谱值？]

#sketch(304,77,((14,65,82,65,gray),(82,65,82,14,gray),(82,14,14,14,gray),(14,14,14,65,gray),(14,65,82,14),(14,14,82,65),(118,65,186,65,gray),(186,65,169,14,gray),(169,14,118,14,gray),(118,14,118,65,gray),(118,65,169,14),(118,14,186,65),(222,65,290,65,gray),(290,65,239,48,gray),(239,48,222,14,gray),(222,14,222,65,gray),(222,65,239,48),(222,14,290,65)),((14,65),(82,65),(82,14),(14,14),(118,65),(186,65),(169,14),(118,14),(222,65),(290,65),(239,48),(222,14)),((2,61,[$A$]),(86,61,[$B$]),(86,5,[$C$]),(2,5,[$D$]),(106,61,[$A$]),(190,61,[$B$]),(173,5,[$C$]),(106,5,[$D$]),(210,61,[$A$]),(294,61,[$B$]),(242,36,[$C$]),(210,5,[$D$])))
#figcap("图 18-6")[第 8 题　比较中图和右图，哪一步使两条对角线不再相交？]

#drill(18,9,false)[把正方形四人投影到 $g=(1,-1)$。不用取平均，分别按台阶和对角线区间求这一次的切割积分。投影重合的两个点怎么办？]
#sub[独立证明]
#drill(18,10,false)[把第 18.6 节的三格钟改成 $m$ 格钟，$m>=2$。沿头两位与后两位之间剪开。证明 $m$ 为奇数时秩为 $m^2$，偶数时为 $m^2/2$。]
#drill(18,11,false)[设非空码 $D$ 的任意三串 $u,v,w$ 都满足 $u-v+w in D$。证明它是某个阿贝尔码的陪集，并证明反过来也成立。]
#go(18)

#start(19,[向量配置与最大权基])

从下表中选两列，使它们组成平面的一组基，且总分尽可能高。请先看末行，再检查两列是否线性无关。

#align(center,table(columns:5,inset:(x:8pt,y:5pt),stroke:none,fill:(x,y)=>if y==0 {pale},[列号],[1],[2],[3],[4],[向量],[$vec(1,0)$],[$vec(0,1)$],[$vec(1,0)$],[$vec(1,1)$],[分数],[8],[5],[7],[4]))

第一列和第三列的总分最高，可这两列相同，线性组合无法得到 $(0,1)$。若保留第一列，分数最高的可用列是第二列，两列共 13 分。超过 13 分的只有刚才排除的一对，故这是最优解。

一个向量为什么要列两次？若两列分别代表两个地点的相同数据，单次选基时它们不能同时入选，多次选基时却可以交替入选。我们想知道，同一个向量分布在不同地点，会给张量的谱值带来什么影响。

#sub[把题目改小一点]

只有一行，只有两列，两列写的都是 1。每次选一列就够。做三轮，用字母 $A,B$ 记列号。若规定 $A$ 选两次，$B$ 选一次，就有三种次序。

$ A A B, quad A B A, quad B A A. $

给两列各发一张纸，只记它在第几轮被选中。两张纸怎样配才不重不漏？这一章将把配对结果写成张量，用谱值来衡量不同安排带来的好处。

#fresh()
#metadata(none)<ix-19.1-1>
#sub[不必把每一组基都列出来]

四列选两列只有六种选法。如果三十列选十列，逐一检验就要算 $binom(30,10)=30045015$ 次行列式。能不能按分数从高到低依次考察各列？只要新列能使已选各列的秩增加，就选取它。选够一组基就停。这样的算法叫作*贪心算法*。

这样每次都选当前可选的最高分列，最后的总分一定最高吗？比如一开始选了 8 分的列，会不会使两列 7 分的都无法入选，最后不得不用 1 分的列补足？

#sub[分数最高的前几列中，最多能选几列]
设已经按分数排好。任何一组基在前 $j$ 列中选取的列数，都不超过这 $j$ 列的秩。贪心算法跳过某一列，说明它能由前面选中的列表示。因此已选各列张成前 $j$ 列的空间，又线性无关，个数恰好等于这个秩。

回到开头的例子，沿第三行从左向右看。哪一步考察了一列新向量，秩却不变？

#align(center,table(columns:5,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[按分数排序的列号],[1],[3],[2],[4],[分数],[8],[7],[5],[4],[看到这里的秩],[1],[1],[2],[2],[是否收下],[是],[否],[是],[否]))
#figcap("表 19-1")[每次秩增加 1，才有机会多拿一列。达到总秩后，余下的列都可跳过。]

任取另一组基，也按原来的次序排列。设其中第 $k$ 个入选的列排在第 $j$ 位。此时前 $j$ 列的秩至少为 $k$，故贪心算法已经选了至少 $k$ 列。它第 $k$ 次选中的列就不会比对方晚，得分也不会较低。对所有 $k$ 求和，证明贪心算法给出一组*最大权基*，即总分最高的基。

#sec("19.2",[多轮选择与排列])

回到两列均为 1 的例子，仍做三轮。第一列入选两次，记下轮号，有 $12,13,23$ 三种记录。第二列入选一次，有 $1,2,3$ 三种记录。例如第一张纸写 $13$，第二张就只许写 2，否则有一轮选了两列，另一轮没有选列。

依次用 $12,13,23$ 作行号，$1,2,3$ 作列号。把能够配对的格子填 1，得到左边的矩阵。本章要用行列式检验每轮能否组成基，因而会得到右边的矩阵。为什么中间一格变了号？

$ mat(0,0,1;0,1,0;1,0,0) quad
mat(0,0,1;0,-1,0;1,0,0). $

用 $e_1,e_2,e_3$ 代表三轮。按第一张纸的顺序排两列，再补上第二张纸的那一列。请先数第二行的逆序对，再看最后一列的符号。

#align(center,table(columns:3,inset:5pt,stroke:none,fill:(x,y)=>if y==0 {pale},[两张纸],[列的排列],[行列式],[$12,3$],[$e_1,e_2,e_3$],[1],[$13,2$],[$e_1,e_3,e_2$],[$-1$],[$23,1$],[$e_2,e_3,e_1$],[1]))

第二种排法要交换一次才回到标准顺序，第三种需要两次。不能配对的格子里一定有重复列，行列式恰为零。

两张表的秩都等于 3，给第二行乘一个 $-1$ 就能从一张变到另一张。一般问题里还要保留每轮所选列的实际行列式，因此从现在起，我们都按右边的办法记。

#sec("19.3",[子集与基向量])

本节轮号和标准基的下标都从 1 数起。有 $n$ 轮，每张纸正好填 $k$ 个不重复的轮号。规定从小到大写。可能的纸张数是

$ binom(n,k)=n!/(k!(n-k)!). $

先从 $n$ 个轮号中按次序选出 $k$ 个，共 $n(n-1)dots(n-k+1)$ 种。每一张纸会因为顺序不同出现 $k!$ 次，除掉这份重复就得到上式。空纸只有一种写法，约定 $0! = 1$。

若想把两张纸拼起来，能否让记号自己判出重复轮号，顺便记下排列的正负？给每张纸配一支新的基向量。比如 $n=3,k=2$，三支分别写成

$ e_1 ∧ e_2, quad e_1 ∧ e_3, quad e_2 ∧ e_3. $

它们张成的空间叫作*第二外幂*。一般的 $k$ 就叫第 $k$ 外幂。第零外幂只有一支基向量，记作 1。

#sub[这个乘号怎样算]

运算 $∧$ 叫作*楔积*，读作“楔”。拼接两排轮号，若有重复就得零。没有重复，就逐次交换相邻两项排成升序，每交换一次乘 $-1$。这个符号与怎么交换无关，因为每次相邻交换都会改变逆序对数的奇偶性。

对线性组合，逐项相乘再相加。试把两根平面向量展开。

$ (a e_1+b e_2) ∧ (c e_1+d e_2) \
=a d(e_1 ∧ e_2)+b c(e_2 ∧ e_1) \
=(a d-b c)(e_1 ∧ e_2). $

剩下的系数正是两列的行列式。上一页的符号也可以用同一条规则读出来。

#fresh()
#metadata(none)<ix-19.3-1>
#sub[交换一次为什么非得变号]

行列式有一条重要性质，出现两列相同的向量时值为零。现在想定义一种运算 $star$，要求它对每个变量分别线性，还要满足每个向量与自身相乘得零。

光规定 $e_1 star e_1=e_2 star e_2=0$ 够吗？把 $e_1+e_2$ 和自己拼一次。

$ 0=(e_1+e_2) star (e_1+e_2) \
=0+e_1 star e_2+e_2 star e_1+0. $

两项要相消，就只能有 $e_2 star e_1=-e_1 star e_2$。同理，任意 $u,v$ 都得满足 $v star u=-u star v$。在实数里，若规定重复就归零，却规定换序不变号，上面的展开会迫使两种顺序的结果都为零。

#sub[数一数拼接后的逆序对]
把两组轮号 $2,4$ 和 $1,3$ 拼在一起。图中上排是拼接后的次序，下排是升序，同一个号码用线段连接。先沿橙线看 1 要越过几个数，再看 3。线段为什么会相交？

#sketch(268,86,((48,15,186,15,gray),(48,70,186,70,gray),(48,15,94,70),(94,15,186,70),(140,15,48,70,warm),(186,15,140,70,warm)),((48,15,sea),(94,15,sea),(140,15),(186,15)),((44,0,[2]),(90,0,[4]),(136,0,[1]),(182,0,[3]),(44,73,[1]),(90,73,[2]),(136,73,[3]),(182,73,[4]),(208,9,[拼好]),(208,64,[排好])))
#figcap("图 19-1")[每一对交叉对应一个逆序对。1 要越过两项，3 要越过一项。]

两个号码上下两排的相对次序相反，连线才会相交。图中共交叉三次，得到 $-e_1 ∧ e_2 ∧ e_3 ∧ e_4$。若第二组换成 $1,4$，最后必有两个 4 挨在一起，结果为零。这个例子也说明，计算时往往只需数跨越两张纸的逆序对。

#fresh()
#metadata(none)<ix-19.3-2>
#sub[外积和楔积，分别留下了什么]

取实向量 $u=(1,2),v=(3,4)$。要记住第一支的每个分量与第二支的每个分量的乘积，第 2.11 节教过我们做一张表。若只想知道它们围成的平行四边形的有向面积，能不能从表里直接读出来？

$ M=u v^T=mat(3,4;6,8). $

顺着副对角线，从右上格减去左下格，得 $4-6=-2$。这恰是 $u ∧ v$ 在基向量 $e_1 ∧ e_2$ 下的系数。表里有四个数，楔积只取了其中两个的差。

一般地，设两支向量在同一组基下有 $n$ 个坐标。先按双线性展开，再把 $i>j$ 的项交换顺序。重复的指标消失，每一对不同的指标留下两项。

$ u ∧ v=sum_(1<=i<j<=n) (M_(i j)-M_(j i)) (e_i ∧ e_j). $

所以从外积表能读出楔积。反过来呢？

#sub[用两支相同的向量试一试]

让 $v=u!=0$。矩阵 $u u^T$ 的每一列都是 $u$ 的倍数，而且至少有一列非零，故秩为 1。它关于主对角线对称。做差以后所有系数都是零，所以 $u ∧ u=0$。把 $u$ 换成 $2u$，外积表变为原来的四倍，楔积仍为零。原表无法恢复。

#note[本书称 $u v^T$ 为外积，称 $u ∧ v$ 为楔积。第二外幂是由这些楔积张成的向量空间。查别的书时若见到“外积”，先看结果是一张乘积表，还是把两个向量对调就变号的量。]

#sec("19.4",[从行列式到张量坐标])

回到本章开头的四列。做两轮，第一轮选第 1、2 列，第二轮选第 1、4 列。于是四张纸的内容依次是

$ {1,2}, quad {1}, quad ∅, quad {2}. $

给每轮留两行。选中的列向量只写进它所在轮的两行，其他行补零。先按原来的列号排列，同一列内再按轮号排列。第一列选了两次，所以新矩阵的前两列都来自它。

$ mat(1,0,0,0;0,0,1,0;0,1,0,1;0,0,0,1). $

交换中间两列，上方两行只在前两列有数，下方两行只在后两列有数。两个二阶方阵的行列式都是 1。交换了一次，所以原格子填 $-1$。

#sub[同样的次数，换个分配]

保留第一列两轮都选。把第二列和第四列都放在第一轮。这次仍然挑了四列，但是其中三列都挤在开头两行。三根平面向量必定相关，格子填零。

再把四列的选取次数改为 $(1,1,1,1)$。让第一轮选第 1、3 列，第二轮选第 2、4 列。每一轮数量正好，第一轮的两列却相同。

#note[这里的行列式同时检验两个条件。每轮得选够规定的列数，每轮的列还得线性无关。只知道每张纸写了几个数，并不能保证这几张纸能配成一组。]

#sec("19.5",[按选取次数构造张量])

设 $s$ 个列向量 $v_1,dots,v_s$ 能张成 $r$ 维空间。一共做 $n$ 轮，第 $i$ 张纸上写轮号集合 $S_i$，每个轮号都在 1 到 $n$ 之间。把 $S_i$ 当第 $i$ 个下标的基向量标号。

怎样给格子 $(S_1,dots,S_s)$ 填数？共留 $r n$ 行。凡 $j in S_i$ 就取一列，把 $v_i$ 写进第 $j$ 组的 $r$ 行，其余行填零。仍先按 $i$、后按 $j$ 排列。总列数不是 $r n$ 就填零，否则填所得方阵的行列式。

若某轮多于 $r$ 列，这些列必然相关。若总数正确而有一轮选少了，必有另一轮多选。剩下的情形各轮正好选 $r$ 列，把同轮的列排在一起，行列式便是各轮行列式之积乘一个排列符号。结果非零，当且仅当每轮都挑成了一组基。

#sub[按纸张长度分开算]

只取 $|S_i|=k_i$ 的格子，所得张量记作 $T_n (k)$，其中 $k=(k_1,dots,k_s)$。第 $i$ 个下标有 $binom(n,k_i)$ 个基向量。若一套次数根本排不成合法的选择，$T_n (k)$ 就是零张量。

这正是第 19.3 节的外幂。给轮号空间取基 $e_1,dots,e_n$，例如 $S_i={2,5}$ 对应 $e_2 ∧ e_5$。所以第 $i$ 个下标对应的坐标空间可取第 $k_i$ 外幂。若总列数是 $r n$，把刚才填好的列依次作楔积，在最高次外幂那支基向量前的系数，恰好就是格子里的行列式。

把第 $i$ 个下标放在 $x_i$。这一章统一改用自然对数，记

$ P_x (T)=(ln 2) H(T;x). $

这里 $H$ 是一套固定的普通谱泛函，以 2 为底。下标 $x$ 提醒我们地点已经给定。$P_x$ 不对各套系统取上确界，也与第 17 章按数域的处编号的 $P_v$ 不同。两点相距 $d$ 时，秩为 $R$ 的矩阵读数就是 $d ln R$。

#sec("19.6",[两列情形的二项系数])

两列仍都是一维的 1，分别放在数轴的 0 和 1 处。第一张纸写 $k$ 个轮号，第二张写 $n-k$ 个。每张纸只有一种合法搭档，即把自己缺的轮号全写上。

所以 $T_n (k,n-k)$ 每行每列恰有一个非零格子，值为 1 或 $-1$。重排列，再给需要的行改号，就变成单位矩阵。它的秩为 $binom(n,k)$，谱值为 $ln binom(n,k)$。

若做五轮，$k$ 依次取 0 到 5，各组的秩依次是

$ 1, quad 5, quad 10, quad 10, quad 5, quad 1. $

尽量平分轮数最好。可以把这个观察证明吗？把相邻的两项相除，阶乘消去，得到

$ binom(n,k+1)/binom(n,k)=(n-k)/(k+1). $

当 $n-k>k+1$ 时还在上升，反过来就开始下降。最大的项出现在最靠近 $n/2$ 的整数处，若有两个这样的整数，两项相等。

#sub[把最大的读数摊到每一轮]

记最高谱值为 $M_n$。每一轮有两种选择，共有 $2^n$ 种排法，按 $k$ 分成 $n+1$ 组。最大一组至少达到平均数，至多达到总数。于是

$ 2^n/(n+1)<=e^(M_n)<=2^n. $

取自然对数再除以 $n$，得到 $M_n/n$ 与 $ln 2$ 的差至多 $(ln(n+1))/n$，趋于零。只做一轮，每组的谱值却都是零。

#sec("19.7",[权重与每轮极限])

第一列每轮给 $a$ 分，第二列给 $b$ 分。仍用单位距离。我们要找谱值加总分的最大值，这次记

$ M_n=max_(0<=k<=n) (ln binom(n,k)+a k+b(n-k)). $

取 $a=ln 2,b=0,n=4$。比较几个对数的大小，可以先把它们都取指数。第 $k$ 组就得到 $binom(4,k)2^k$。先找最后一行中的最大值，和秩最大的列比较。

#align(center,table(columns:6,inset:5pt,stroke:none,fill:(x,y)=>if y==0 {pale},[$k$],[0],[1],[2],[3],[4],[秩],[1],[4],[6],[4],[1],[乘上 $2^k$ 后],[1],[8],[24],[32],[16]))

四轮全挑第一列，得分最高，却只剩一种排法。让出一轮，得分少 $ln 2$，排法却从一种增加到四种。结果 $k=3$ 最好，$M_4=ln 32$。

表末行合计 81，正好是 $(2+1)^4$。一般情形把 $2,1$ 换成 $e^a,e^b$，由二项式定理，

$ sum_(k=0)^n binom(n,k)e^(a k)e^(b(n-k))=(e^a+e^b)^n. $

用上一页的平均数和总数把最大项夹住，得到

#note[$ 0<=ln(e^a+e^b)-M_n/n<=(ln(n+1))/n. $]

所以每轮极限是 $ln(e^a+e^b)$。把两个分数都取成 0，果然回到 $ln 2$。接下来我们用一次随机选择再把这个答案算出来。

#fresh()
#sub[为什么想到给第二列加一个随机数]

把两列都减去 $b$ 分，暂时只看第一列领先的分数 $u=a-b$。给第二列随机加 $Z$ 分，想把刚才算出的每轮极限 $ln(e^u+1)$ 解释成平均得分。

对每次抽到的 $Z$，所选较大者为 $max(u,Z)=u+max(0,Z-u)$。这样恒等地写成两项，是为了把不随抽样改变的 $u$ 提到期望外。于是希望有

$ EE max(0,Z-u)=ln(e^u+1)-u=ln(1+e^(-u)). $

右端记作 $G(u)$。暂时假设已经找到这样的 $Z$，能否倒推出它的分布？把 $u$ 提高到 $u+h$，其中 $h>0$。下表第二列列出 $max(0,Z-u)-max(0,Z-u-h)$。比较中间一行和最后一行，哪一种情况会减少整整 $h$？

#align(center,table(columns:3,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[抽到的 $Z$],[少得的分数],[除以 $h$ 后],[$Z<=u$],[0],[0],[$u<Z<=u+h$],[$Z-u$],[大于 0 且至多 1],[$Z>u+h$],[$h$],[1]))
#figcap("表 19-2")[当 $u<Z≤u+h$ 时，原来多得 $Z-u$，调整以后就变为零。]

于是从 $u$ 到 $u+h$，平均损失除以 $h$，不会超过 $Z>u$ 的概率。从 $u-h$ 到 $u$，只要 $Z>u$ 就必损失整份 $h$。两次合起来便有

$ (G(u)-G(u+h))/h <= "Pr"(Z>u) <= (G(u-h)-G(u))/h. $

如果能算出左右两边的极限，而且它们相同，那就再没有随意猜分布的余地了。

#fresh()
#sub[从一条曲线读出抽签的规则]

横轴表示两列原有的分差 $u$，纵轴表示额外得分的期望 $G(u)$。图中青线是 $G$ 的曲线，橙线连接三个取值点。先看 $u=0$ 的左右两段割线，上一页不等式的两端恰好是它们斜率的相反数。

#sketch(287,115,((21,98,271,98,gray),(146,4,146,103,gray),..range(0,48).map(j=>(26+5*j,98-26*calc.ln(1+calc.exp(3-j/8)),31+5*j,98-26*calc.ln(1+calc.exp(3-(j+1)/8)))),(106,63.855,146,79.978,warm),(146,79.978,186,89.855,warm)),((106,63.855),(146,79.978),(186,89.855)),((12,3,[$G$]),(274,89,[$u$]),(95,102,[$-1$]),(143,102,[0]),(183,102,[1]),(175,32,[比较两段的下降量])))
#figcap("图 19-2")[图中比较 $u=0$ 左右各长 1 的两段。把长度缩小，两段斜率就会靠近。]

先算左边的分式。令 $p=1/(1+e^u)$。把两个对数合成一个，注意分母中的 $1+e^(-u)$，有

$ G(u)-G(u+h)=-ln(1-p(1-e^(-h))). $

当 $h$ 很小时，$1-e^(-h)$ 和 $h$ 的比值趋于 1，$-ln(1-y)$ 和 $y$ 的比值也趋于 1。于是分式趋于 $p$。上页最右边的分式只需把 $h$ 换成 $-h$，极限相同。由夹逼定理可知 $"Pr"(Z>u)=p$。

#sub[两个用到的极限可以一起证]
由 $ln(1+x)=integral_0^x 1/(1+t) dif t$，在 0 和 $x$ 间取平均，$(ln(1+x))/x$ 夹在 1 与 $1/(1+x)$ 之间。令 $x$ 趋于零就得 1。分别代入 $x=-y$ 与 $x=e^(-h)-1$，后一式取倒数，就得到上面两个比值。

我们现在知道了分数超过任意门槛 $u$ 的概率。怎样按照这条规则实际抽一次签呢？

#sec("19.8",[用随机变量表示极限])

现在来构造这样的 $Z$。从开区间 $(0,1)$ 均匀抽一个数 $U$。这就是说，$U$ 落在某一小段里的概率就等于那一段的长度。指定的单点呢？它可以装进任意短的区间，所以恰巧抽中这一点的概率为零，端点算不算进去都不影响概率。

例如要让得分超过 $ln 3$ 的概率是 $1/(1+3)=1/4$，可以约定抽中最右边的四分之一，即 $U>3/4$，就算超过了这个分数。

可是总不能每换一个门槛就重抽一次。我们要用同一个 $U$ 算出一个分数，适用于所有门槛。把 $ln 3$ 换成任意 $u$，从右边留出长 $1/(1+e^u)$ 的一段，要求

$ U>1-1/(1+e^u)=e^u/(1+e^u). $

两边乘 $1+e^u$，移项得 $U>(1-U)e^u$。因为 $1-U>0$，可以除过去。两边取对数，便是 $ln(U/(1-U))>u$。左边只含抽到的数，正好拿来当分数。令

$ Z=ln (U/(1-U)). $

当 $U=1/2$ 时得零，$U=3/4$ 时得 $ln 3$。要使 $Z>u$，把不等式还原到 $U$ 上，得到 $U>e^u/(1+e^u)$。右边还剩多长的一段呢？

$ "Pr"(Z>u)=1/(1+e^u). $

这叫作标准逻辑斯蒂分布。给第二列多加 $Z$ 分，再从它和第一列中选分数高的。至少能得 $a$，额外所得为 $W=max(0,b+Z-a)$。

#fresh()
#metadata(none)<ix-19.8-1>
#sub[把一排竖条横着读]

先从六个等可能的得分 $0,3,1,0,2,3$ 出发，平均为 $9/6$。如果只知道每个阈值被超过多少次，能恢复平均分吗？图中青色竖线表示得分，橙色横线分别放在相邻两个整数之间。沿各条横线数交点，看看同一根竖线总共被数了几次。

#sketch(302,135,((18,108,275,108,gray),(18,81,275,81,gray),(18,54,275,54,gray),(18,27,275,27,gray),(18,10,18,108,gray),..(0,3,1,0,2,3).enumerate().map(((i,n))=>(45+i*36,108,45+i*36,108-27*n)),(27,94,245,94,warm),(27,67,245,67,warm),(27,40,245,40,warm)),((81,94),(117,94),(189,94),(225,94),(81,67),(189,67),(225,67),(81,40),(225,40)),((2,102,[0]),(2,75,[1]),(2,48,[2]),(2,21,[3]),(254,88,[4 次]),(254,61,[3 次]),(254,34,[2 次]),(39,115,[①]),(75,115,[②]),(111,115,[③]),(147,115,[④]),(183,115,[⑤]),(219,115,[⑥])))
#figcap("图 19-3")[每个得分画成一根竖线。把门槛放在相邻两个整数之间，数交点。]

第一层有四根线穿过，第二层有三根，第三层有两根。每层厚度是 1。所以横着加，得到 $4/6+3/6+2/6=9/6$。

如果把第六次改成 $2.4$，就不能把 2 到 3 当作同一层。2 到 $2.4$ 仍有两根线，$2.4$ 到 3 只有一根。最后一层的贡献变为

$ 0.4 times 2/6+0.6 times 1/6=1.4/6. $

每遇到一个新的得分，就在相应高度分层。对任意有限个等可能的结果，每层的厚度乘以超过该层的比例，再相加，就能求出平均值。若有不同的概率，则把每条竖线的贡献乘以它的概率，逐层求和的道理相同。

#fresh()
#metadata(none)<ix-19.8-2>
#sub[从有限次抽样到连续分布]

对于连续分布，超过高度 $t≥0$ 的比例要改成概率 $"Pr"(W>t)$。先引用非负随机变量的尾积分公式，稍后再用定积分验证本例的结果。由 $W=max(0,b+Z-a)$，有

$ EE W=integral_0^infinity "Pr"(W>t) dif t
=integral_0^infinity 1/(1+e^(t+a-b)) dif t. $

令 $v=e^(b-a-t)$，则 $dif t=-dif v/v$。被积函数为 $v/(1+v)$，所以积分变成

$ integral_0^(e^(b-a)) 1/(1+v) dif v=ln(1+e^(b-a)). $

加回 $a$，就得到 $EE max(a,b+Z)=ln(e^a+e^b)$。一次随机选择的平均得分，恰好等于第 19.7 节算出的每轮极限。

#sub[不用尾积分公式再算一遍]

令 $u=a-b$，$p=e^u/(1+e^u)$。直接在 $(0,1)$ 上求平均，$U≤p$ 时 $W=0$，只有 $U>p$ 的部分有贡献。均匀分布的密度为 1，故
$ EE W=integral_p^1 (ln x-ln(1-x)-u) dif x. $

上限 1 处的 $ln(1-x)$ 没有定义。先把上限换成 $c<1$，算完再令 $c$ 从左侧趋于 1。原函数可以取
$ f(x)=x ln x+(1-x)ln(1-x)-u x. $
求导时前两项各产生一个常数，恰好相消。又因 $t ln t$ 在 $t→0^+$ 时趋于 0，所以 $f(c)→-u$。这里也可令 $t=1/y$，用第八章的 $ln y/y→0$ 核对。

下限有 $ln p=u-ln(1+e^u)$，$ln(1-p)=-ln(1+e^u)$，从而
$ f(p)=p u-ln(1+e^u)-u p=-ln(1+e^u). $

两端相减得到 $-u+ln(1+e^u)=ln(1+e^(-u))$，和上一页完全一致。这也直接证明了第 19.7 节为了确定分布而暂时假设的等式。

















#sec("19.9",[随机投影与最大权基])

回到一般的 $s$ 列。列向量在 $r$ 维空间里，放置它们的地点 $x_i$ 在 $d$ 维欧氏空间里。这两个维数没有必要相同。每选一次第 $i$ 列，就得到实数分数 $t_i$。对能排出合法选择的次数 $k$，取

$ M_n=max_k (P_x (T_n (k))+sum_(i=1)^s t_i k_i). $

#sub[引用文献 1 附录 B 定理 B.1]

列向量张成整个 $r$ 维空间，普通谱系统定义在整个 $d$ 维欧氏空间上。取旋转对称的随机向量 $Z$，沿任意单位方向 $v$ 的投影满足

$ "Pr"(v dot Z>u)=1/(1+e^u). $

此处随机向量的存在是所引结果的一部分。若 $d=0$，取 $Z=0$。让 $B$ 遍历构成一组基的列号集合。记 $Delta_x$ 为所有地点的归一化平均宽度。则

#note[$ F=lim_(n->infinity) M_n/n
=EE max_B sum_(i in B)(t_i+x_i dot Z), $
$ 0<=n F-M_n<=s Delta_x ln(n+1). $]

右边的次序是先抽一次 $Z$，再按新分数选基，最后才对所得的最高分求平均。两个地点重合的列，每次都得到一样的额外分数。如果给每列单独抽签，连这条性质也会丢掉。

在数轴上，$Delta_x$ 是最右端与最左端之差。在平面上，它就是凸包半周长。我们已证明两列、单位距离的情形，一般情形还涉及高维随机向量的构造和谱值的上下界，见文献 [1] 附录 B。

#fresh()
#metadata(none)<ix-19.9-1>
#sub[能不能沿两根坐标轴各抽一次]

第 18 章用两个独立的标准正态变量作坐标，向量转过一个角度，分布照旧。这里若用两次独立的逻辑斯蒂抽签 $X,Y$，也有这个好处吗？

用第 19.8 节的收益检验。沿横轴，正的部分平均为 $EE max(0,X)=ln 2$。沿单位对角方向，投影是 $(X+Y)/sqrt(2)$。先固定 $X=x$，只对 $Y$ 平均。第 19.8 节取 $a=0,b=x$ 就给出

$ EE_Y max(0,x+Y)=ln(1+e^x). $

再让 $X=ln(U/(1-U))$，其中 $U$ 在 0 和 1 之间均匀抽取。代回去，刚才那项变成 $-ln(1-U)$。它的平均值能用横着数的办法求出。对 $t>=0$，

$ "Pr"(-ln(1-U)>t)="Pr"(U>1-e^(-t))=e^(-t). $

因此平均值为 $integral_0^infinity e^(-t) dif t=1$。别忘了投影还要除以 $sqrt(2)$。把两个答案摆在一起，

$ ln 2 approx 0.6931, quad 1/sqrt(2) approx 0.7071. $

#note[正部的期望不同，两个投影的分布就不同。因此沿坐标轴独立抽取逻辑斯蒂变量，得不到定理所要求的随机向量。]

#sec("19.10",[综合练习　四列的期望])

仍用本章开头的四列，向量依次是 $e_1,e_2,e_1,e_1+e_2$。原始分数改成 $ln 3,0,0,0$，位置依次取数轴上的 $0,0,1,1$。抽到 $z$ 时，四个分数是

$ ln 3, quad 0, quad z, quad z. $

第一列和第三列不能一起入选，但都能和其余任一列搭配。所以这两列只留较高分 $m=max(ln 3,z)$。还剩 $m,0,z$ 三个分数，从中选两个即可。

恰好 $m$ 既不小于 0，又不小于 $z$。这次的最高分就是 $m+max(0,z)$。用两次第 19.8 节的公式，得到

$ F=ln(3+1)+ln(1+1)=ln 8. $

两项里的 $z$ 是同一个数。平均数可以相加，不要求两项互相独立。

#sub[把一次抽签分成三种情形]
若 $z<0$，选第一、二列，得 $ln 3$。若 $0<z<ln 3$，选第一、四列，得 $ln 3+z$。若 $z>ln 3$，选第三、四列，得 $2z$。把两个分界值代进去，左右给出的总分相同。

这也是找公式的一种办法。先在数轴上标出四列分数两两相等的地方。相邻两点间，分数的次序不变，可以用本章开头逐列挑选的办法。每越过一个分界，就看原先选中的列有哪一根会换掉。

#fresh()
#tag[第 19 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","c19",[19.1、19.3–19.5 选基与张量坐标])[按前若干列的秩证明贪心算法最优。按轮重排列，证明坐标非零当且仅当每轮选出一组基。]

#scope("书内证明","s19.6",[19.6–19.8 两列的极限])[用二项式估计每轮极限。一般尾积分公式只作引用，另用均匀分布上的积分直接验算本例的期望。]

#scope("前沿待核","s19.9",[19.9 一般最大权基公式])[引用文献 [1] 附录 B 定理 B.1。高维随机向量的构造涉及特征函数和无穷乘积，独立抽取各坐标不能替代。]

#scope("书内证明","s19.10",[19.10 四列例题])[在上述公式下按实数轴分段选基，计算最高得分的期望。两项使用同一个随机变量。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(19,1,false)[第 19.1 节四列的分数依次改为 $2,5,8,7$。按分数从高到低挑一组基。若已经拿了第 3 列，还能不能拿第 1 列？]
#drill(19,2,false)[计算 $(e_1 ∧ e_4) ∧ (e_2 ∧ e_3)$ 与 $(e_1 ∧ e_4) ∧ (e_2 ∧ e_4)$。交换左右两对，答案变不变？再对 $e_4 ∧ (e_1 ∧ e_2 ∧ e_3)$ 交换左右两块重算。]
#drill(19,3,false)[两列都是一维的 1，做五轮。第一张纸写 2、5，第二张写 1、3、4。格子里填几？若两地点相距 2，整组次数的谱值 $P_x$ 是多少？]
#fresh()
#sub[概念辨析]
#drill(19,4,false)[一共两轮，三列是 $e_1,e_2,e_1$，规定次数为 $(2,0,2)$。总数够不够？张量是不是非零？]
#drill(19,5,false)[两列同在数轴上的 1，原始分数都是零，任选一列就成基。若给两列各抽一个独立的 $Z$，和共用一个 $Z$ 会有什么差别？只比较最高分大于零的机会。]

#sub[方法选择]
#drill(19,6,false)[六张等可能的签分别给 $0,0,1/2,1,2,2$ 分。把非负数轴分成若干段，横着算平均分，再直接求平均核对。]
#drill(19,7,false)[对第 19.7 节的 $a=ln 2,b=0$，若 $n=8$，不逐项计算，找出所有最佳的 $k$。]
#drill(19,8,false)[把第 19.10 节第二列的原始分数改成 $ln 2$，其余不变。求 $F$，再求 $M_1$。两者的差是否满足定理中的误差界？]
#sub[独立证明]
#drill(19,9,false)[若每列分数同时加常数 $c$，每轮要取 $r$ 列，分别从 $M_n$ 的定义和随机最大权基两条路证明 $F$ 增加 $r c$。]
#drill(19,10,false)[两列相距 $d>0$，仍然每轮选一列。每次分数分别为 $a,b$。把总量除以 $d$ 再用二项式定理，求每轮极限。若 $d=0$，该怎样算？]
#drill(19,11,false)[设三列都是一维的 1，分数是 $0,c,0$，位置依次为 $-1,0,1$，其中 $c>=0$。证明 $F=c+2 ln(1+e^(-c))$。]
#go(19)

#start(20,[三角形上的渐近构造])

回到第一卷的一个问题。正三角形每边长 1，三个人要共享同一个比特。若只准在三个顶点之间放线，用一组线精确做一份，费用至少是 2。因为一根线总会留下一个孤立的人，两根非平凡线各自的取值数又至少是 2。沿相邻两边各放一根二值线，在公共顶点保留两个号码相同的项，再把这一对号码改写成一个号码，就能达到这个下界。

这道题若改成做 $n$ 份，下界却值得重新算。把三条边上号码的取值数记成 $a,b,c$，同边多根线先捆成一根。单独隔开一个人，目标切割秩是 $2^n$，原料的切割秩是他收到的两个取值数的乘积。因此

$ a b>=2^n, quad b c>=2^n, quad c a>=2^n. $

本章回到以比特计费，$log$ 都以 2 为底。三个不等式取对数再相加，每一条边都出现两次。总费用满足

$ log a+log b+log c>=3n/2. $

#sub[怎样使平均费用接近下界]

我们已经有每份花 2 的做法，又知道不能低于 $3/2$。差的半个单位能不能从每份里省下来？

先用三个地点各自能做的线性操作给出一个小例子，再算出怎样花 81 个单位精确做 41 份。最后要证明，给定任意 $ε>0$，当 $n$ 充分大时，每份平均费用都能小于 $3/2+ε$。这里允许费用偏离下界，但得到的张量必须与目标完全相同。

#sec("20.2",[局部可见的号码对])

给每条边一个从 0 到 $N-1$ 的号码。边 $C A$ 上写 $i$，边 $A B$ 上写 $j$，边 $B C$ 上写 $k$。下图中，边旁的字母是号码，顶点旁的括号列出当地能看见的两个号码。请沿边 $C A$ 找到两个 $i$，再检查 $B$ 是否也能看见 $i$。

#sketch(266,113,((57,91,133,17),(133,17,209,91),(57,91,209,91)),((57,91),(133,17),(209,91)),((109,0,[$A (i,j)$]),(17,96,[$C (k,i)$]),(188,96,[$B (j,k)$]),(79,41,[$i$]),(178,41,[$j$]),(130,74,[$k$])))
#figcap("图 20-1")[每个号码只有所在边的两个端点能看到。比如 $B$ 只知道 $j,k$。]

三个号码可以独立选取，因此原料张量是

$ sum_(i,j,k=0)^(N-1) e_((i,j)) tensor e_((j,k)) tensor e_((k,i)). $

共有 $N^3$ 项。假如能留下 $R$ 项，并让每个人只看自己的号码对就能认出留下的是第几项，便可以各自把同一项改成相同的编号。目标就是三人共享一个 $R$ 值号码。

每个人最多看到 $N^2$ 种号码对，所以在这样的筛选中 $R<=N^2$。靠近这个数有什么好处？三条边的总费用是 $3 log N$。若能保留 $N^2$ 项，拿到的容量就是 $2 log N$ 比特，平均正好 $3/2$。

第一种想法是只留 $i+k=2j$ 的记录。知道任意两栏都能算出第三栏。可若连哪一行该删都得把三栏凑齐才知道，这种做法就违反了第二章的局部操作规则。

#fresh()
#sub[一条拼出来的假记录]

取 $N=7$，想保留所有满足 $i+k=2j$ 的记录。每个地点把这些记录中自己看得见的号码对列在一张表里。收到的号码对只要出现在表里就保留。若再删一对，至少有一条想要的记录会消失。

下表列出三条等差记录。把三个地点分别允许的浅橙色号码对放在一起，能否拼出一条不合要求的记录？

#align(center,table(columns:4,inset:6pt,stroke:none,fill:(x,y)=>if y==0 {pale} else if (x==y and x!=0) {rgb("#f9ede3")},[等差记录 $(i,j,k)$],[$A$ 看 $(i,j)$],[$B$ 看 $(j,k)$],[$C$ 看 $(k,i)$],[$(2,3,4)$],[$(2,3)$],[$(3,4)$],[$(4,2)$],[$(0,3,6)$],[$(0,3)$],[$(3,6)$],[$(6,0)$],[$(2,4,6)$],[$(2,4)$],[$(4,6)$],[$(6,2)$]))
#figcap("表 20-1")[从上到下，依次取 $A$ 的 $(2,3)$、$B$ 的 $(3,6)$ 和 $C$ 的 $(6,2)$。]

再按上页的办法画到三角形上。检查每条边两端的号码能否对应，然后计算相邻两项的差。

#sketch(276,110,((53,86,138,18),(138,18,223,86),(53,86,223,86)),((53,86),(138,18),(223,86)),((112,0,[$A (2,3)$]),(15,93,[$C (6,2)$]),(203,93,[$B (3,6)$]),(61,34,[$i=2$]),(187,34,[$j=3$]),(125,69,[$k=6$]),(116,43,[$1!=3$])))
#figcap("图 20-2")[边号全都对得上。共同放行的记录却是 $(2,3,6)$。]

第一段增加 1，第二段增加 3，所以这三项不成等差。可是 $A$ 看见的仍是 $(2,3)$，无法与第一行区分。只靠这样的局部筛选，无法恰好保留所有等差记录。

三个地点分别算出的公差是 1、3、2。为什么第三个数恰好是前两个数的平均值？

#fresh()
#sub[第三个人为什么要除以 2]

用 $i,j,k$ 表示实际收到的三个号码。为方便画图，先取 $i<j<k$。图中上下两条线段的端点相同。上面以 $j$ 为分点，下面的分点取 $i,k$ 的中点。比较这两种分法，$C$ 能确定哪一段的长度？

#sketch(290,118,((25,29,85,29),(85,29,265,29,warm),(25,29,25,86,gray),(265,29,265,86,gray),(25,86,265,86),(85,20,85,38,gray),(145,77,145,95,warm)),((25,29,sea),(85,29),(265,29,sea),(25,86,sea),(145,86),(265,86,sea)),((18,9,[$i$]),(81,9,[$j$]),(258,9,[$k$]),(33,36,[$a=j-i$]),(175,36,[$b=k-j$]),(62,91,[$c$]),(207,91,[$c$]),(101,60,[$2 c=k-i$])))
#figcap("图 20-3")[按 $(i,j,k)=(2,3,6)$ 画出，上图两段长为 1 和 3，下图两段都长 2。]

已知 $i,j$ 的 $A$ 可以计算 $a=j-i$，已知 $j,k$ 的 $B$ 可以计算 $b=k-j$。$C$ 只知道 $i,k$，若是等差数列，公差就应是 $c=(k-i)/2$。无论 $j$ 是否恰好在中点，总有

$ a+b=2c. $

这个等式对任意次序的 $i,j,k$ 也成立。可是我们还希望 $a=b=c$。能否限制允许出现的公差，使得当 $a≠b$ 时，它们的平均值一定不在允许的范围内？

比如只许 1 和 3。它们的平均值是 2，不在允许的范围内。因此若 $A,B$ 算出的数不同，$C$ 一定会删掉这条记录。若再添一种公差，新添的数也不能与原来两个数构成等差数列。

#sec("20.3",[无三项等差数列的清单])

能否选出尽可能多的公差，让三个地点的检查结果足以确定同一条等差记录？用 $L$ 表示允许作为公差的非负整数集合，要求它满足以下条件。

#note[若 $a,b,c$ 都在 $L$ 里，并且 $a+b=2c$，就一定有 $a=b=c$。也就是说，清单里不能有三个互不相同的数构成等差数列。]

例如 ${0,2,3}$ 可以，${0,2,4}$ 却不行。把同一张清单交给三个人，每个人用手中的两栏算一个数。请留意最后一行，$C$ 只能看到第 3 项和第 1 项。

#align(center,table(columns:3,inset:(x:10pt,y:5pt),stroke:none,fill:(x,y)=>if y==0 {pale},[地点],[手中的牌],[检查的数],[$A$],[$(i,j)$],[$a=j-i$],[$B$],[$(j,k)$],[$b=k-j$],[$C$],[$(k,i)$],[$c=(k-i)/2$]))

算出的数在清单里，就保留这一对牌。否则把对应的基向量送到零。第三个人若算出半整数也直接删掉。

把三个读数放在一起看，永远有

$ a+b=(j-i)+(k-j)=k-i=2c. $

只要一条记录同时通过三个地点的检查，清单的性质便逼出 $a=b=c$，即 $j=i+a$，$k=i+2a$。反过来，只要三个号码不越界且公差在清单里，这条记录必定通过。

所以三个人各查两栏，就能共同筛出所有指定公差的等差三元组。下面还要检查，三个人能否独自编出相同的新号码。

#sec("20.4",[九值线的筛选])

取 $N=9$，清单 $L={0,2,3}$。公差为 $a$ 时，条件 $i+2a<=8$ 把首项的范围定了下来。按公差从小到大、同一公差内首项从小到大编号。 下表的编号从 0 开始。先按第二列数出每行可用的首项，再看末列怎样连续编号。

#align(center,table(columns:4,inset:6pt,stroke:none,fill:(x,y)=>if y==0 {pale},[公差],[首项范围],[行数],[新编号],[0],[0 到 8],[9],[0 到 8],[2],[0 到 4],[5],[9 到 13],[3],[0 到 2],[3],[14 到 16]))

看第 15 号。它对应公差 3、首项 1，即 $(1,4,7)$。第一个人看见 $(1,4)$，相减得到 3。第二个人看见 $(4,7)$，也得到 3，再用 $4-3$ 找回 1。第三个人看见 $(7,1)$，把差除以 2，同样得到 3。三人都能独自查到第 15 号。

一般地，三地把收到的牌分别改成

$ (i,j-i), quad (2j-k,k-j), quad (i,(k-i)/2). $

通过检查的记录都改成同一对 $(i,a)$。若不在表中，就把相应基向量送到零。其余按表改成编号，舍去第 16 号，每个地点都能独立完成。留下的正好是编号 0 到 15 的十六项，每项系数都为 1。

把编号写成四位二进制数，就得到四个共享比特。这一批的费用为 $3 log 9>8$，高于逐份构造的费用。怎样增加可选公差的个数，使保留下来的项数增长得更快？

#sec("20.5",[三进制构造])

写出所有不超过三位、且只用 0 和 1 的三进制数。最高位可以是 0。按大小排列，换成十进制得到

$ 0,1,3,4,9,10,12,13. $

怎样一次保证这八个数里没有非平凡的等差三项？假设清单上有 $a+b=2c$。三进制每位相加至多为 2，不进位。把 $c$ 加给自己也是一样。于是等号两边必须逐位相等。

任看一位。右边若是 0，左边的两个数位只能都是 0。右边若是 2，左边只能是 $1+1$。所以三个数这一位都相同。逐位看完便有 $a=b=c$。

#sub[给任意一张清单安排号码范围]

更一般地，设合格清单 $L$ 中的整数满足 $0<=a<M$。每根线取 $N=3M$ 种号码。首项 $i$ 只要在 0 到 $M-1$ 之间，末项就有

$ i+2a<3M=N. $

于是清单中的每个公差至少能搭配 $M$ 个首项。第 20.4 节已经说明，三个人都能自行删去首项越界的行。现在只留这 $M abs(L)$ 行，还能再裁到任意更小的数目。

#note[三进制写 $r$ 位时，可以取 $M=3^r$，$|L|=2^r$。所以花费 $3 log(3M)$ 就能得到至少 $floor(log(M abs(L)))$ 个完整的共享比特。]

#fresh()
#sub[至少要有多少种公差才能降低费用]

每位只写 0 或 1，为什么不选二进制？试写两位就会遇到

$ (00)_2+(10)_2=2 times (01)_2. $

两边的个位分别是 0 和 $1+1$。右边进位以后，个位恰好也成了 0。换成三进制，右边的 2 无须进位，等式就不成立。

#sub[把成本倒过来算]
现在保留三进制。先暂时不管取整。若有 $M$ 个首项和 $D$ 种公差，能提供的比特数约为 $log M+log D$。要比每份花 2 好，至少得让

$ 3 log(3M)<2(log M+log D). $

移项得 $2 log D>log M+3 log 3$，也就是 $D^2>27 M$。所以只靠几个公差不够，公差数至少要超过 $sqrt(27 M)$。

三进制写 $r$ 位，左边 $D^2=4^r$，右边 $27M=27 dot 3^r$。比值每添一位就乘 $4/3$，最终会超过 1。如果每条边只能按整比特购买，费用一定会降低吗？看下表，比较第二列和第四列。

#align(center,table(columns:4,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[位数 $r$],[线的比特总数],[产出整比特],[旧法费用],[12],[63],[31],[62],[13],[69],[33],[66],[16],[81],[41],[82]))
#figcap("表 20-2")[前两行已经有 $(4/3)^r>27$。按整比特购买时，仍须逐项取整核算。]

表中第二列是 $3 ceil((r+1)log 3)$，第三列是 $floor(r log 3+r)$。下一页不用小数近似，单独核对最后一行。

#sec("20.6",[用 81 单位做 41 份])

让三进制清单写 16 位。于是 $M=3^16$，每根线需要 $3^17$ 个号码。下面两条整数比较足以把费用算清。

$ 3^16=43046721>2^25, $
$ 3^17=129140163<2^27. $

清单有 $2^16$ 个公差，所以能留下的行数超过 $2^25 dot 2^16=2^41$。只留前 $2^41$ 行，就是 41 份。另一方面，每根线用 27 个二值号码已经够了。若有多余号码，在端点各自删掉即可。

每条边都按整比特计费，总费用为 $3 times 27=81$，比逐份构造的 $2 times 41=82$ 少 1。

#sub[为什么不能一直只用三进制]

照第 20.5 节的计数，只取 $M$ 个首项，每批的费用和产出分别为

$ 3(r+1)log 3, quad floor(r log 3+r). $

让 $r$ 一直增大，两者的比趋向 $(3 log 3)/(log 3+1)$，约为 1.84。离我们的目标仍有一段距离。问题出在每一位只准用三个符号里的两个，$log |L|$ 始终只有 $log M$ 的 $1/(log 3)$ 倍。

怎样才能让 $log |L|$ 与 $log M$ 的比趋向 1？要让每个数位多几种选择，又不让两个数的中点混进来。

#fresh()
#sub[把公差写成点，先试一条直线]

三进制每位只取 0 和 1，可以避免进位。若再允许数字 2，数位本身就有非平凡的等差数列 $0,1,2$。能不能让每一位多选几个数字，再通过各位之间的关系排除等差数列？

先用两位十进制数，每位取 0 到 4。这样两数相加一定不进位。拿十位作横坐标，个位作纵坐标。三个数若等差，中间那个点就一定是两端连线的中点。下图两边都有 13 和 31。左边要求坐标和为 4，右边要求坐标平方和为 10。请看中点 22 分别落在哪里。

#sketch(295,127,((16,105,125,105,gray),(16,105,16,3,gray),(16,9,112,105),(167,105,276,105,gray),(167,105,167,3,gray),(191,33,239,81,warm),..range(0,40).map(i=>(167+24*calc.sqrt(10)*calc.cos(i*2.25deg),105-24*calc.sqrt(10)*calc.sin(i*2.25deg),167+24*calc.sqrt(10)*calc.cos((i+1)*2.25deg),105-24*calc.sqrt(10)*calc.sin((i+1)*2.25deg)))),((16,9,sea),(40,33),(64,57),(88,81),(112,105,sea),(191,33),(215,57,ink),(239,81)),((46,17,[13]),(69,41,[22]),(94,65,[31]),(175,17,[13]),(194,55,[22]),(246,74,[31]),(26,110,[两位相加得 4]),(173,110,[两位平方和为 10])))
#figcap("图 20-4")[左图的中点仍在直线上，右图的中点落在圆内，不在圆弧上。]

左图给出 $04,13,22,31,40$，五个数正好构成等差数列。若两点的坐标和都等于 4，它们的中点的坐标和也一定是 4。这就说明了为什么固定坐标和的办法在这里无效。

右图中，圆上不同两点的中点在圆内。按平方和筛选，13 和 31 仍在集合内，22 却被排除了。这样的办法能否推广到三个或更多数位？

// HISTORY 20
#fresh()
#metadata(20)<hist20>
#metadata(20)<p20>
#story([人物　·　第 20 章],[贝伦德和没有教科书的课堂],4)

数学家 B. H. 诺伊曼为贝伦德写悼文时，提到自己读中学时的数学和物理老师。那位老师也叫贝伦德，正是这篇悼文主人公的父亲。父子俩都叫费利克斯，也都教过数学。

小贝伦德离开纳粹德国，辗转到了英国。1940 年，英国当局把他当作“敌国侨民”拘押，送上开往澳大利亚的“杜内拉号”。在拘留营里，他给一群难友上起了课，从向量讲到微积分。有人要准备墨尔本大学的考试，手边连教科书也没有。两年后，贝伦德获释，去这所大学的数学系做了助教。

1946 年，他发表了一篇关于等差数列的短文。要理解他为什么要仔细选择进制，可以先试下面这道题。

$ 021, quad 102, quad 120. $

每串都把 0、1、2 各用一次。各位数字的平方和也都是 5。把每串数字当作三个坐标，三点就落在同一个以原点为球心的球面上。三个点不共线，能据此断定这三串数字所表示的整数不成等差数列吗？

要回答这个问题，得先说明用的是几进制。

若用三进制，三个数依次是 7、11、15，公差恰好是 4。整数的等差关系怎么没有反映到坐标上？先看个位。首尾两数相加，个位得 1。中间那个数翻倍，个位本来得 4，进了一位，留下的也恰好是 1。整数的等式成立，各位的等式却没成立。

换成五进制，三串数字原样不动，读出来是 11、27、35。这回两边的差各是多少？左边是 16，右边只有 8。每位至多是 2，两数相加最多得 4，不产生进位，可以逐位比较。

#cap[#link("https://mathshistory.st-andrews.ac.uk/Obituaries/Behrend_LMS_obituary/")[诺伊曼《纪念贝伦德》]　#link("https://ms.unimelb.edu.au/engage/public-lectures/behrend-memorial-lecture")[墨尔本大学纪念讲座小传]　#link("https://doi.org/10.1073/pnas.32.12.331")[贝伦德原文，第 331 页]]

#fresh()
#metadata(20)<salem>
#story([数学史　·　第 20 章],[从数每个数字到只算一个平方和],4)

从一段连续整数中挑出一些，不能有三个不同的数排成等差数列，最多能挑出多少？只要构造出一个符合条件的集合，集合的大小就给出了这个问题的一个下界。

1942 年，萨勒姆和斯潘塞用一条限制来挑数。他们选好进制和允许使用的数字，要求每种数字出现同样多次。下面用本书的小例子看这条限制怎样起作用。

写三位五进制数，允许开头填零，规定 0、1、2 各用一次。共有六种排列。假设其中一个数恰是另外两个数的平均。两数相加，每位最多得 4，绝不进位。看中间那个数写零的位置。两端在这里加起来得零，只能也都写零。

现在三个数都用完了零。中间那个数写 1 的位置，两端要凑出 2，只能各填 1。余下一位都只能填 2。三个数就完全相同了。

1946 年，贝伦德改进了这个下界。他保留不进位的安排，把每种数字出现几次的要求，放宽成各位数字的平方和固定。这样究竟能多留下哪些数？

试写九位，仍用五进制。若 0、1、2 各出现三次，平方和便是 15。七个 1 和两个 2 的平方和也恰好是 15。它们能给原来的清单多添 $binom(9,2)=36$ 个数。可是第二组连一个零也没有了，刚才从零开始的证明还怎么用？

把九位数字当成九个坐标。这两组点刚好在同一个球面上。下一节借助圆的一条弦，说明合并这两组后为什么仍能排除非平凡的等差数列。

#cap[#link("https://doi.org/10.1073/pnas.28.12.561")[萨勒姆、斯潘塞原文，1942 年，第 561 至 562 页]　#link("https://doi.org/10.1073/pnas.32.12.331")[贝伦德原文，1946 年，第 331 页]]
// ENDHISTORY

#sec("20.7",[球面上的中点])

试用十进制，但每位只填 0 到 4。两数相加仍不进位，然而 $13,22,31$ 三个数正好等差。把十位和个位当坐标，三个点分别是 $(1,3),(2,2),(3,1)$。首尾两点的平方和都是 10，中间那个却只有 8。图中的青线从原点连到两端，灰线连到橙色线段的中点。比较这三条线段的长度。

#sketch(246,103,((19,89,133,89,gray),(19,89,19,2,gray),(19,89,45,11),(19,89,97,63),(45,11,97,63,warm),(19,89,71,37,gray)),((45,11),(97,63),(71,37),(19,89,ink)),((31,0,[$(1,3)$]),(104,55,[$(3,1)$]),(78,26,[$(2,2)$]),(151,39,[中点更靠近原点])))
#figcap("图 20-5")[两个端点离原点一样远，线段的中点却更近。]

这幅图给出一种筛法。只留坐标平方和相同的点。任取两个不同的点 $u,v$，它们的中点能不能也被留下？

先看一个坐标。等式 $(x+y)^2+(x-y)^2=2x^2+2y^2$ 两边除以 4，再把各坐标的等式相加，移项得到

$ norm((u+v)/2)^2=(norm(u)^2+norm(v)^2)/2-norm(u-v)^2/4. $

若两点的平方和都是 $R$，右边第一项就是 $R$。因为 $u!=v$，后面还要减去一个正数。中点的平方和严格小于 $R$，所以它进不了清单。

这个论证只用到了平方和，写一百位也照样成立。现在要确认，能不能在同一个平方和下留下足够多的数。

#fresh()
#metadata(none)<ix-20.7-1>
#sub[怎样自己发现平方差的等式]

为什么要在上页的公式中减去 $norm(u-v)^2/4$？把两个等长向量的端点记为 $U,V$。在图中找到橙色弦的中点 $M$，先看三角形 $O M U$ 的斜边和两条直角边各有多长。

#sketch(282,141,((34,108,142,14),(142,14,250,108),(34,108,250,108,warm),(142,14,142,108,gray),(142,99,151,99),(151,99,151,108)),((34,108),(250,108),(142,14,sea),(142,108,ink)),((126,0,[原点 $O$]),(21,115,[$U$]),(249,115,[$V$]),(133,115,[$M$]),(62,41,[$sqrt(R)$]),(195,41,[$sqrt(R)$]),(147,66,[中线]),(168,91,[半条弦])))
#figcap("图 20-6")[把图旋转到弦水平。原点到两端一样远，所以中线垂直于弦。]

由等腰三角形的对称性，$O M$ 垂直于 $U V$。若 $O=M$，下面的等式也直接成立。由勾股定理，

$ (O M)^2=(O U)^2-(U M)^2=R-1/4 (U V)^2. $

这就是那一项的来历。再想一步，若两个端点的长度不同，中线一般不垂直，该怎么办？算一维情形试试。任意两个实数 $x,y$ 都有

$ ((x+y)/2)^2+((x-y)/2)^2=(x^2+y^2)/2. $

对所有坐标分别使用这个恒等式，再相加，就得到上页的公式。这样证明也适用于不同长度的向量。

#note[若只要求平方和不超过 $R$，中点反倒也会合格。图中筛选的是球面。半径以内的点，即使只差一点，也得删去。]

#sec("20.8",[格点计数与贝伦德构造])

取整数 $r>=2$。写 $r$ 位，每位从 $0,1,dots,r-1$ 中选，得到 $r^r$ 个向量。按坐标平方和把向量分堆。最小的平方和是零，最大的只有 $r(r-1)^2$。

例如 $r=3$ 时有 27 个向量，平方和只能在 0 到 12 之间。哪怕每个整数都有一堆，也得有一堆至少装三个，否则总数至多 26。实际有些堆还会更大。

一般地，堆数不超过 $r^3+1$。挑向量最多的一堆，至少有 $r^r/(r^3+1)$ 个。这个从平均数推出最大值下界的办法，第十九章在比较选列次数时也用过。

#sub[再把向量写回整数]

用 $2r$ 进制，依次把每个坐标当作一位数字。保留前导零，不同向量写出的整数也不同。令 $M=(2r)^r$，所得清单记为 $L$。有

$ 0<=a<M quad (a in L), quad
abs(L)>=r^r/(r^3+1). $

两数相加，每位最多得到 $2r-2$，不用进位。若 $a+b=2c$，对应向量就逐位满足同一等式。第 20.7 节的中点证明迫使 $a=b=c$。清单合格。

#note[这是贝伦德构造的一个简化取法。三角形上的用法见文献 2 第 5.1 节。我们只需要清单大小的对数与 $log M$ 的比趋于 1，参数选择因此可以很简单。]

#fresh()
#metadata(none)<ix-20.8-1>
#sub[手工把二十七个点分完]

只写三位，每位取 0、1、2。先不管数字顺序。若有两个 2、一个 0，就用 $022$ 代表一整组。平方和是 8，把 0 放在三个位置就得到三种排列。照此办理，要填的只有十组。请比较各列的排列数，找出点数最多的平方和。

#align(center,table(columns:5,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale} else if y==3 {rgb("#f9ede3")},[一组的代表],[000],[001],[011],[111],[平方和],[0],[1],[2],[3],[排列数],[1],[3],[3],[1]))
#align(center,table(columns:7,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale} else if x==2 {rgb("#f9ede3")},[一组的代表],[002],[012],[112],[022],[122],[222],[平方和],[4],[5],[6],[8],[9],[12],[排列数],[3],[6],[3],[3],[3],[1]))
#figcap("表 20-3")[两表的排列数共计 27。平方和 7、10、11 都没有出现。]

最大的那一堆有六个点，都是 0、1、2 换序得到的。改写成六进制整数，把最高位放在最左边。

$ (012)_6=8, quad (021)_6=13, quad (102)_6=38, $
$ (120)_6=48, quad (201)_6=73, quad (210)_6=78. $

例如 8 和 78 的平均是 43，恰好是 $(111)_6$。三个数位都合格，平方和却只有 3，所以进不了清单。

#sub[这一批究竟能做多少]
这里 $M=6^3=216$。把六个公差各配 216 个首项，共有 $1296$ 行，可以留下 $2^10$ 行，得到十个共享比特。费用 $3log(648)$ 大于 27，仍比逐个做要贵。

在这个小例子中，筛选后只剩六个点。要判断位数增加时能否降低平均费用，需要估计一共损失了多少比特。

#fresh()
#metadata(none)<ix-20.8-2>
#sub[为什么位数和可选数字数一起增大]

先把两个参数拆开。令位数为 $d$，每位允许 $0$ 到 $m-1$，写成 $2m$ 进制。共有 $m^d$ 个点。平方和在 0 到 $d(m-1)^2$ 之间，故至少有一堆满足

$ log abs(L)>=d log m-log(1+d(m-1)^2). $

而 $log M=d log m+d$。与理想的 $log M$ 比，右边少的只有两项。 下表分开列出两个来源。请先试着让 $d$ 增大，保持 $m$ 不变，再交换这两个参数的作用。

#align(center,table(columns:2,stroke:none,inset:6pt,fill:(x,y)=>if y==0 {pale},[在哪一步减少],[少了多少比特],[每位只许一半数字],[$d$],[只取平方和相同的一堆],[至多 $log(1+d(m-1)^2)$]))
#figcap("表 20-4")[第一项来自每位中未使用的数字，第二项来自选球面。要分别与 $d log m$ 比。]

若只让 $d$ 增长，第一项与 $d log m$ 的比是 $1/(log m)$，一直不变。若只让 $m$ 增长，第二项上界与 $d log m$ 的比趋于 $2/d$，也不能凭这个估计保证比例趋零。

既然单独改变一个参数都不能使这两个上界同时趋于零，就让 $d,m$ 一起增大。先试 $d=m=r$。第一项的比例是 $1/(log r)$。第二项中，$1+r(r-1)^2<=2r^3$，所以比例至多为

$ (1+3 log r)/(r log r). $

两个数都趋于零。于是 $(log abs(L))/(log M)$ 可以趋于 1。这里也解释了为什么费力去找最密的一堆时，知道它至少达到平均数就够了。

#sec("20.9",[渐近费用的上界])

第 20.8 节留下六个六进制整数。它们能让三个人共享几个比特？先把计算从头做一遍，看看哪一步需要取整。

三位六进制数从 0 到 $6^3-1$，所以 $M=216$。公差 $a$ 从清单里选，每选定一个公差，都让首项 $i$ 从 0 取到 215。这样得到的末项会不会越界？因为 $i<M$ 且 $a<M$，所以 $i+2a<3M$。每条边给 $3M$ 个号码就够了。

照第 20.4 节的办法把通过检查的记录重新编号。现在共有 $216 times 6=1296$ 个编号。要共享十个比特，得把从十个零到十个一的所有二进制串各留一次。比较

$ 2^10=1024 <=1296 < 2048=2^11. $

留下前 1024 个编号，十个比特齐了。要是问给每个原编号分配等长的二进制串至少得备几位，那要十一位。这两个问题用的是同一个对数，取整方向恰好相反。

#sub[如果没有逐个数过那些格点]

只靠平均数，平方和从 0 到 12，已能保证至少有三个点同堆。于是编号至少有 $216 times 3=648$ 个，够做九个比特。估计虽粗，仍给出了能做多少份的下界。

一般地，$M abs(L)$ 个编号足够做 $n$ 份的条件是 $2^n<=M abs(L)$。取以 2 为底的对数，最大的整数 $n$ 就是 $floor(log(M abs(L)))$。下一步要用清单大小的下界来估计这个整数。

#fresh()
#metadata(none)<ix-20.9-1>

仍令每根线有 $3M$ 个号码，限制首项 $0<=i<M$。第 $r$ 批可以做 $n_r=floor(log(M abs(L)))$ 份。费用记为 $C_r$。由第 20.8 节的计数，

$ n_r&>=r(1+log r)+r log r-log(r^3+1)-1, \
C_r&=3(log 3+r(1+log r)). $

末尾减 1 是为取整留的。把第一行右边记为 $B_r$。同除以 $r log r$，$B_r$ 的商趋于 2，$C_r$ 的商趋于 3。所以从某一项起 $B_r>0$，现在才可以用它换掉分母。结合本章第一页的切割下界，

$ 3/2 <= C_r/n_r <= C_r/B_r -> 3/2. $

若每根线都要按整比特向上取整，三根线总共多花不到 3 比特。右端改为 $(C_r+3)/B_r$，极限照旧。

#sub[从特定的批量到任意份数]

任给 $epsilon>0$。先固定一批，能做 $k$ 份，每份费用不超过 $3/2+epsilon/2$。把订单写成 $n=h k+b$，其中 $0<=b<k$。做 $h$ 个整批，剩下 $b$ 份逐份按 2 计费。平均费用至多

$ (h k(3/2+epsilon/2)+2b)/n
<=3/2+epsilon/2+2k/n. $

固定批次以后，$k$ 就不再随订单增长。只要 $n>4k/epsilon$，费用就小于 $3/2+epsilon$。

#note[在三顶点间放线、按线长乘容量计费，精确合做的最优渐近费用是 $3/2$。第十三章还说明，在该章规定的两种误差和次指数项求和条件下，长期下界仍然有效。]

#sec("20.10",[综合练习　非等边三角形])

假如三条边改成长 3、4、5，最直观的做法是沿两条短边各放一根二值线，每份花 7。前面的局部检查只涉及号码，与边长无关。每边仍用同样多的号码，整批费用便从 $3 log N$ 变成 $12 log N$。平均费用趋向 6。

能不能再省？把三个顶点记作 $A,B,C$，设 $A B=3,B C=4,C A=5$。把对应三条边的容量记为 $u,v,w$。每次单独隔开一个人，跨过去的容量至少为 $n$。把隔开 $A,B,C$ 的三条不等式分别乘 2、1、3 后相加，

$ 2(u+w)+(u+v)+3(v+w)>=6n. $

左边正好是 $3u+4v+5w$。因此每份平均费用至少为 6，与前面构造所得的极限相同。这就是第四章的加权切割法。

#sub[这些乘数是怎样想出来的]
把三个乘数先写成 $x,y,z$。边 $A B$ 的容量在隔开 $A$、隔开 $B$ 时各出现一次，所以要让 $x+y=3$。同理 $y+z=4,z+x=5$。三式相加除以 2 得 $x+y+z=6$。现在分别减去一条边的长度，立刻得到 $x=2,y=1,z=3$。

最后还要检查三个乘数是否非负。比如 $x=(3+5-4)/2$，分子是两边之和减去第三边。三角不等式正好保证每次都可用非负数去乘下界。

#fresh()
#tag[第 20 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","c20",[20.1、20.10 切割下界])[逐个隔开三个顶点，用非负乘数合并三个下界，得到三角形半周长。一般边长见第 12 题。]

#scope("书内证明","s20.2",[20.2–20.6 局部筛选])[证明无非平凡三项等差数列的公差集能排除错误组合，构造各地独立的重编号，并核算 41 份的费用。]

#scope("书内证明","s20.7",[20.7–20.8 贝伦德构造])[用中点恒等式排除球面上的非平凡等差三项，按平方和计数，给出所需规模的整数集合。]

#scope("书内证明","s20.9",[20.9 精确构造的渐近上界])[按文献 [2] 第 5.1 节的思路给出完整构造，再由整批与余数处理任意充分大的份数。双误差下界另见第 13 章。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(20,1,false)[取 $N=9,L={0,2,3}$。按第 20.4 节的次序列出第 10、14、16 号的三个边号。若只做四份，哪一号要删掉？]
#drill(20,2,false)[两位三进制数只用 0、1。列出清单。若 $M=9,N=27$，只用前九个首项，最多可以从这些记录中截取几份共享比特？]
#drill(20,3,false)[取 $r=3$，找出所有平方和为 6 的数字向量。按六进制、首位最高写成十进制数，并直接核对这张清单是否合格。]
#sub[概念辨析]
#drill(20,4,false)[取 $N=9$。若清单是 ${0,2,4}$，举出一行通过三次检查却不成等差的记录。它和哪条合法等差记录在第一个人手里看起来一样？]
#drill(20,5,false)[有人说，只要在十进制中每位限用 0 到 4，就能任选其中三个数而不成等差。给一组反例。若再限两位数字之和为 5 呢？]
#drill(20,6,false)[第 20.7 节若把球面换成内部也可取的球，哪个推理会失效？在 $x^2+y^2<10$ 中找三个排成等差数列的不同数字向量。]

#fresh()
#sub[方法选择]
#drill(20,7,false)[清单 $L={1,3,4}$，边号为 0 到 10，想尽可能多地保留等差行。检查清单的合法性，分公差计数。若只做四份，如何约定各人都能执行的删除规则？]
#drill(20,8,false)[一批做 41 份，花费 81。做 $n$ 份时整批照此办理，尾数逐份花 2。写出准确费用。要保证每份严格低于 1.98，给出一个对所有大订单都有效的起点。]
#drill(20,9,false)[把第 20.8 节的进制由 $2r$ 改成 $2r-1$，其余不变。证明仍不进位。改为 $2r-2$ 时，用 $r=3$ 举例说明为什么不能照抄逐位相等的推理。再取 $r=4$，算算 $(1023)_6,(1320)_6,(2013)_6$，按平方和分堆还保险吗？]
#sub[独立证明]
#drill(20,10,false)[若 $L$ 为合格清单，$N>=2 max L+1$，证明不另限首项时，共同放行的记录恰有 $N abs(L)-2 sum_(a in L) a$ 条。解释每一条怎样独立改名。]
#drill(20,11,false)[取 $r>=2$，在 $r$ 位 $2r$ 进制的构造中，用本章给出的下界证明 $0<=1-(log abs(L))/(log M)<=(r+1+3 log r)/(r(1+log r))$，并说明它怎样推出平均费用的极限。]
#drill(20,12,false)[设三边长 $A B=a,B C=b,C A=c$。只许在三顶点间放线。用加权切割和同一份清单证明精确合做的最优渐近费用为 $(a+b+c)/2$。还须说明如何从整批推广到任意大的订单。]
#go(20)

// VOL3
#fresh()
#(head.update)("卷首问题")
= 第三卷　算术张量几何的应用 <vol3>
#sub[写几个 1 才能得到平方数]
把数字 1 写两遍，得到 11。写三遍，得到 111。用十进制写下去，末两位始终是 11。这样的数除以 4 余 3，可是平方数除以 4 只能余 0 或 1。于是连写两个或更多的 1，永远得不到平方数。

若把十进制改成三进制呢？三进制的 11 表示 $3+1=4$，一下就得到了平方数。再多写几个 1 试试。
$ 1+3+9&=13, \
 1+3+9+27&=40, \
 1+3+9+27+81&=121=11^2. $
同样是连写 1，为什么一个进制只看末两位就能排除全部可能，另一个进制却接连给出两个解？若连进制也允许变动，又怎样保证没有漏掉更大的解？

#sub[带着问题读证明]
这一卷选了几类看起来相差很远的问题。有些证明先把整数排成表，用一条张量不等式限制表中数字的大小。有些证明从一个假定存在的关系出发，算出构造某个张量的代价太低，和几何下界相冲突。

读每个例子时，可以在纸上分两栏。左栏写原题里想知道的量，右栏写张量估计能控制的量。两栏之间的等式或不等式，往往就是最值得多读一遍的地方。

#start(21,[等比数列中的完全幂])

在三进制里写下五个 1，换算成十进制，会得到一个平方数。

$ (11111)_3=1+3+9+27+81=121=11^2. $

再多写一个 1，和变成 $364$。它夹在 $19^2=361$ 和 $20^2=400$ 之间，已经不可能是平方了。不过，若允许改换进制，恰好可以凑出 $400$。

$ (1111)_7=1+7+49+343=400=20^2. $

再试一次，改用十八进制，只写三个 1。这一回，得到的数恰好是个立方。

$ (111)_18=1+18+324=343=7^3. $

如果一个整数能写成 $y^q$，其中 $y,q$ 都是至少为 2 的整数，就称它为*完全幂*。取整数 $x>=2$，把 $x$ 进制的 $n$ 个 1 所表示的数记为

$ N_(n)(x)=1+x+⋯+x^(n-1). $

#sub[是否还有第四个例子？]

得先约定至少写三个 1。要是只写两个，任取一个完全幂 $y^q>2$，用 $x=y^q-1$ 作底就行了。限制 $n>2$ 后，求 $N_(n)(x)=y^q$ 的全部正整数解，就是纳格尔–永格伦（Nagell–Ljunggren）方程的正整数问题。

文献 [13] 的推论 8.2 给出的名单恰好是上面三组。本章跟着这份研究稿来做其中的一段证明。我们会遇到一个有些出乎意料的问题。为了排除第四个例子，究竟需要检查多少个素数？

#sec("21.2",[只找一个素因子，够不够？])

例如 $N_(6)(3)=364$。刚才已排除了平方。要是再排除立方、四次方、五次方，一直试到 $2^q>364$，也能做完。可是把 $n$ 改成一百万，这样试就很麻烦。把 $364$ 分解一下。

$ 364=2^2⋅7⋅13. $

一个 7 就够了。若 $364=y^q$，由 $7∣y^q$ 必有 $7∣y$，于是至少有 $7^2∣364$，这和分解式矛盾。

#sub[把刚才的理由写成一个等式]

用 $v_(p)(m)$ 表示素数 $p$ 在非零整数 $m$ 的素因数分解中出现的次数，负号不计。若 $p∤m$，约定这个次数为零。把 $y$ 的分解式乘 $q$ 遍，便有

$ v_(p)(y^q)=q v_(p)(y). $

所以，只要找到一个恰好出现一次的素因子，就能排除一切完全幂。如果只找到了恰好出现两次的呢？由 $q∣2$ 知道，唯一还值得试的就是平方。$400=2^4 ⋅5^2$ 提醒我们，这一步确实不能省。

#result("把问题分成两半")[平方的情形可以借用永格伦的定理。为排除 $q>=3$，只需找到一个出现一次或两次的素因子。]

下面暂且放宽要求，只假设每个素因子至少出现三次。文献 [13] 把符合条件的非零整数称为 *3-full*。譬如 $2^3⋅3^4$ 就符合这个条件，但它连完全幂都算不上，因为 $3$ 和 $4$ 没有大于 1 的公因数。放宽条件后会多出许多数。这样做有什么好处呢？

#sec("21.3",[把等比数列求和公式倒过来用])

判断一个和里有几个因子 7，可不能把各项里 7 的次数相加。譬如 $1+6=7$，两个加数都没有因子 7。我们需要一个乘积。等比数列求和公式恰好把它送到了手边。

$ x^n-1=(x-1)N_(n)(x). $

假定 $N_(n)(x)$ 的每个素因子都至少出现三次。找出 $x^n-1$ 中恰好出现一两次的素因子，把每种各取一个，乘起来记作 $E$。如果没有，就置 $E=1$。下图每一个点代表一个素因子，先在同一列相加，再挑出总数不超过 2 的非空列。

#sketch(305,107,
((86,24,299,24,gray),(86,73,299,73,gray),(145,5,145,98,gray),(220,5,220,98,gray)),
((103,37,sea),(117,37,sea),(175,37,sea),(189,37,sea),(182,60),(246,60),(260,60),(274,60)),
((98,3,[$p=2$]),(170,3,[$p=3$]),(245,3,[$p=5$]),(6,31,[第一因子]),(6,54,[第二因子]),(6,81,[总次数]),(106,81,[$2$]),(178,81,[$3$]),(256,81,[$3$])))
#figcap("图 21-1")[先用两个较小的整数 $2^2⋅3^2$ 和 $3⋅5^3$ 演示计数规则。]

图里只有 2 会被选中。图中的第二因子有一个 3。现在把它换成满足假设的 $N_(n)(x)$，第二行每一列就只能是空的，或者至少有三个点。因此凡被选中的列，点全在第一行。应用到上面的乘积便得

$ E∣ x-1, quad E<=x-1. $

拿 $x=18,n=3$ 验算。$18^3-1=17⋅7^3$，所以 $E=17=x-1$。别看这两个因子互素，证明时并没有用到互素性。事实上 $N_(n)(x)$ 与 $n$ 模 $x-1$ 同余，两因子完全可能有公因数。

#sec("21.4",[为什么要比较三个整数的高度])

把上式改写成 $1=x^n+(1-x^n)$。当 $x$ 固定而 $n$ 增大时，右边一正一负，绝对值都大得很，差却始终只有 1。

这三个数还有一项限制。$x^n$ 的每个素因子至少出现 $n$ 次。假如 $N_(n)(x)$ 的每个素因子都至少出现三次，另一项 $1-x^n$ 里出现一两次的素因子，乘起来至多等于 $x-1$。能不能用这两条整除性质，估计这三个数究竟能有多大？

#sub[选一个量，既能表示大小，又能按素数相加]

一般地，设非零整数 $A=B+C$ 两两互素。我们称它为本原和，记

$ M=max(|A|,|B|,|C|), quad H=ln M. $

这里的高度 $H$ 用自然对数计量。为什么取对数？由素因数分解，对任一非零整数 $T$ 都有

$ ln |T|=sum_p v_(p)(T) ln p. $

譬如 $ln 72=3 ln 2+2 ln 3$。给定 $p$，多一个因子 $p$，高度的这项计算就多出 $ln p$。不同素数贡献的大小从此可以相加。

#note[本题取 $A=1, B=x^n, C=1-x^n$。两个相邻正整数互素，所以确实得到了本原和。最大的绝对值是 $x^n$，故 $H=n ln x$。]

要是能证明 $H$ 至多是 $ln E$ 的某个固定倍数再加上常数，代入 $E<=x-1$ 就能限制 $n$。下一步要弄清楚，这个上界从哪里来。

#sec("21.5",[从张量的比较到一个数的大小])

回忆前面各章比较同一个张量在不同地方的取值时，为什么要做整体估计。即使每个素数只提供一点信息，若这些信息能相加，就有可能超过一个由整体大小给出的上限。

文献 [15] 定理 1.3 把这种比较写成下面的形式。为了和上一节的 $H$ 区分，这里把几何张量泛函记作 $F$。给整数系数的非零张量 $T$ 的各条腿指定位置，给定尺度 $λ>0$，有

$ sum_p EE_p [F(T)-P_(λ)(T)]<=λ h_(∞)(T). $

方括号是整体与局部两种取值的差，每一项非负。$EE_p$ 表示按定理给出的分布求平均。对这里的整数张量，$h_(∞)(T)=ln sqrt(sum_j |T_j|^2)$，$j$ 遍历所有分量。例如系数为 3 和 4，就得到 $ln 5$。定理的要点在于，一组相容的取值可以同时用于各个张量和尺度。

#sub[整数等式里的张量在哪儿？]

若把 $x^n$ 直接看成只有一个系数的张量，$1-x^n$ 的整除信息就没用上。要同时看这两个数，可以先用一个分数 $u=-B/C$ 记录它们。这里

$ u=x^n/(x^n-1), quad u-1=1/(x^n-1). $

对 $p∣B$，分子有许多因子 $p$，在 $p$ 进距离下 $u$ 离 0 很近。对 $p∣C$，换看 $1/u$，它离 0 很近。两类信息都变成了一个点在不同地方的逼近问题。

文献 [14] 用张量编码一批这样的逼近条件。它的定理 3.3 把各处逼近的贡献同点的平均高度联系起来。这里还需选择合适的点，才能应用该定理。

#fresh()
#sub[为什么一个分数会引出六个点]

先看把 $u$ 写成 $r^2$ 会怎样。若 $p∣B$，则 $r$ 靠近 0。为了把这个条件变成靠近 1，先试 $1+r$。它在 $r$ 很大时也很大。我们想让 $r$ 的倒数靠近 0 时，得到另一个有限的目标。试用

$ (1+r)/(1-r)=(1/r+1)/(1/r-1). $

从左式看，$r$ 近 0 时目标是 1。从右式看，$1/r$ 近 0 时目标是 $-1$。例如 $p>3$ 整除 $B$ 时，分数与 1 相差 $2r/(1-r)$，其中 2 和 $1-r$ 的 $p$ 进绝对值都等于 1。因此差的 $p$ 进绝对值就是 $|r|_p$。再令这个分数等于 $U^3$，两个目标就各有三个立方根。下图按复数的通常坐标画出目标，沿着同色三角形看它们的对应关系。

#sketch(293,116,
((19,57,111,57,gray),(65,4,65,110,gray),(115,57,40,14),(40,14,40,100),(40,100,115,57),(15,57,90,14,warm),(90,14,90,100,warm),(90,100,15,57,warm)),
((115,57,sea),(40,14,sea),(40,100,sea),(15,57),(90,14),(90,100)),
((121,50,[$1$]),(-6,50,[$-1$]),(156,18,[绿色　$U^3=1$]),(156,36,[$p∣B$ 时的目标]),(156,68,[橙色　$U^3=-1$]),(156,86,[$p∣C$ 时的目标])))
#figcap("图 21-2")[六个目标是固定的。图上的欧氏长度不表示 $p$ 进距离。]

这六个顶点要和随 $u$ 变化的六个点分清。对给定的 $u$，$r$ 有两个取值，每个再给出三个 $U$。一般说来，它们都不在顶点上。

文献 [13] 式 (3.1) 把这种取点办法记作 $D$。选择它还有一个定量的理由。取平方根再取立方根，平均高度的主项降到了 $H/6$。还剩一个问题。六个目标里有四个连实数都不是，怎样使它们符合高度定理的条件？

#fresh()
#sub[怎样把六个顶点变成有理方向]

要用文献 [14] 定理 3.3，文献 [13] 第 3 节把目标和待测点都改写成过原点的直线。希望六个目标的斜率都是有理数，竖直线也允许。若待测点所对应的直线不具有这种性质，就可以在定理中自由选择有限多个非负权重。

先挑两个顶点。记 $ζ=(-1+sqrt(3) upright(i))/2$，则 $ζ^3=1,ζ^2=overline(ζ)$。想把 1 变到竖直方向，只须让横坐标在 $U=1$ 时变成零。想把 $ζ^2$ 变到水平方向，纵坐标就该含有因子 $ζ^2-U$。在纵坐标再乘 $ζ^2$，试取

$ (X,Y)=(1-U,ζ-ζ^2 U). $

为什么挑这个倍数？它使纵坐标的两个系数除去符号后恰好互为共轭。先验算六个顶点。利用 $1+ζ+ζ^2=0$，有

#tab3(7,[$U$],[$1$],[$-1$],[$ζ$],[$-ζ$],[$ζ^2$],[$-ζ^2$],[斜率],[竖直],[$-1/2$],[$-1$],[$1$],[$0$],[$-2$])
#figcap("表 21-1")[六个方向都可用一对有理数表示。]

再试待测的 $U$。若斜率为实数 $c$，由 $ζ-ζ^2U=c(1-U)$ 得

$ U=(ζ-c)/(ζ^2-c). $

分子分母互为共轭，所以 $|U|=1$。竖直时 $U=1$ 也一样。然而 $r^2=x^n/(x^n-1)>1$，$r$ 是非零实数，故 $|1+r|≠|1-r|$，从而 $|U^3|≠1$。这就证明了待测直线连实斜率都没有。

#fresh()
#sub[将各处的估计合在一起]

以下说明研究稿怎样从 $H/6$ 得到本题所用的数值不等式。读者初读时可以先看本页末式，做完下一节再回来核对系数。

取 $n>=14$，仍假定 $N_(n)(x)$ 的每个素因子都至少出现三次。文献 [13] 第 8 节在式 (4.6) 中作如下选择。对 $p∣B$，按 $0.146745v_(p)(B)-0.031$ 算。其余按 $0.04202v_(p)(C)$ 算。每项再乘 $ln p$。将前一类相加，得到

$ 0.146745 H-0.031 sum_(p∣x) ln p. $

不同的素因子各取一次，积不超过 $x$，故最后一项至少为 $-0.031 ln x$。后一类合计为 $0.04202 ln |C|$。又因

$ H-ln |C|=-ln(1-x^(-n))<0.0002, $

可以把 $ln |C|$ 换成 $H$，只须在下界里再减去 $0.04202⋅0.0002$。这里用了 $-ln(1-t)<=t/(1-t)$。在 $0<=u<=t$ 上将 $1/(1-u)$ 放大为 $1/(1-t)$ 再积分，就能得到这个不等式。

#sub[哪些量还需要原文的估计？]

这些系数能取多大，取决于六个点在不同地方的逼近程度。文献 [13] 第 5、6 节及第 8 节开头给出估计。对 $C$ 中只出现一两次的素因子，每个多容许 $0.235 ln p$ 的损失，合计为 $0.235 ln E$。其余修正连同刚才的小误差，总共小于 $0.189$。据此，原稿的式 (8.1) 给出

$ (0.146745+0.04202)H-0.031 ln x
  < H/6+0.235 ln E+0.189. $

从这里起，只用高中代数和对数函数就能得到本章所需的项数限制。

#sec("21.6",[先求一个够用的上界])

现在有两个数可以比较。一边的 $H$ 乘了 $0.188765$，另一边只乘了 $1/6$。假如这两个系数的大小颠倒，$H$ 再大也未必能引起矛盾。幸好

$ 0.188765-1/6>0.022. $

把较小的那项移到左边，代入 $H=n ln x$，再用 $ln E<=ln(x-1)<ln x$，得到

$ 0.022 n ln x &<0.031 ln x+0.235 ln E+0.189 \
 &<0.266 ln x+0.189. $

因为 $x>=2$，可以除以正数 $ln x$。先不要急着把 $x$ 也换成 2。看看 $x$ 大时，我们能省下什么。

$ 0.022 n <0.266+0.189/(ln x). $

例如 $x=10$，因为 $ln 10>2$，右边小于 $0.3605$，于是 $n<17$。现在再考虑全部 $x$，右边在 $x=2$ 时最大。用 $ln 2>0.69$ 便得

$ 0.022 n<0.266+0.189/0.69<0.540<0.022⋅25. $

#result("已经证明到哪一步")[接受上一页引用的估计，对整数 $x>=2$ 和 $n>=25$，$N_(n)(x)$ 总有一个素因子恰好出现一次或两次。]

这里倒推时只处理了 $n>=14$，会不会漏解？我们要排除的是 $n>=25$，这些数都在估计适用的范围内。剩下的问题是，为什么只排除这一段，便足够回答本章开头的问题？

#sec("21.7",[怎样把余下的情形接起来])

设还有一组新解。永格伦关于平方的定理告诉我们，在 $x,y>1,n>2$ 的范围里，$q=2$ 只给出开头的两组平方。因此新解的 $q>=3$，$N_(n)(x)$ 的每个素因子都至少出现三次。

接下来要用一条较早的结果。按文献 [13] 推论 8.2 所引的 Bugeaud 与 Mihăilescu 的定理 1，除去已列三组解，任何新解的项数 $n$ 的最小素因子至少为 29。

试想怎样用这条信息。$n$ 未必是素数。例如最小素因子是 29 的整数还可以是 $29⋅31$。无论哪一种，$n$ 本身总不会小于 29。这与上一节的 $n<25$ 相矛盾。

#tab3(3,[公比 $x$],[项数 $n$],[和 $y^q$],[$3$],[$5$],[$11^2$],[$7$],[$4$],[$20^2$],[$18$],[$3$],[$7^3$])
#figcap("表 21-2")[前两组由平方定理保留。第三组在引用项数限制前已经单独列出。]

#sub[研究稿为什么还要继续做到 $n>=12$？]

到这里，方程的解已经列完了。可是“不是完全幂”不保证“有一个只出现一两次的素因子”。第 21.2 节的 $2^3⋅3^4$ 就是一个反例。

文献 [13] 定理 8.1 研究后一种更细的性质，不预先假定和是完全幂，所以用不上“最小素因子至少为 29”。我们再算一步，看看怎样把刚才舍掉的信息用回来。

#sec("21.8",[一次放缩究竟损失了多少])

刚才把 $E<=x-1$ 放宽成 $E<=x$。当 $x=2$ 时，$E$ 原本只能等于 1，这一步却白白多付了 $0.235 ln 2$，几乎赶上常数 $0.189$ 了。这次保留 $x-1$，试着排除 $n>=16$。

在第 21.5 节末式里移项。因 $16(0.188765-1/6)-0.031>0.32257$，只要 $n>=16$，便有

$ f(x)=0.32257 ln x-0.235 ln(x-1)<0.189. $

两个对数都在增加。它们的差在哪儿最小？把 $x$ 暂时看成实数，算出

$ f'(x)=(0.08757x-0.32257)/(x(x-1)). $

分子在 3 和 4 之间由负变正。故整数最小值只需比较 $f(3)$ 和 $f(4)$。这一次要多算几位。

#tab3(3,[$x$],[$0.32257 ln x-0.235 ln(x-1)$],[与 $0.189$ 比],[$3$],[$>0.1914$],[大],[$4$],[$>0.189003$],[仍大])
#figcap("表 21-3")[表中是向下取的界。若只保留三位小数，第二行就分不出大小。]

两种情形都矛盾。这就排除了 $n>=16$。用来核对表中数字的有理数估计留作第 8 题。

原稿再分别处理 $n=12,13,14,15$。譬如 $n=12$ 时，$x^12-1=(x^6-1)(x^6+1)$，可以改在较小的因子上作估计。这些补充论证见文献 [13] 第 8 节。

#fresh()
#sub[本章结论与证明范围]

#scope("书内证明","s21.3",[怎样控制只出现一两次的素因子])[用乘积中次数相加证明 $E∣x-1$，允许 $x-1$ 与 $N_(n)(x)$ 有公因数。]

#scope("证明思路","s21.5",[从张量比较到式 (8.1)])[文献 [15] 定理 1.3、[14] 定理 3.3 与 [13] 第 3 至 6 节。原文要用代数数的高度、带权线性映射及其核上的估计。本章证明本题换坐标后待测方向不具有有理斜率，引用局部系数和修正项的界。]

#scope("书内证明","s21.6",[从数值估计到项数限制])[以文献 [13] 式 (8.1) 为前提，先排除 $n>=25$，再保留 $x-1$ 排除 $n>=16$。]

#scope("引用","s21.7",[已有的平方分类与项数限制])[永格伦的平方定理及 Bugeaud 与 Mihăilescu 的定理 1。文献 [13] 推论 8.2 后说明了项数限制所依赖的早期计算。]

#scope("前沿待核","s21.8",[完整的素因子结论和方程分类])[文献 [13] 定理 8.1 和推论 8.2。本章在引用前提下推出分类，未独立核验谱高度估计和 $12<=n<=15$ 的全部论证。]

#sub[自己动笔　·　基础计算]

#drill(21,1,false)[求 $N_(4)(3)$ 和 $N_(5)(3)$，分别找出只出现一次或两次的素因子。能否借此排除平方？]

#drill(21,2,false)[取 $x=7,n=4$，算出 $E$。检查 $E∣x-1$ 是否成立，说明为什么这不违背第 21.3 节的推导。]

#fresh()
#sub[概念辨析]

#drill(21,3,false)[甲说，一个数若每个素因子都至少出现四次，它就一定是平方或立方。乙说，如果每个素因子都恰好出现四次，它就一定是平方。两人各自对不对？]

#drill(21,4,false)[由 $n$ 的最小素因子至少为 29，能否推出 $n$ 至少为 29？反过来呢？假使只把第 21.6 节的上界证明到 $n<30$，本章的分类还差哪一个项数？]

#sub[方法选择]

#drill(21,5,false)[只用第 21.6 节的不等式 $0.022n<0.266+0.189/(ln x)$。当 $n=14$ 时，证明若 $N_(n)(x)$ 的每个素因子都至少出现三次，就有 $x<91$。]

#drill(21,6,false)[有同学想直接用 $ln |C|<H$ 代换第 21.5 节中左边的 $ln |C|$，从而省去一项误差。请用一个具体的数值不等式说明这么做的风险，并给出允许代换的方向。]

#sub[独立证明]

#drill(21,7,false)[证明 $gcd(x-1,N_(n)(x))=gcd(x-1,n)$。再证若 $N_(n)(x)$ 的每个素因子都至少出现三次，且 $p$ 是 $x^n-1$ 中只出现一两次的素因子，则 $p∤n$。]

#drill(21,8,false)[核对表 21-3。设 $0<t<1$，把 $2/(1-u^2)$ 展开成有限等比和及余项，在 $0<=u<=t$ 上积分，给 $ln((1+t)/(1-t))$ 求上下界。取 $t=1/3,1/2$ 算 $ln 2,ln 3$，有限和取十二项即可。]

#go(21)

#start(22,[从 Beal 猜想到费马大定理])

学过勾股定理的读者大概熟悉 $3^2+4^2=5^2$。如果把三个指数都改成 3，换一组正整数，等式还能成立吗？费马大定理告诉我们，只要三个指数相同，且都大于 2，就不会有正整数解。

如果允许三个指数各不相同呢？先看一个更宽的问题。允许它们相同，也允许不同，只要求每个都至少是 3。试试

$ 2^3+2^3=2^4, quad 3^3+6^3=3^5. $

有解！不过第一组的三个底数都被 2 整除，第二组的三个底数都被 3 整除。这个现象能不能避免？

#result("比尔（Beal）猜想")[设 $x,y,z$ 是正整数，$i,j,k$ 是不小于 3 的整数。若 $x^i+y^j=z^k$，则有一个素数同时整除 $x,y,z$。]

文献 [13] 把这条命题列作定理 1.1，给出一份证明稿。本章要看算术张量几何提供了哪一条关键估计，以及有了它还得做些什么。费马大定理早已有怀尔斯、泰勒等人的证明，本章考察的是另一条论证路线。

#sub[先把可能的反例写得具体些]

若一个素数同时整除两个底数，它就整除相应的两项。由等式，它还得整除第三项，也就整除第三个底数。因此，若有反例，三个底数必须两两互素。

这样，$x^i,y^j,-z^k$ 就是三个两两互素、和为零的非零整数。上一章的本原和又出现了。每一项里的素因子又都至少出现三次。

#sec("22.2",[为什么要数一数有几个立方])

取 $2^4⋅5^3$，它的每个素因子至少出现三次。倘若用上一章估计公比的办法，只把出现一两次的素因子列出来，就会得到空表。要再分得细一点，可以问，有哪些素因子恰好出现三次？

对真正的幂 $x^i$，若 $i>=4$，这样的素因子一个也没有。若 $i=3$，则要看 $x$ 本身。比如 $10^3$ 中 2 和 5 都恰好出现三次，$4^3$ 中的 2 却出现了六次。

#result("文献 [13] 定理 1.2 的一个结论")[三个非零整数两两互素，和为零。每一项中每个素因子至少出现三次。如果其中至少两项里，除素数 3 外，每个素因子都至少出现四次，则三项绝对值的最大值 $M<2^57$。]

分清这里的两个“三”。一个是某个素因子出现了几次，一个是允许例外的素数 3 本身。例如 $3^3⋅5^4$ 符合较强的要求，$3^4⋅5^3$ 就不符合。

#sub[怎样用这条估计？]

若 $i,j,k$ 中至多有一个 3，则另外两个指数至少为 4，这两项自动符合较强要求。对假想的反例便有

$ x^i<z^k, quad y^j<z^k, quad z^k<2^57. $

有了这个上限，就可以把所有可能的幂列出来逐个检查。可要是至少有两个指数为 3，就只剩下一项保证符合较强要求了。我们先看上限怎样算出来，随后再回头处理两个立方。

#sec("22.3",[怎样使两种高度估计各尽其用])

给符合较强要求的两项画上记号，余下的一项记作 $T$，置 $a=|T|/M$。三个非零整数和为零，绝对值最大的那个一定等于另两个绝对值之和。譬如 $13-8-5=0$，最大的 13 就是 $8+5$。

第一种办法沿用第 21 章的六个点 $D$，同时估计画了记号的两项。要使估计够强，希望这两项都大。先把 $M$ 画成整条线段，看看较小的加数有什么用。

#sketch(300,116,
((23,29,91,29,warm),(91,29,281,29),(23,50,281,50),(23,82,215,82,warm),(215,82,281,82),(23,103,281,103)),
((23,29),(91,29),(281,29,sea),(23,50,sea),(281,50,sea),(23,82),(215,82),(281,82,sea),(23,103,sea),(281,103,sea)),
((39,10,[$|T|$]),(168,10,[$M-|T|$]),(148,33,[$M$]),(103,63,[$|T|$]),(228,63,[$M-|T|$]),(148,86,[$M$])))
#figcap("图 22-1")[橙色表示未作记号的一项。两段绿色各表示一个作了记号的项。]

上图 $|T|<=M/2$，两个绿色长度分别是 $M$ 和 $M-|T|>=M/2$。下图 $|T|>=M/2$，较短的绿色段可能很短，倒是橙色段已经够长，可以改为单独估计它。还有一种情形没画出来。若 $|T|=M$，就更适合单独估计它了。

这说明按 $a$ 与 $1/2$ 的大小分两种情形，恰好能保证每次要估计的量都不小于 $M/2$。取对数以后，每项与 $H=ln M$ 最多只差 $ln 2$。

#fresh()
#sub[第一种情形　$|T|<=M/2$]

调整正负号，写成 $A=B+C$，使 $|A|=|T|$，$|B|=M$。由上一页的图，$|C|>=M/2$。在文献 [13] 第 7 节中，六个点给出的估计在这里化为

$ 0.12199 ln |B|+0.05112 ln |C|
  < H/6+0.313-0.0948. $

这是引理 7.1、7.2 和随后对定理 1.2 的证明所给的界。左端两个系数不同，绝对值大的那项配较大的系数，可以把左端估得更高。右边的 $0.313$ 来自通常绝对值处的估计，$-0.0948$ 是计入小素数等影响以后得到的修正上界。

代入 $ln |B|=H$ 和 $ln |C|>=H-ln 2$，有

$ 0.17311 H-0.05112 ln 2 < H/6+0.2182. $

把含 $H$ 的两项放在同一边，剩下的系数 $0.17311-1/6$ 是正数。于是

$ H < (0.2182+0.05112 ln 2)/(0.17311-1/6) < 39.37. $

#sub[为什么不能把两个系数都取小一点？]

假如为了省事，把 $0.12199$ 也降到 $0.05112$，不等式依然成立，移项后 $H$ 的系数却成了 $0.10224-1/6<0$。用一个负数乘以 $H$ 再与正常数比较，便得不到 $H$ 的上界了。

这也说明上一章为什么要花力气区别各个素数的次数。整除条件越弱，能保证的系数可能越小，到了某一步就推不下去了。

#fresh()
#sub[第二种情形　$|T|>=M/2$]

这回轮到单独估计 $T$。仍令 $A=±T$，写成 $A=B+C$，取 $u=-B/C$。上一章 $D$ 的六个目标对应 $B$ 或 $C$ 被素数整除。现在要测的是 $A$。由 $u-1=-A/C$ 看出，新的目标应在 $u=1$ 上方。

文献 [13] 式 (3.1) 给出的另一种取点法记为 $X$。为免和指数混淆，把虚数单位写作 $upright(i)$。

$ t^4=u, quad U^3=upright(i) (1+t)/(1-t). $

为什么用四次方？看看 $u$ 取到目标值 1 时会怎样。$t$ 可以是 $1,-1,upright(i),-upright(i)$。后两种分别给出 $U^3=-1,1$，恰好回到上一章的六个顶点。对实际的 $u≠0,1$，四个 $t$ 各给出三个点，平均高度的主项降到 $H/12$。

引用文献 [13] 第 7 节证明定理 1.2 时对 $X$ 给出的估计。在本题的条件下，$a=|T|/M>=1/2$，故

$ (0.10009-1/12)H &<0.368+0.224-0.10009 ln a \
 &<=0.592+0.10009 ln 2. $

除以正数 $0.10009-1/12$，得 $H<39.47$。两种情形都满足 $H<57 ln 2$，因为 $57 ln 2>39.50$。于是 $M=e^H<2^57$。

#note[这两页的计算说明如何从局部估计得到一个绝对上界。选择 $D$ 或 $X$ 取决于哪一项大，两个估计在 $a=1/2$ 处都能用。]

#sec("22.4",[有限不等于算得完])

上限 $2^57$ 约为 $1.44⋅10^17$。如果把它以下的正整数逐个配对，即使每秒检查十亿对，花的时间也远远超过一生。好在我们有两项是至少四次的幂。能否只给这两项配对？

置 $N=2^57$。先列出所有小于 $N$ 的正整数幂 $b^e$，要求 $e>=4$，组成集合 $S$。再把小于 $N$ 的正立方补进去，得到集合 $V$。

#sub[先拿 $N=100$ 练习]

$ S&={1,16,32,64,81}, \
  V&={1,8,16,27,32,64,81}. $

从 $S$ 任取 $u<=v$。如果它们是两个加数，第三项就是 $u+v$。如果其中一个是和，只能是较大的 $v$，第三项便是 $v-u$。所以，只要检查这两个值有没有一个在 $V$ 中。

试 $u=16,v=32$。差是 16，确实在表中。可是 $16+16=32$ 的三项都被 2 整除。这里还要加一道检查，$gcd(u,v)=1$。为什么查这一对就够了？因为一个数若整除 $u$ 和 $v-u$，就也整除 $v$。和的情形同理。

#result("检查范围")[假如存在所求反例，挑出两项指数至少为 4 的幂，就一定能在这张表里找到一对互素的数，其和或差仍在 $V$ 中。]

即使一个数有几种写法，也只需列一次。譬如 $64=2^6=4^3$，只要能写成指数至少为 4 的幂，它就在 $S$ 中。

#fresh()
#sub[怎样复核两亿多对数的计算]

现在恢复 $N=2^57$。$b=1$ 时无论指数多大都得到 1，单独放入表中。$b>=2$ 时，$b^e<N$ 强迫 $e<=56$。这样就不需要用计算机求近似的四次方根。

先让 $e$ 从 4 取到 56。每次从 $b=2$ 起逐一增加底数，若 $b^e>=N$ 就换下一个指数。把不同的数按从小到大排好。再把底数从 1 到 $2^19-1$ 的立方加入副本，去重排序，便有

$ |S|=23 299, quad |V|=546 773. $

若 $S$ 有 $m$ 个元素，依次固定较小的 $u$，可配的 $v$ 有 $m,m-1,⋯,1$ 种。总计 $m(m+1)/2=271 433 350$ 对。每对做两次查找，只有查到了才求最大公因数。

#tab3(3,[检查的数],[在 $V$ 中的次数],[其中 $u,v$ 互素],[$u+v$],[$167$],[$0$],[$v-u$],[$258$],[$0$])
#figcap("表 22-1")[文献 [13] 引理 2.1 的计数。按指数枚举底数，复算结果相同。#link(book-source+"/blob/main/verify_beal.py",text(fill:sea)[查看复算程序 ↗])]

两行有时会数到同一个等式。例如 $16+16=32$，选两个 16 会在第一行算一次，选 16 与 32 又会在第二行算一次。我们关心的是最后一列有没有非零的数，所以重复无妨。

至此，在引用高度界的前提下，反例中至多有一个指数为 3 的情形已经排除。若有两个立方，列这两张表的理由便不充分了。

#sec("22.5",[怎样用两个立方凑出新的本原和])

若有两个指数是 3，无论这两项在哪一边，总能把等式写成 $x^3+y^3=z^k$，其中 $z>0$，允许 $x,y$ 带负号。例如 $a^3+b^k=c^3$ 可以写成 $c^3+(-a)^3=b^k$。

先设 $k>=4$。想利用右边较高的次数，试把左边分解成乘积。若几个因子两两互素，右边每个素因子的次数就会原封不动地落在其中一个因子里。于是每个因子的素因子都至少出现四次。困难在于，我们需要的还是一个和。

#sub[试试让几个因子本身相加等于零]

请先看熟悉的分解 $x^3+y^3=(x+y)(x^2-x y+y^2)$。若再添一个三次单位根 $ζ=(-1+sqrt(3) upright(i))/2$，就有 $ζ^3=1$ 和 $1+ζ+ζ^2=0$，二次因子还可以拆开。

$ x^3+y^3=(x+y)(x+ζ y)(x+ζ^2 y). $

三项相加是 $3x$，差了一步。要使三个 $x$ 的系数也加成零，试把后两项分别乘 $ζ$ 和 $ζ^2$。它们乘起来是 1，原乘积不变。记

$ S=x+y, quad β=ζ x+ζ^2 y, quad overline(β)=ζ^2 x+ζ y. $

现在 $x$ 和 $y$ 的系数各是 $1,ζ,ζ^2$ 的某种排列。两项恒等式同时成立了。

$ S+β+overline(β)=0, quad S β overline(β)=z^k. $

这些数都属于爱森斯坦整数环 $ZZ[ζ]={a+b ζ : a,b∈ZZ}$。能不能直接用高度界，还得查一查三个因子是否互素。

#fresh()
#sub[为什么素数 3 需要单独处理]

先在普通整数里算。记 $Q=β overline(β)=x^2-x y+y^2$，则

$ Q=S^2-3x y, quad S Q=z^k. $

若素数 $p$ 同时整除 $S,Q$，它必整除 $3x y$。因 $x,y$ 互素，$p$ 不整除 $x,y$ 中的任何一个，故只能是 3。若 $3∣S$，上式中 $S^2$ 被 9 整除，$3x y$ 却只含一个 3，所以 $v_(3)(Q)=1$。

转到爱森斯坦整数中，令 $ρ=ζ-ζ^2$，则 $ρ^2=-3$。在这个环里，3 含有两个因子 $ρ$。若一个素因子同时整除三项中的两项，就整除所有三项，因而整除 $ζ S-β=ρ y$。而 $S,y$ 在普通整数中互素，有整数 $a,b$ 使 $a S+b y=1$，故它只能整除 $ρ$。

例如 $x=1,y=2$，则 $S=3$，$Q=3$。此时 $β=ζ+2ζ^2=ρ ζ$，正好有一个因子 $ρ$。这里只演示公因子的计算，$1^3+2^3=9$ 并不满足 $k>=4$ 的要求。

令 $j$ 在 $3∣S$ 时取 1，其余取 0。文献 [13] 引理 2.2 证明，将三项各除以 $ρ^j$ 后得到本原和，且当 $k>=4$ 时各个素因子至少出现四次。于是对这三个新数可用定理 1.3，最大模的自然对数小于 $37.54$。特别是

$ Q/3^j=|β/ρ^j|^2<e^75.08. $

#sub[这个上界能限制什么？]

假设 $Q/3^j$ 有个至少为 7 的素因子 $ℓ$。它不整除 $S$，所以 $z^k$ 中 $ℓ$ 的次数全在 $Q$ 里。这样一来，$Q/3^j$ 至少有 $7^k$ 那么大，$k$ 也就有了上界。下面来证明这样的 $ℓ$ 一定存在。

#fresh()
#sub[先排除 1，再找出一个足够大的素因子]

两个非零整数的立方之和不可能是 1。若都为正，和至少是 2。若一正一负，两个不同的正立方最少也差 7。故 $z>=2$，$S Q=z^k>=16$。

倘若 $Q/3^j=1$，就有 $Q<=3$。再由 $4Q-S^2=3(x-y)^2>=0$，得到 $S<=2 sqrt(Q)$，于是

$ S Q<=2 Q^(3/2)<=6 sqrt(3)<16, $

矛盾。所以 $Q/3^j>1$，取它的任一素因子 $ℓ$。它不等于 3。又因 $x,y$ 不全是偶数，逐一代入奇偶情形可见 $Q$ 是奇数，故 $ℓ≠2$。还需排除 5。

如果 $5∣Q$，由 $x,y$ 互素知 $5∤y$。模 5 除以 $y^2$，令 $r=x/y$，便有 $r^2-r+1≡0$。可是依次试 $0,1,2,3,4$，余数分别为 $1,1,3,2,3$，没有零。

于是 $7^k<=Q/3^j<e^75.08$。两边取对数，因 $39 ln 7>75.08$，得到 $k<=38$。研究稿在这里用了模 $ℓ$ 的乘法群。只为得到下界 7，依次检查小于 7 的三个素数就够了。

#sub[有了指数上界，还要排除每一个指数]

文献 [13] 第 2 节另给一条分情况的论证。$k$ 若有奇素因子 $d$，就把右边写成 $(z^(k/d))^d$。若没有，就取 $d=4$。$d=3$ 用引理 2.3 的递降法，$d=4,5$ 引用 Bruin 的定理，$d>=7$ 用引理 2.4。这些排除步骤仍要另证，单有 $k<=38$ 并不够。

#sec("22.6",[费马大定理怎样跟着得出])

若已接受比尔猜想的结论，令三个指数都等于 $n>=3$。我们得到每一组正整数解都必须有公因数。可是费马大定理说连一组解都没有。中间还差哪一步？

假定 $x^n+y^n=z^n$，令 $g=gcd(x,y,z)$。三项恰好可以同时除以 $g^n$，得到

$ (x/g)^n+(y/g)^n=(z/g)^n. $

这仍是一组正整数解，三个新底数的最大公因数却等于 1，和比尔猜想的结论矛盾。

#sub[为什么这一步不能直接搬回比尔猜想？]

拿 $3^3+6^3=3^5$ 来试。三个底数同时除以 3，左边成了 $1^3+2^3=9$，右边却是 $1^5=1$。若把原等式两边都除以 $3^3$，右边实际剩下的是 $3^2$。指数不同，约去的倍数也不同。

#sub[证明费马大定理，究竟少走了哪一段？]

甚至可以绕过比尔猜想的完整论证。约去最大公因数以后，若 $n>=4$，全部三项都符合第 22.2 节较强的条件，高度界和第 22.4 节的穷举足以排除。若 $n=3$，只需三个立方的经典递降法，即文献 [13] 引理 2.3。

所以，本章研究稿里的这条路线用不到 $x^3+y^3=z^k$ 中 $k>=4$ 的困难情形。费马大定理虽然可以从一个更一般的命题推出，研究它本身时，先分清到底要用一般命题的哪一部分，能省掉不少工作。

#sec("22.7",[两个有理数的幂相差 1])

还有一个熟悉的等式，$3^2-2^3=1$。大于 1 的相邻正整数中，只有 8 和 9 同为完全幂，这是米哈伊列斯库证明的卡塔兰猜想。改用有理数会怎样？

立刻有一组新的例子，$(5/4)^2-(3/4)^2=1$。因此排除两个指数都是 2 的情形。文献 [13] 的定理 9.1 允许每一项再带上独立的正负号。

#result("带符号的有理数卡塔兰方程")[设 $x,y$ 为非零有理数，$ε,δ∈{1,-1}$，整数 $i,j>=2$ 且 $(i,j)≠(2,2)$。研究稿的结论是，若 $ε x^i+δ y^j=1$，则交换两项后只能是 $i=2,j=3$，两项依次为 $9,-8$。]

先看 $i,j>=3$。设把第一项约成最简分数 $a/q$，其中 $q>0$。第二项便是 $(q-a)/q$。记 $b=q-a$，因 $gcd(a,q)=1$，便有

$ gcd(b,q)=gcd(a,b)=1. $

更要紧的是，第二项已经是最简分数，和第一项的分母完全相同。把一个最简分数取 $i$ 次方，分子、分母仍然互素。所以 $|a|$ 是 $i$ 次幂，$|b|$ 是 $j$ 次幂，$q$ 同时是这两种幂。

将 $a+b-q=0$ 的负项移到另一边，得到本原的三个正整数幂组成的等式，三个指数都至少是 3。这正是比尔猜想所排除的情形。即使 $q=1$ 也一样，因为 $1=1^i$。

#fresh()
#sub[有一个指数等于 2，还能沿用刚才的办法吗？]

交换两项后，设 $i=2<j$。沿用上页的 $a,b,q$，写 $a=σ w^2$，其中 $σ=±1$，$w$ 是正整数。于是

$ w^2=σ q-σ b. $

右边的两项都是带符号的 $j$ 次幂。因为左边还有一个平方，不能直接套用比尔猜想。为使两边的指数便于处理，把 $j$ 写成 $2^e d$，其中 $d$ 是奇数。

若 $d>=5$，正负号可吸收到奇次幂的底数里，得到 $w^2=s^d+t^d$。文献 [13] 引用 Darmon 与 Merel 的定理，排除这种两两互素的非零解。若 $4∣j$，就得到两个非零四次幂的和或正差等于平方，由该稿引理 9.2 排除。

剩下 $d=1$ 或 3，$e=0$ 或 1，且 $j>2$。写出四个乘积，只剩 $j=3,6$。两种情形下，$b/q$ 都能写成有理数的立方。为把符号放在常数项上，令

$ a/q=σ v^2, quad b/q=-σ u^3. $

两式相加再乘 $σ$，得到 $v^2=u^3+σ$。文献 [13] 引理 9.3 用递降法证明，在 $u v≠0$ 的有理数里，只能是 $σ=1,u=2,v=±3$。代回便有两项 $9,-8$。而 $v_(2)(8)=3$ 不能被 6 整除，故 $j=3$。

#note[有理数问题的分界由指数决定。两边指数都至少为 3 时，用的是比尔猜想。恰有一个指数为 2 时，用的是另外几条数论结果。]

#fresh()
#sub[本章结论与证明范围]

#scope("书内证明","s22.3",[从两种估计推到 $M<2^57$])[以文献 [13] 第 7 节的局部系数和修正上界为前提，分别推导两个关于 $H$ 的不等式。]

#scope("书内证明","s22.4",[有限枚举的范围和结果])[给出不漏掉任何反例的理由，另按指数从小到大重新计算引理 2.1 中的四个计数。复算范围限于这项枚举。]

#scope("证明思路","s22.5",[两个立方与爱森斯坦整数])[给出三因子构造和 $k<=38$ 的推导。文献 [13] 定理 1.3 及引理 2.2 的完整证明还要用二次数域中的素因子分解与高度比较。]

#scope("前沿待核","c22",[比尔猜想及其证明稿])[文献 [13] 定理 1.1 至 1.3。两种高度界及引理 2.3、2.4 的递降与同余论证未在书内独立核验。]

#scope("书内证明","s22.6",[比尔猜想蕴涵费马大定理])[约去最大公因数的论证完整。费马大定理已有独立的经典证明，见文献 [13] 引言所列 Wiles 与 Taylor、Wiles 的论文。]

#scope("引用","s22.7",[带符号的有理数卡塔兰方程])[依文献 [13] 定理 9.1 展开分母及指数的处理，引用比尔猜想、Darmon 与 Merel 的定理及该稿引理 9.2、9.3。整个分类仍依赖上述研究稿。]

#fresh()
#sub[自己动笔　·　基础计算]

#drill(22,1,false)[对 $2^3⋅3^4,3^3⋅5^4,16^3$，分别判断是否符合第 22.2 节较强的次数要求。]

#drill(22,2,false)[用 $N=100$ 的小表找出 $u=v$ 时所有使 $u+v∈V$ 的数对。有没有一对互素？]

#sub[概念辨析]

#drill(22,3,false)[“若有一个素数整除三个底数，就能把三个底数同除以它，得到更小的一组解。”请分别判断对费马方程和一般比尔方程是否正确，说明理由。]

#drill(22,4,false)[在第 22.3 节第一种情形中，为什么不能把 $ln |C|$ 直接换成 $H$？若只知道 $|C|>=M/4$，照原来的步骤还能得到 $M<2^57$ 吗？]

#sub[方法选择]

#drill(22,5,false)[把小表的上限改成 $N=7000$，取 $u=3^6,v=3^8$。证明若只检查和，不检查差，会漏掉一个等式。这里不要求三项互素。]

#drill(22,6,false)[对 $x^3+y^3=z^k$，若 $k$ 依次为 $12,16,25,77$，分别选一个足够用的指数 $d$，写出换过的底数。为什么两两互素的条件仍保留？]

#sub[独立证明]

#drill(22,7,false)[设 $r,s$ 是非零有理数，$r^3+s^5=1$。不先引用比尔猜想，证明两项约分后的正分母相等，且是一个十五次幂。再说明接受比尔猜想后怎样排除。]

#drill(22,8,false)[取有理数 $t>1$，构造两个非零有理数 $u,v$，使 $u^2-v^2=1$ 且 $u+v=t$。说明为什么从带符号的方程中排除 $(2,2)$ 很有必要。]

#go(22)

#start(23,[连续的强幂数])

把 $8=2^3$ 和 $9=3^2$ 写在一起。有件事，前面的 $7$ 和后面的 $10$ 都做不到。对这两个数，任取一个整除它的素数 $p$，$p^2$ 也整除它。这样的正整数叫作*强幂数*。按定义，1 也是强幂数。

还能不能找出相邻的两个？可以试着模仿 8 和 9。我们有 $9=3^2$，$8=2 dot 2^2$。如果能找到正整数解

$ u^2-2 v^2=1, $

并且 $v$ 是偶数，那么 $2v^2$ 中的因子 2 至少出现三次，别的素因子至少出现两次。于是 $2v^2,u^2$ 就合乎要求。

怎样由一组解得到下一组？把左边分解为 $(u+v sqrt(2))(u-v sqrt(2))$。两个因子的乘积要保持为 1，可以分别乘上 $3+2sqrt(2)$ 和 $3-2sqrt(2)$。相乘后，新的两个系数为

$ u'=3u+4v, quad v'=2u+3v. $

$v'$ 仍是偶数。由 $(3,2)$ 得 $(17,12)$，找到了 288 和 289。继续下去，$u$ 逐次增大，所以这样的数对有无穷多组。

要是再加一个呢？我们想找连续三个强幂数。前面的构造一次给出两项，对第三项却没有保证。譬如 288 和 289 的前后是

$ 287=7 dot 41, quad 290=2 dot 5 dot 29. $

多试几次，大概也能找到这样的分解。可是此法只产生某一类数对。即使这一类全都接不上第三项，别的数对怎么办？要排除所有可能，得找三项共同满足的条件。

#sec("23.2",[从第三项看中间一项])

用 $n$ 表示中间一项。偶强幂数一定能被 4 整除。若 $n$ 是奇数，$n-1,n+1$ 是两个相差 2 的偶数，怎能都被 4 整除？所以只需考察 $4 ∣ n$。这回 $8,9$ 可以留下，$7,8,9$ 却因 7 失败。

若公差改成 2，$n$ 就得是奇数。否则 $n,n+2$ 这两个偶数已经不合要求。下面把两种情形合起来研究，写成

$ n-d, quad n, quad n+d, quad n>d>0. $

对 $d=1,2$，上面的限制还保证了 $n,d$ 互素。

公差为 1 时，无连续三个强幂数这一猜想以 Erdős、Mollin 和 Walsh 的名字命名。文献 [16] 把它和公差为 2 的问题一起处理，整个论证无须先假定 abc 猜想。

#sub[只出现一次的素因子]

$12=2^2 dot 3$ 差在哪里？只差一个 3。用 $Q(j)$ 表示在正整数 $j$ 中指数恰为 1 的所有素数的乘积。没有这样的素数时，空积取 1。于是 $Q(12)=3$，而 $Q(j)=1$ 就等价于 $j$ 是强幂数。文献 [16] 把这个函数记作 $P(j)$。

能否把两端合并为 $Q(n^2-d^2)$？先算一算

$ Q(10) Q(12)=10 dot 3=30, quad Q(120)=15. $

两个因子里的 2 合起来出现了三次，从乘积的记录里消失了。因此合并后可能漏掉问题。不过我们想排除三个强幂数，可以从三项都满足要求出发。此时每个素数的指数相加后仍不可能为 1。所以一定有

$ Q(n)=Q(n^2-d^2)=1. $

这两个等式是由假设推出的必要条件。下面一直沿用这个方向。若已知 $Q(n^2-d^2)>1$，即使说不出哪一端出了问题，也可以断定至少有一端不是强幂数。

#sec("23.3",[三个整数怎样变成一个逼近问题])

现在的问题是，能否在 $n$ 很大时，证明刚才两个等式至少有一个不成立？有个小麻烦。把三项各自分解，再把指数乘上 $ln p$ 求和，只得到三个恒等式。例如

$ sum_p v_p (n-1) ln p=ln(n-1). $

等号丝毫没有反映 $n-1$ 和 $n$ 相邻。得设法让三个分解都来说明*同一个数*的性质。先取 $d=1$，看 $n=49$。把 49 分别减去图中横排的三个数。每个点给出一处整除关系，点旁的数表示相应的素因子出现几次。

#sketch(285,99,
  ((48,24,263,24),(48,51,263,51),(48,78,263,78),(82,16,82,89),(161,16,161,89),(240,16,240,89)),
  ((82,24),(240,24),(82,51),(240,78)),
  ((20,0,[$t$]),(79,0,[$1$]),(158,0,[$0$]),(234,0,[$-1$]),
   (0,18,[$p=2$]),(0,45,[$p=3$]),(0,72,[$p=5$]),
   (91,11,[$4$]),(249,11,[$1$]),(91,38,[$1$]),(249,65,[$2$])))
#figcap("图 23-1")[每一列算 $v_p (49-t)$。图中只列出 $p=2,3,5$。]

看第一行。$49-1=48$ 能被 $2^4$ 整除，$49+1=50$ 却只能被 2 整除一次。按 2 进距离，49 离 1 更近。再添一行 $p=7$，中间一列就有了一个 2，左右两列都没有点。

一般地，令 $x=n/d$。当 $p$ 不整除 $d$ 时，

$ v_p (x-t)=v_p (n-d t), quad t=1,0,-1. $

于是每处都在问 $x$ 离三个固定目标中的哪一个近，有多近。接下来还得让估计区分“很近”和“仅近一层”。

#sec("23.4",[为什么还要算一次导数])

把 $x$ 换成一个满足下式的代数数 $z$。先别管为什么取六次方，试着把两个邻项的乘积放进一个平方根里。

$ eta^2=1-x^2, quad z^6=i x+eta. $

因为 $(i x+eta)(i x-eta)=-1$，相减或相加给出

$ z^6-z^(-6)=2i x, quad z^6+z^(-6)=2eta. $

这样，$x=0$ 对应 $z^12=1$ 的十二个根。$x=±1$ 时，两个选择 $i x±eta$ 则重合了。中心与两端所处的地位不同，得分开算。

#sub[看一看平方根的影响]

暂取 $d=1$，设 $p>3$ 且 $p$ 在 $n^2-1$ 中的指数为 $m>0$。写 $eta^2=p^m c$，其中 $p$ 不整除 $c$。把赋值扩到含有 $eta$ 的域，仍取 $v_p (p)=1$，就有 $v_p (eta)=m/2$。

为看清一次变化，把 $p$ 暂换成形式变量 $T$。给 $T$ 加一个满足 $h^2=0$ 的量，比较 $(eta+h u)^2$ 与 $c(p+h)^m$ 的一次项，得到

$ 2 eta u=c m p^(m-1), quad v_p (u)=v_p (m)+m/2-1. $

若 $m=1$，右边是 $-1/2$。若 $m>=2$，右边非负！一次项恰好分出了我们要的两种情形。

这只是固定 $c$ 的形式计算。整数 $p$ 在数域中不能任意改动。文献 [16] 第 2 节构造能同时比较两种提升的环，第 15.4 节还要估计 $c$ 的提升所产生的项。下面看看这些局部计算怎样汇总。

#sec("23.5",[张量比较用在什么地方])

一个素数处可能靠近 1，另一个素数处却靠近 0。若对每个 $p$ 单独挑一种构造，分别用一次上界，右端的 $ln n$ 也要付许多次。我们需要一条不等式，把各处不同的收益放在左边，右边只出现一次整体的大小。

先写出文献 [15] 定理 1.3 在非零整数张量 $T$ 上的形式。固定位置和尺度 $lambda>0$，$H$ 表示几何泛函，$P_p$ 表示对应的随机局部泛函。各项非负，且

$ sum_p bb(E)[H(T)-P_p (T)] <= lambda ln norm(T)_"F". $

这里 $norm(T)_"F"$ 是各项平方和的平方根。若只有一个标量 48，各处的差就是 $lambda v_p (48) ln p$，左边等于 $lambda(4 ln 2+ln 3)$。这正是前面的恒等式。

#sub[张量比单个数多记了什么]

文献 [16] 第 5～6 节把有限个输入的取值和要读出的结果一起编进张量。保留哪些幂次、从哪些方向读，都是测试的条件。限定一段频率和一个扇形区域，原文称为一个窗口。定理 6.6 把上述比较推广到这些测试的极限。这样能在同一组输入上比较几种读法，计入它们重复给出的信息。

第 8 节用两个因子上的读数控制乘积的一次项。第 9 节安排各处可不同的逼近方向。还要证明这些读数的大小可以用信息熵估计，才得到定理 3.5 的谱不等式。我们引用这部分工作。它把上页的一次项也纳入了比较。

这里的顺序很重要。若分别为 $p=2,3$ 造出 $T_2,T_3$，各用一次比较，右端就会有 $ln norm(T_2)_"F"+ln norm(T_3)_"F"$。仅凭局部的计算，不能把这个和擅自换成其中较大的一项。

#fresh()
#sub[从谱不等式到一个可代数值的式子]

把十二个目标放进谱不等式，选取论文所用的两段频率区间之一，其右端点为 $sqrt(3)$。以下只写公差为 1 或 2 会用到的形式。记

$ Y=2-2/sqrt(3), quad R=7/sqrt(3), quad A=Y-R/6. $

以 $p>3$ 恰好在 $n$ 中出现两次为例。文献 [16] 引理 15.9、15.10 的估计合起来，在 $2 ln p$ 的每一单位中，局部贡献至少为 $Y$，高度的主要开销为 $R/6$。相减还剩 $A approx 0.171724>0$。下界能约束 $n$，正依靠此处的正号。

若 $p$ 出现三次以上，还能多得一些。把额外的量记进 $W(n)$。对每个恰好出现 $m$ 次的素数 $p$，它在 $W(n)$ 中的指数定为

$ m + cases(0 & m <= 2, 3.09+1.801(m-3) & m>=3). $

例如 $W(8)=2^6.09$，$W(12)=12$。这些小数是原文选取的下估计，下面按写出的有限小数使用。

#result("引用　文献 [16] 定理 15.3 的特例")[
  若 $n>d>0$ 互素，$d=1$ 或 2，则
  $ A ln W(n)<C+Y ln Q(n)+R/2 ln Q(n^2-d^2)+ (5R)/6 ln d. $
  $d=2$ 时 $C=12.823642$。$d=1$ 时可统一取 $C=15.625$，若 $4 ∣ n$，还可以取 $C=13.3491$。
]

右端的常数包含了小素数处的修正。我们没有重算这些常数。现在可以从这个不等式出发，独立完成化简。

#sec("23.6",[把无限问题缩到多大])

设三项都是强幂数。先取 $d=1$。两个 $Q$ 都等于 1，$ln d=0$。又已知 $4 ∣ n$，于是

$ A ln W(n)<13.3491, quad log_2 W(n)<13.3491/(A ln 2)<112.15. $

取 $d=2$ 时，$n$ 是奇数，最后一项不能丢。相应地

$ log_2 W(n)<12.823642/(A ln 2)+(5R)/(6A)<127.35. $

若要核对最后一位，可用 $1.7320508<sqrt(3)<1.7320509$ 和 $0.6931471<ln 2<0.6931472$。这些都是对数的上界，绝不能直接把 $n$ 限在 128 以内。

#sub[多出的权重能省多少功夫]

试着列出某个界限以下的强幂数。偶次幂都能放进平方里。奇数次的指数至少为 3，先拿走三次，剩下的又都是偶数了。因此每个强幂数都能唯一写成

$ n=r^2 s^3, quad s " 不含平方因子". $

这里 $r,s$ 是正整数，$s$ 恰为所有指数是奇数的素因子的积。譬如 $2^5 dot 3^2=6^2 dot 2^3$，$r,s$ 可以不互素。

对每个整除 $s$ 的 $p$，$W(n)$ 至少比 $n$ 多计了 3.09 次。于是 $s^6<=n s^3<=W(n)$。在公差为 1 时，光用 $n<2^112.15$ 只能限制 $s<2^(112.15/3)$。有了额外权重，就得到 $s<2^(112.15/6)<2^19$。对 $s$ 的枚举已经不难了。

#sec("23.7",[怎样利用相邻的两项])

剩下的 $r$ 仍然太多。单是 $s=1$，用 $n<2^112.15$ 就得考虑 $2^56$ 个以上的正整数 $r$，加上偶数限制也还有一半。需要把 $n+d$ 是强幂数这件事提前用上。

若 $n+d=u^2 v^3$，那么 $u,v$ 中至少有一个不超过 $(n+d)^(1/5)$。否则两者相乘，$u^2 v^3$ 就超过了 $n+d$。知道其中一个较小，有什么用？

我们想让 $n+d$ 的分解保留它和 $n$ 的距离。把 $d(n+d)$ 写成一对共轭数的积，就能在其中一个因子里明确看见 $d$。取 $omega=sqrt(-d s)$，有

$ (d+r s omega)(d-r s omega)=d^2+d r^2 s^3=d(n+d). $

左边是 $d+r s omega$ 的范数。譬如 $n=8,d=1$，此时 $s=2,r=1$，$omega^2=-2$。试把范数为 9 的数写成范数为 3 的数的平方。

$ (1+omega)^2=-1+2omega, quad (1+omega)(1-omega)=3. $

平方的实部是 $-1$，差了一个符号。取负再取共轭就得到 $1+2omega$。因此搜索时可让实部取正负两种符号。

一般的环里未必能直接分解元素。文献 [16] 引理 16.3 改用两个理想所给出的格，把 $u,v$ 写成两个格向量的范数分别除以相应的格指数。先枚举较小的一边，固定它以后，实部条件在另一边就成为二次或三次方程。这一段需要理想的分解理论和格点枚举，以上只演示了动机。

还可以核对公差为 2 的第一个例子。$25+2=27=1^2 dot 3^3$，这次较小的是 $u$。仍取 $omega^2=-2$，算得 $(-2+omega)^3=4+10omega$，实部是 $2^2$。原文例 16.5 将它与 $8,9$ 并列，说明两边都必须考虑。

#fresh()
#sub[最后检查哪一项]

先在很小的范围内照做一次。取 $d=1$，暂时只看 $1<n<=100$。中间一项是 4 的倍数，且 $s^3<=100$，故 $s$ 只有 $1,2,3$ 三种可能。逐行列出 $n$，最后一列才检查 $n+1$。

#tab3(3,[$s$],[$n=r^2s^3$ 的候选值],[$n+1$ 为强幂数时的 $n$],
  [1],[4，16，36，64，100],[无],
  [2],[8，32，72],[8],
  [3],[无],[无])
#figcap("表 23-1")[第三行 $s=3$，$27r^2$ 要被 4 整除，最小值已是 108。]

只有 8 留下。最后才看 $8-1=7$，用一个指数为 1 的素因子就能排除。大范围搜索中，最后一步也只需给出这样的素数 $p$，核对 $p ∣ n-d$ 和 $p^2$ 不整除 $n-d$ 即可，无需分解整个 $n-d$。

#result("引用　文献 [16] 命题 16.1")[
 对强幂数对 $n,n+d$，要求 $n>d$，并加上第 23.2 节的奇偶限制。当 $d=1$ 且 $n s^3<=2^114$ 时共有 46 对。当 $d=2$ 且 $n s^3<=3 dot 2^126$ 时共有 15 对。每一对的 $n-d$ 都有指数为 1 的素因子。
]

因为 $112.15<114$ 且 $2^127.35<3 dot 2^126$，两个搜索范围都覆盖了第 23.6 节的界限。接受上述比较和搜索结果，就得到原稿定理 1.1，即三个成等差数列的强幂数公差至少为 3。结合 8 和 9，连续强幂数最长恰有两个。

原文第 16.5 节分别说明重做搜索和核对已有结果的办法。核对最后列出的 61 个素因子，只能说明留下的数对都不行。还要检查格点枚举没有遗漏，才能断言再没有别的数对。

#sec("23.8",[费马小定理能否多给一个因子])

换一道题。固定整数 $a>=2$。若奇素数 $p$ 不整除 $a$，费马小定理保证 $p ∣ a^(p-1)-1$。这里的指数 $p-1$ 来自哪里？在模 $p$ 下，把 $1,dots,p-1$ 分别乘上 $a$，所得的非零余数互不相同。把它们乘起来并约去 $(p-1)!$，就得到了这个结论。

又有多少次 $p^2$ 也整除 $a^(p-1)-1$？满足这个更强条件的 $p$ 称为以 $a$ 为底的 Wieferich 素数。我们要数的是其余那些不整除 $a$ 的奇素数，即*非 Wieferich 素数*。

举个例子。$2^3-1=7$。虽然指数不是 $7-1$，却能推出 $7^2$ 不整除 $2^6-1$，因为

$ 2^6-1=(2^3-1)(2^3+1)=7 dot 9. $

要把这件事推广，困难在于，若 $p$ 在 $a^m-1$ 中恰出现一次，$m$ 未必整除 $p-1$。例如 $3$ 在 $2^4-1=15$ 里只出现一次，但 4 并不整除 2。该找一个同时整除 $m$ 和 $p-1$ 的指数。

令 $e$ 为使 $a^e ≡ 1 (mod p)$ 的最小正整数，叫作 $a$ 模 $p$ 的*阶*。凡是 $a^k ≡ 1 (mod p)$，把 $k$ 除以 $e$，余数记为 $j$，则 $a^j ≡ a^k ≡ 1 (mod p)$。由 $0<=j<e$ 知 $j=0$。所以 $e$ 正是我们需要的公因子。

回到 $p=3,a=2,m=4$。模 3 看，2 的幂依次是 $2,1,2,1,dots$。阶为 2，因此先从 $2^4-1$ 退回 $2^2-1$。在这个例子里已经到了 $p-1$。一般还要再走一步。

#fresh()
#sub[把指数换成阶，再换成 $p-1$]

因为 $e ∣ m$，$a^e-1$ 整除 $a^m-1$。于是 $p$ 在 $a^e-1$ 里至少出现一次，又至多出现一次。再令 $k=(p-1)/e$。有

$ (a^(p-1)-1)/(a^e-1)=1+a^e+dots+a^((k-1)e) ≡ k (mod p). $

由于 $1<=k<=p-1$，这个商不能再提供一个 $p$。于是只要在任意一个 $a^m-1$ 中找到恰好出现一次的奇素数，就找到了一个非 Wieferich 素数。

怎样让前面的估计帮忙？它告诉我们，若 $W(n)$ 大，等差数列三项中就得有足够多的素因子只出现一次。为了使这些素数全落在两端，可以故意取

$ d=1, quad n=a^r, quad r>=2. $

这时 $Q(n)=1$，两端的积正好是 $a^(2r)-1$。若 $a$ 是偶数，积为奇数。若 $a$ 是奇数，$a^2 ≡ 1 (mod 8)$，所以积是 8 的倍数。两种情形下 $Q(a^(2r)-1)$ 都不会含 2。

#sub[为什么只知道有一个还不够]

即使每次都有一个，也可能反复数到同一个。例如取 $a=2$，$r=1,2,3,4$ 时，依次得到

$ 2^(2r)-1=3, 15, 63, 255, quad Q=3,15,7,255. $

素数 3 在第一、二、四次都算了进去。接下来我们先估计所有乘积的对数之和，再估计一个素数最多能贡献多少，最后相除。

#sec("23.9",[由局部比较估计素数的个数])

以 $M_a (X)$ 表示不超过实数 $X>=2$ 的、以 $a$ 为底的非 Wieferich 奇素数的个数。我们来推导文献 [16] 推论 15.16。这里值得保留原文的小数，看看它们怎样影响结论。

设 $r>=2$。若 $p$ 在 $a$ 中出现 $j$ 次，在 $n=a^r$ 中就有 $m=r j$ 次。在 $W(n)$ 中多出的指数至少为

$ 1.801(m-2)>=1.801(r-2)j. $

第一步在 $m=2$ 时两边都是 0，在 $m>=3$ 时用 $3.09>1.801$。第二步用 $2j>=2$。乘上 $ln p$ 并求和，再加回 $ln n$，得到

$ ln W(a^r)>=(2.801r-3.602) ln a. $

令 $B_r=ln Q(a^(2r)-1)$。代入第 23.5 节的不等式后，右边只剩 $C+(R/2)B_r$。移项，除以正数 $(R/2)ln a$，得到

$ B_r/(ln a)> (2A)/R (2.801r-3.602)-(2C)/(R ln a). $

若 $a$ 为偶数，$4 ∣ n$，用 $C=13.3491$ 和 $a>=2$。若 $a$ 为奇数，用 $C=15.625$ 和 $a>=3$。两种情形下末项的绝对值都小于 9.531。再用 $0.08498<2A/R<0.085$，得到

$ B_r>(0.238r-9.84) ln a. $

这个下界在 $r=1$ 时是负数，所以那时也成立。系数 0.238 的一半就是最后的计数估计中出现的 0.119。

#fresh()
#sub[按素数逐个扣除重复]

取 $L=floor((ln(X-1))/(ln a))$。若 $1<=r<=L$，则 $a^r+1<=X$。尽管 $a^(2r)-1$ 可能远超过 $X$，它的每个素因子都整除 $a^r-1$ 或 $a^r+1$，所以至多为 $X$。

固定一个被计入的 $p$，令 $t$ 为 $a^2$ 模 $p$ 的阶。这次用 $a^2$，是为了让 $t$ 直接整除 $r$。下图在 $a=2$ 时列出 $p=5,7$ 可能出现的位置。圆点只表示可整除，尚未检查指数。

#sketch(277,68,((54,29,269,29),(54,55,269,55)),
  ((96,29),(138,29),(180,29),(222,29),(264,29),(117,55),(180,55),(243,55)),
  ((2,1,[$r$]),(2,23,[$5, t=2$]),(2,49,[$7, t=3$]),
   (72,1,[1]),(93,1,[2]),(114,1,[3]),(135,1,[4]),(156,1,[5]),(177,1,[6]),(198,1,[7]),(219,1,[8]),(240,1,[9]),(258,1,[10])))
#figcap("图 23-2")[每行相隔 $t$ 列出现一个点，所以一个素数最多计入 $floor(L/t)$ 次。]

又因 $p ∣ a^(2t)-1$，可知 $p<=a^t+1$。若 $p<=a^t$，它对 $sum_(r=1)^L B_r$ 的贡献就至多为 $(L/t) ln p<=L ln a$。只剩一种例外，$p=a^t+1$。每个 $t$ 至多有一个这样的素数，多出的量合计至多为

$ L sum_(t>=1) (ln(1+a^(-t)))/t <= L sum_(t>=1) a^(-t)/t
= L ln(a/(a-1))<=L ln a. $

这里用了 $ln(1+x)<=x$，再把几何级数从 0 积分到 $1/a$。即使把所有例外加起来，也只需多算一个素数的份额。

#sub[把上下两边合起来]

先设 $L>=1$。把第 23.9 节开头的下界从 $r=1$ 加到 $L$，用 $1+dots+L=L(L+1)/2$。再和刚才的上界放在一起。

$ (0.119(L+1)-9.84)L ln a
  < sum_(r=1)^L B_r <= (M_a (X)+1)L ln a. $

#fresh()
约去 $L ln a$，再用 $X-1>=X/2>=X/a$，有

$ L+1>(ln(X-1))/(ln a)>=(ln X)/(ln a)-1. $

故 $M_a (X)>0.119 (ln X)/(ln a)-10.959$。若 $L=0$，则 $X<a+1<=a^2$，下面的不等式右端为负，仍然成立。

#result("在第 23.5 节的估计下")[
 对每个整数 $a>=2$ 和实数 $X>=2$，
 $ M_a (X)>0.119 (ln X)/(ln a)-11. $
 因此固定底数时，非 Wieferich 素数有无穷多个。
]

这里的下界并不适合拿来估计小范围内的个数。即使取 $a=2$ 和 $X=2^100$，它也只保证有一个。要紧的是 $X$ 可以任意增大，而同一个素数的重复贡献已经扣除了。

回想这一章的两个问题。排除连续三个强幂数时，我们假定两端的 $Q$ 都等于 1，因而把 $n$ 限在有限范围内。数素数时，我们特意让 $n=a^r$ 越来越大，逼出两端的贡献。两次用的正是同一个比较式。后一个推导没有调用前一题的计算机搜索，也没有借用下一章的 $a b c$ 猜想。

#sub[本章结论与证明范围]
#scope("书内证明","c23",[相邻数对、奇偶限制和计数])[给出无穷多组相邻强幂数。从第 23.5 节引用的估计推出两个搜索界和非 Wieferich 素数计数下界。]
#scope("证明思路","s23.4",[从局部一次项到整体比较])[形式变量的计算说明重数的作用。真正的提升、窗口乘积公式、谱不等式和常数估计见文献 [16] 第 2～15 节。]
#scope("前沿待核","s23.7",[连续强幂数])[文献 [16] 定理 1.1 还依赖命题 16.1。这里只手算了一个小范围，没有复现原文的格点搜索或逐份核验证书。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(23,1,false)[把 $72,108,200$ 各写成 $r^2s^3$，要求 $s$ 不含平方因子。哪一个的 $s$ 最大？]
#drill(23,2,false)[取 $a=2$。算出 $Q(2^10-1)$，指出由此得到的非 Wieferich 素数。]

#sub[概念辨析]
#drill(23,3,false)[用 $n=11$ 说明两端合并时为何会漏掉一个 2。再找两个都不是强幂数、乘起来却是强幂数的不同正整数。]
#drill(23,4,false)[由 $p ∣ a^m-1$ 能否断定 $p$ 在 $a^(p-1)-1$ 中只出现一次？试取 $a=8,p=3,m=2$。]

#sub[方法选择]
#drill(23,5,false)[在 $n<=100$ 的范围内手工检查公差为 2 的情形。先列出奇强幂数，再找 $n,n+2$，最后才检查 $n-2$。]
#drill(23,6,false)[假如只求证 $M_a (X)$ 无界，可以不计算第 23.9 节中那些例外素数的总贡献吗？用 $p<=a^(2t)$ 代替 $p<=a^t+1$，写出一个较弱的下界。]

#sub[独立证明]
#drill(23,7,false)[设 $p$ 是奇素数，$e$ 是 $a$ 模 $p$ 的阶。证明 $p$ 在 $a^m-1$ 中恰出现一次，当且仅当 $e ∣ m$，$p$ 在 $a^e-1$ 中恰出现一次，并且 $p$ 不整除 $m/e$。]
#drill(23,8,false)[文献 [16] 定理 1.2 还讨论任意公差。这里做其中一步。设三项均为强幂数，$g=gcd(n,d)$，$N=n/g,D=d/g$。证明 $g$ 也是强幂数，并且 $U=Q(N-D)Q(N)Q(N+D)$ 整除 $g$ 的不同素因子之积。小心检查 2 能否在 $U$ 中出现两次。再推得 $U<=sqrt(g)$。]


#go(23)

#start(24,[abc 猜想与位置的代价])

把 $3,125,128$ 分解成素因数，能得到 $3,5^3,2^7$。只记下出现过的素数 2、3、5，忘掉它们各自的指数，还能猜出原来的数有多大吗？

单看 $2^7$，当然没有办法。把指数换成七万，记录一字不改。可是这三个数之间有个关系，

$ 3+5^3=2^7. $

指数不能随便改。一个等式能在多大程度上限制三个数的大小？用 $r(u)$ 表示正整数 $u$ 的不同素因子的乘积，约定 $r(1)=1$。例如 $r(12)=6$。注意这与上一章的 $Q(12)=3$ 有区别，2 在这里也算一次。

#result("abc 猜想")[
 任给 $epsilon>0$，存在一个只依赖于 $epsilon$ 的常数 $K_epsilon$，使所有满足 $a+b=c$ 且 $gcd(a,b)=1$ 的正整数三元组都满足
 $ c <= K_epsilon r(a b c)^(1+epsilon). $
]

为什么要求互素？若把 $1+1=2$ 两边同乘 $2^m$，三个数的乘积仍只有素因子 2，右端便不可能控制 $c$。有了 $gcd(a,b)=1$，由 $c=a+b$ 还可知三数两两互素。

文献 [17] 第 1 节追溯到 Masser 和 Oesterlé 在 1985 年的讨论。他们关心的一个问题，正是怎样比较把每个素因子只算一次和按重数计算的结果。

再看开头的例子。此时 $r(a b c)=30$。即使 $epsilon=1/3$，$128^3=2097152>30^4=810000$，取 $K_epsilon=1$ 仍然不够。这一个例子能迫使我们抬高常数，却没有否定猜想。

#sec("24.2",[能把指数降到 1 吗])

只需找到一列例子，使 $c/(r(a b c))$ 越来越大。让 $c$ 是 3 的幂，$a=1$，我们就只需想办法让 $b=c-1$ 中同一个素因子反复出现。试着不断把 $c$ 平方，观察下表最后一列。

#tab3(3,[$m$],[$3^m-1$],[$v_2 (3^m-1)$],
[2],[8],[3],[4],[80],[4],[8],[6560],[5])
#figcap("表 24-1")[指数翻一倍，因子 2 至少多一个。]

这是因为 $3^(2m)-1=(3^m-1)(3^m+1)$，后一个因子总是偶数。从 $m=2$ 开始，归纳得 $2^(j+2) ∣ 3^(2^j)-1$，其中 $j>=1$。现在取 $c=3^(2^j)$。$r(c-1)$ 只保留一个 2，至少抹去了 $j+1$ 个 2。于是

$ r(a b c)<=3 (c-1)/2^(j+1), quad c/(r(a b c))>2^(j+1)/3. $

因此任何固定常数都不够。猜想里任意小的 $epsilon$ 都不能直接换成零。

#sub[只差一点，能推出什么]

设 $x^n+y^n=z^n$，$x,y,z$ 是两两互素的正整数。若接受猜想，哪怕只用 $epsilon=1$，也有

$ z^n <= K_1 r(x y z)^2<= K_1 (x y z)^2<K_1 z^6. $

若 $n>=7$，便有 $z<=z^(n-6)<K_1$。又 $z>=2$，所以 $n$ 也有上界。这样就把所有 $n>=7$ 的可能解限制在一个有限集合内。至于集合是否为空，这段推导并未回答。

#sec("24.3",[反设究竟给了多少个例子])

文献 [17] 给出两条论证。一条从许多组数出发，用算术张量几何排除它们同时存在，得到经典形式。另一条借助文献 [23] 的结果，给出明确的数值界。我们重点看第一条，因为这里可以清楚地看见，共享一个号码的代价为什么会影响整数加法问题。

为避免与几何泛函 $H$ 混淆，把整数的对数高度记作 $h$。设

$ h=ln c, quad R=ln r(a b c), quad eta=epsilon/(1+epsilon). $

若某个 $epsilon>0$ 找不到合适的 $K_epsilon$，那么 $h-(1+epsilon)R$ 没有上界。尤其可以找到任意高的三元组，使

$ R<=(1-eta)h. $

满足这个弱不等式的三元组叫作本章的*例外三元组*。它只表示 $c>=r(a b c)^(1+epsilon)$。一个这样的三元组并没有推翻猜想。

#sub[为什么把反设稍微放弱]

后面要用好几次近似。若只知 $R<h$，两者可能相差极少。现在却至少差 $eta h$，能够预先留出一部分来容纳误差。

反设还让我们能挑出任意指定长度 $N$ 的一列例外三元组，使 $h_1$ 超过给定下限，以后每一步都满足 $h_(i+1)>=Lambda h_i$。这里 $Lambda>1$ 可以先取得很大。因为每选好一项，下一项所需的高度仍只是某个有限数。

文献 [17] 命题 4.1 要排除的正是这种长列。下面先暂时只用其中一项，找出不等式里可以利用的那一部分差额。

#sec("24.4",[假如能造出一个整数])

调换 $a,b$ 的次序，使 $a<=b$。上页的不等式说 $r(a b c)$ 太小。把每个素因子第一次以外的出现次数都保留下来，得到的数 $(a b c)/(r(a b c))$ 就会很大。假如它整除一个很小的非零整数，我们就会得到矛盾。

“小”到什么程度够用？在 $3+125=128$ 里，去掉每种素因子一次，剩下 $5^2 dot 2^6=1600$。假如非零整数 $D$ 同时是 25 和 64 的倍数，就不可能还满足 $abs(D)<=3 dot 128=384$。试着把这件事写成一般形式。

设 $T$ 是正偶数。我们希望找到同一个非零整数 $D$，满足

$ (x/(r(x)))^(T/2) ∣ D quad (x=a,b,c), quad abs(D)<=(a c)^(T/2). $

三个除数两两互素，因而它们的积也整除 $D$。由此

$ ((a b c)/(r(a b c)))^(T/2)<=abs(D)<=(a c)^(T/2). $

消去共同因子，得到 $b<=r(a b c)$。再用 $b>=c/2$ 和 $r(a b c)<=c^(1-eta)$，推出 $c^eta<=2$。这已经排除了所有足够大的例外。特意在右边允许多出 $a^(T/2)$，是因为它能被左边的同一因子约去。

可惜这里只列出了愿望。没有理由相信存在这样的 $D$。实际构造能做到的事要弱得多。它分别给出三个矩阵，其中一个在通常的绝对值下较小，另一些在某些素数处可被很高的幂整除。

#sec("24.5",[每处挑一个最小的，为什么不行])

先把矩阵缩成一个数。只用 2 和 3 两个数，在每一处选绝对值较小的一个。看表中最后一列由谁提供。

#tab3(4,[绝对值],[$2$],[$3$],[较小值],
[通常绝对值],[2],[3],[2],
[2 进绝对值],[$1/2$],[1],[$1/2$],
[3 进绝对值],[1],[$1/3$],[$1/3$])
#figcap("表 24-2")[其余素数处两列都是 1。两列各自的乘积为 1，最后一列的乘积为 $1/3$。]

乘积公式管的是同一个非零数。每一行另挑一个数，乘积小于 1 完全可能。因此还得说明，作为备选的几个矩阵之间有怎样的联系。

文献 [17] 第 3、4 节为第 $i$ 个三元组造三个整数矩阵 $S_(i,1),S_(i,2),S_(i,3)$，称为探测矩阵。用 $norm(S)_v$ 表示各项在 $v$ 处的绝对值的最大值。对于选出的三元组，原文得到形如

$ 1/T sum_v min_(1<=j<=3) ln norm(S_(i,j))_v <= -eta h_i/4 $

的估计。这里 $v$ 遍历通常绝对值和所有素数，$T$ 为构造中选取的正整数。若真有上页的整数，除以 $T$ 后会得到的上界是

$ (R-ln b)/2 <= -eta h_i/2+(ln 2)/2. $

现在容许损失一部分余量。困难正是表 24-2 中暴露的问题。三个矩阵要有额外的关系，才可能由各处最小值推出矛盾。

#fresh()
#sub[让矩阵的差消失，同时保住一项]

设三个矩阵分别为 $S_1,S_2,S_3$。如果有一个线性映射 $G$ 满足 $G S_1=G S_2=G S_3$，那么它在两个差 $S_1-S_2,S_1-S_3$ 上都给出零。这样的映射很好找，取零映射就行。为了还能从中读出信息，我们希望至少在指定的一处得到单位矩阵。

看一个只有一列的例子。取

$ S_1=vec(1,2), quad S_2=vec(1,5), quad S_3=vec(1,7). $

两个差都沿第二坐标方向。取第一坐标的映射 $G=mat(1,0)$ 就使 $G S_1=1$，同时消去两个差。如果再把 $S_3$ 换成 $vec(2,7)$，两个差线性无关，要求它们都被消去就只能取零映射。能否保住一项，得靠构造保证。

文献 [17] 要求强得多。它把每组三元组的素因子按指数分类，把各组的乘积写成若干位数字，得到整数坐标 $z_i$。选定一个目标 $i_*$，在适当的大素数 $p$ 下构造同一个多项式矩阵 $G$，要求在各自的点 $z_i$ 上

$ G S_(i,1) ≡ G S_(i,2) ≡ G S_(i,3), quad G S_(i_*,1) ≡ I. $

这里的相等还要求指定范围内的展开系数相同。原文用维特向量记录模素数幂的数字，给第 $j$ 个增量的权重是 $p^j$，按总权重截断展开。矩阵先固定，$G$ 可依 $p$ 和目标而变。

第 5～8 节把这种关系转成能在张量上施行的线性操作。实际操作有误差。先记住理想效果就够了，旧的差都消失，指定的一项留下。

#sub[把问题写成张量的分解]

设 $X$ 是放在若干点上的非零张量。在每个地方 $v$，从有限张分解式里选一张，写成 $X=E_v+Y_v$。稍后 $E_v$ 来自当地最小的探测矩阵，$Y_v$ 来自一个差。我们知道 $E_v$ 的对数范数加权和小，却只知道 $Y_v$ 的几何泛函值小。这两种“小”怎样放在一起比？

#sec("24.6",[各处选法不同，怎样得到同一个上界])

在文献 [17] 第 9 节所用的全虚数域 $K$ 上，有限处 $F_v$ 取最大项范数，无穷处取各项的欧氏范数。仍用 $n_v$ 表示局部次数除以 $[K:QQ]$。记 $w>0$ 为放置各点的凸包半周长，$ln^+ x=max(ln x,0)$，并约定 $ln^+ 0=0$。

#result("逐处选择　文献 [17] 命题 9.3")[
 若每个 $E_v$ 非零，存在 $sigma>0$ 和 $q>(2 ln 2)/sigma$ 使
 $ sum_v n_v ln F_v (E_v)<=-sigma q, $
 且 $E_v,Y_v$ 各自的 $sum_v n_v ln^+ F_v$ 都不超过 $10q$，则令 $alpha=sigma/(2(sigma+20))$，有
 $ H(X)<=max_v H(Y_v)+w ln(3/(2^alpha-1)). $
]

注意右边多出的常数与分解式的张数无关。

对零张量约定 $H(0)=-infinity$。
#sub[第一步　两部分不能同时小到什么程度]

用文献 [3] 定理 A.1 在文献 [17] 定理 9.1 中的形式。任给尺度 $theta>0$，有局部泛函 $P_v$ 满足

$ P_v (D)<=H(D)+theta ln F_v (D), quad
 sum_v n_v (bb(E) P_v (X)-H(X))>=0. $

这里 $D$ 可换成任一非零张量。取一个有限集合 $Sigma$，包括所有无穷处和 $X$ 有分母的各处。假设可以对任意大的 $k$，在 $Sigma$ 中每一处都写出

$ X^(tensor k)=D_v+Z_v, quad ln F_v (D_v)<=k a_v, $
$ H(Z_v)<=k(H(X)-delta), quad sum_(v in Sigma) n_v a_v<0, $

其中 $a_v$ 和 $delta>0$ 不随 $k$ 变。先由 $D_v=X^(tensor k)-Z_v$ 和两项和的上界得 $H(D_v)<=k H(X)+w ln 2$。再用三角不等式，令 $b_v=max(ln F_v (X),a_v)$，有 $ln F_v (Z_v)<=k b_v+ln 2$。

#fresh()
现在选 $theta$。因为只有有限多处，可让每处都有 $theta(b_v-a_v)<delta/2$。把两组估计分别代入上方第一式，得到

$ P_v (D_v)<=k(H(X)+theta a_v)+O(1), $
$ P_v (Z_v)<=k(H(X)+theta a_v-delta/2)+O(1). $

局部两项和的代价比两者的最大值至多多一个常数。除以 $k$ 并令 $k$ 趋于无穷，得 $P_v (X)<=H(X)+theta a_v$。集合外由整性有 $P_v (X)<=H(X)$。取期望并加权相加，得到 $0<=theta sum_(v in Sigma)n_v a_v<0$，矛盾。这就是引理 9.2 的核心。

#sub[第二步　按 $Y_v$ 出现的次数分组]

展开 $(E_v+Y_v)^(tensor k)$。把 $Y_v$ 至多出现 $alpha k$ 次的项加成 $D_v$，其余项加成 $Z_v$。让 $Sigma$ 包含所有备选非零张量范数异于 1 的地方。就第一组而言，每一项至少有 $(1-alpha)k$ 个因子是 $E_v$。给其余因子都用两种正对数中的较大者作上界，便可取

$ a_v=(1-alpha) ln F_v (E_v) + alpha b'_v + d_v, $

其中 $b'_v=max(ln^+ F_v (E_v),ln^+ F_v (Y_v))$。有限处用强三角不等式，$d_v=0$。无穷处至多有 $2^k$ 项相加，$d_v=ln 2$。于是

$ sum n_v a_v<=-(1-alpha)sigma q+20alpha q+ln 2
  =-sigma q/2+ln 2<0. $

这就解释了 $alpha$ 的选择。再令 $u=exp((max_v H(Y_v)-H(X))/w)$。由直和折回普通和的估计，$exp(H(E_v)/w)$ 至多为 $exp(H(X)/w)$ 的 $1+u$ 倍。按 $Y_v$ 的个数 $j$ 分组，得到

$ exp((H(Z_v)-k H(X))/w)
 <= sum_(j>alpha k) binom(k,j) (1+u)^(k-j) u^j. $

这里出现一个常用的放大办法。每项乘 $2^(j-alpha k)>=1$，再把其余 $j$ 也补上，右端就至多为 $((1+3u)/2^alpha)^k$。若括号小于 1，取 $delta=w ln(2^alpha/(1+3u))>0$，与第一步矛盾。故 $u>=(2^alpha-1)/3$。取对数并移项，命题得证。

#sec("24.7",[为什么需要四个点])

要把上界用出矛盾，得另找一个下界。设有一个号码 $k$，可取 $1,dots,m$。若起初只有一点知道它，后来四点都知道了它，这条共同的号码值多少？若为了做测试，已经让两个点共享了另一个号码，又花掉多少？

下图中，$L,M$ 放置辅助矩阵的列、行下标。$A,T$ 各有这些下标的部分信息，供输入和读出使用。只有 $M$ 还拿到 $k$。先看底边，再沿上方三条边从 $A$ 走到 $T$。

#sketch(306,109,
  ((21,80,280,80,warm),(21,80,92,29),(92,29,149,29),(149,29,280,80),(92,29,92,80),(149,29,149,80)),
  ((21,80),(92,29,sea),(149,29,sea),(280,80)),
  ((4,75,[$A$]),(285,75,[$T$]),(67,8,[$L$　列]),(138,8,[$M$　行、$k$]),
   (53,88,[$1$]),(117,88,[$ell$]),(208,88,[$G$]),(98,48,[$t$]),(159,48,[$t$])))
#figcap("图 24-1")[底边长 $s=1+ell+G$。为看清两点的高度，示意图放大了 $t$。]

把四点的凸包半周长记为 $w$。四点共同号码值 $w ln m$，而连接 $A,T$ 的测试号码只需 $s ln m$。两者的系数相差

$ e=w-s=(abs(A L)-1+abs(M T)-G)/2>0. $

若四点都挤在同一直线上，差额就没有了。这是我们让 $L,M$ 略微升高的第一个理由。可是测试成功时，号码只出现在 $A,M,T$。还得把它复制给 $L$。复制会不会用完整个差额？

#fresh()
#sub[把 $L$ 靠近 $M$，能省下多少]

若从 $M$ 直接另送一份号码给 $L$，按普通线段计算，代价为 $ell ln m$。不过 $A$ 也有同一个号码。利用这一点，文献 [17] 第 10 节的复制估计把代价的系数降到了

$ d=abs(A L)+ell-abs(A M). $

这是从 $A$ 经 $L$ 到 $M$ 比直达多走的路。该估计依赖泛函对位置的凸性，下面只验证它确实够小。

取 $ell=1/100$，$G>=1$，$0<t<=1$。把
$ f(u)=sqrt(u^2+t^2)-u=t^2/(sqrt(u^2+t^2)+u) $
看成横向距离为 $u$ 时斜边多出的长度。于是

$ e=(f(1)+f(G))/2>=t^2/6, quad d=f(1)-f(1+ell). $

第一式只用 $sqrt(1+t^2)+1<3$。估计第二式时，分别放大两个 $f$ 会丢掉它们非常接近这一事实。改用中值定理。对 $u>=1$ 有

$ -f'(u)=1-u/sqrt(u^2+t^2)
   =t^2/(sqrt(u^2+t^2)(sqrt(u^2+t^2)+u))<=t^2/2. $

故 $d<=ell t^2/2<=0.03e<e/10$。复制后仍有至少 $0.9e ln m$ 的差额。比如 $t=0.1,G=2$ 时，$e$ 约为 $0.00374$，而 $d$ 约为 $0.000049$。

这是一次试算。原稿还要顾及下标信息和误差，故 $G$ 随这些信息的大小而定，$t$ 也得另选。这里证明的比值对任意足够小的正 $t$ 都适用。

#sec("24.8",[把一项放进许多可能的位置])

回到那一长列三元组。用 $W_i$ 代表第 $i$ 组所配的辅助张量，含有传送数据的矩阵和两端要用的部分下标信息。先取

$ W_i tensor (S_(i,1)-S_(i,j)), quad j=2,3. $

只在 $M$ 处记录所选的 $(i,j)$，把前 $r$ 组这样拼成的张量记为 $U_r$。在 $M$ 去掉最后一组即可得到 $U_(r-1)$，故 $H(U_r)$ 不减。因为别处没有组号，不能直接套用各点都有组号时的直和公式。

#sub[选定目标]

原稿引理 11.1 的关键用途是控制从 $H(U_1)$ 到 $H(U_N)$ 的总增量。固定辅助参数后，上界 $D$ 不随组数 $N$ 增大。因此总有一个 $i_*$ 满足

$ H(U_(i_*))-H(U_(i_*-1))<=D/(N-1). $

这就是第 24.3 节需要很多组三元组的一个原因。先指定后面要取的最大幂次 $m_*$，让 $N$ 够大，上式右边就不超过 $1/m_*$。记新增前后的张量为 $U,U'$，把目标组的第一个探测矩阵单独拿来，记作

$ C=W_(i_*) tensor S_(i_*,1). $

用 $m-1$ 份 $U$ 和一份 $C$ 作张量积，让 $C$ 的位置 $k$ 跑遍 $1,dots,m$。把这些项合起来，只给 $M$ 加一个下标记下 $k$。所得张量记为 $X_m$。注意 $U'$ 增加的是两个差，未必能直接从它读出 $C$。这正是要用逐处选择命题的地方。

下表每一行是一个张量积。把 $C$ 换成当地最小的探测矩阵连同 $W_(i_*)$，记为 $C_v$。用 $D_v=C-C_v$ 表示差。沿表中每一行读，就把 $X_3$ 分解成 $E_v+Y_v$。为便于比较，表中略去张量积号。

#fresh()
#sub[一次投影，取出所有位置]

#tab3(4,[$M$ 的标号],[$X_3$],[$E_v$],[$Y_v$],
[$1$],[$C U U$],[$C_v U U$],[$D_v U U$],
[$2$],[$U C U$],[$U C_v U$],[$U D_v U$],
[$3$],[$U U C$],[$U U C_v$],[$U U D_v$])
#figcap("表 24-3")[最后一列永远只含一个新差。若 $C=C_v$，最后一列全为零。]

看最后一列。非零的 $D_v$ 是 $U'$ 中刚加入的一块。拿三份 $U'$ 作张量积，仅在 $M$ 处查看三个组号，挑出含这块恰好一次、其余两块都来自 $U$ 的组合。把新块的位置写成 1、2 或 3，就一次得到了整列。其余三点不用知道这个位置。

对一般的 $m<=m_*$，同一个投影办法给出

$ H(Y_v)<=m H(U')<=m H(U)+m/m_*<=m H(U)+1. $

而 $E_v$ 中用的是当地最小的探测矩阵。由于各行在 $M$ 处不重叠，其最大项范数就是一个乘积。取对数后，除目标矩阵以外，还要加上 $W_(i_*)$ 和 $m-1$ 份 $U$ 的贡献。

现在知道为何要求高度相隔很远了。前面所有高度相加至多为 $h_(i_*)/(Lambda-1)$。先固定 $m_*$，再取足够大的 $Lambda$，即使把这些旧项算上 $m_*$ 次，也只用去目标组余量的一小部分。

#sub[上界究竟省在哪里]

还得把最大项范数换成第 24.6 节所用的范数。若有 $d'$ 个项，在无穷处有 $F_v (X)<=sqrt(d') norm(X)_v$，对数至多增加 $(ln d')/2$。文献 [17] 命题 11.2 逐一估计这一项、辅助矩阵的大小和各处的正对数和，核对逐处选择命题的条件。代入上页的不等式就有

$ H(X_m)<=m H(U)+L_c quad (1<=m<=m_*). $

其中 $L_c=1+w ln(3/(2^alpha-1))$，$alpha$ 由那里的余量确定。$L_c$ 不随位置数增加。若对表中每一行各自估计，最后再把 $m$ 行相加，上界会多出 $w ln m$。它比第 24.7 节能争取到的 $e ln m$ 还大。那样就得不到矛盾。

#sec("24.9",[怎样试出号码，怎样合并误差])

让 $A,T$ 共享一个试探号码 $j$，独立于 $M$ 所有的 $k$。只在第 $j$ 个因子上施行第 24.5 节所说的读出操作。先忽略误差。固定 $j=2$，对照表 24-3 中 $X_3$ 的第二个因子。

#tab3(4,[$k$],[第 2 个因子],[读出后],[整行],
[1],[$U$],[零],[消失],
[2],[$C$],[保留相应坐标],[保留],
[3],[$U$],[零],[消失])
#figcap("表 24-4")[读出操作消去所有旧差。只剩下 $k=j$ 的一行。]

让 $j$ 也跑遍所有位置。幸存的各项在 $A,M,T$ 恰好都有相同的号码。此时才能复制给 $L$，使用四点直和的公式。

读出操作在模 $p$ 的域上进行。由文献 [17] 命题 9.4，固定这一批张量，沿选出的素数令 $p$ 趋于无穷，可用剩余域上的泛函 $H_p$ 逼近它们的 $H$ 值。

对每一对 $(j,k)$，实际读出与理想读出都可能有差别。若把误差分成 $m^2$ 份来估计，光求和就可能多花 $2w ln m$。能不能像刚才那样把许多项合在一起？

仍固定 $j=2$，这次取 $m=4$。看 $k$ 不等于 2 的三行。每行都删掉接受测试的第二个因子，观察余下部分。

#tab3(4,[$k$],[原来的一行],[取出],[余下],
[1],[$C U U U$],[$U$],[$C U U$],
[3],[$U U C U$],[$U$],[$U C U$],
[4],[$U U U C$],[$U$],[$U U C$])
#figcap("表 24-5")[余下的三行正好组成 $X_3$，只需把编号 $1,3,4$ 改成 $1,2,3$。]

所以每个 $j$ 只需要算两项。匹配时，$m-1$ 份 $U$ 乘以读 $C$ 的误差。失配时，$X_(m-1)$ 乘以读 $U$ 的误差。上一页的上界也适用于 $m-1$，现在正好用上！

所有误差只分 $2m$ 组。代价变成 $w ln(2m)$，扣去试探号码原有的 $s ln m$ 后，只余 $e ln m+w ln 2$。其中仍有随 $m$ 增长的项，必须再靠误差本身的秩估计消掉。

#fresh()
#sub[核对最后的矛盾]

文献 [17] 第 12 节分别控制同一个误差张量的两种展平秩。以下引用其估计，看看它们需要有多强。原文用 $n$ 条通道、参数 $B$，取 $m=m_*=ceil(exp(100n B))$，所以

$ 100n B<=ln m<=100n B+ln 2. $

用 $Z$ 记三种估计中共同的部分，包含旧的 $m-1$ 份张量、一次理想读出的基准值和测试费 $s ln m$。记实际输出为 $Y$，理想输出为 $Y_*$。为便于看清系数，以下各式先略去趋于零的项。

实际输出用上界 $H(X_m)<=m H(U)+L_c$，并计入辅助输入的开销后得到
$ H_p (Y)<=Z+L_c+n D, $
其中 $D=abs(M T)+s ln C_"dim"$ 由辅助空间的维数比上界 $C_"dim">=1$ 等决定。理想输出则可用直和，扣去复制费和单次读出的损失，得到

$ H_p (Y_*)>=Z+0.9e ln m-5e n B>=Z+85e n B. $

对误差，上页的分组加上秩估计给出

$ H_p (Y-Y_*)<=Z+L_c-c_0 n B+e ln m+w ln 2. $

现在看 $t$ 要多小。先有 $c_0>0$，再让 $100e<=c_0$，就把最后一式中增长的部分抵消了。由 $Y_*=Y-(Y-Y_*)$ 再花 $w ln 2$。比较上下界，除以 $n>=1$，让 $p$ 趋于无穷消去略写的项，得

$ 85e B<=L_c+D+(2w+e)ln 2. $

这些常数和正数 $e$ 都先于 $B$ 固定。选 $B$ 足够大即得矛盾。这就是原文命题 8.2 排除所需数据的最后一步。

#sec("24.10",[知道只有有限多个，知道它们在哪里吗])

回到第 24.3 节。若乘数 $K_epsilon$ 不存在，就能任意挑选相隔很远的例外三元组。文献 [17] 第 3～8 节会把足够长的这样一列变成上页刚排除的数据。接受原文所用的各项构造和估计，就得到经典形式的 abc 不等式。

原文定理 D 还估计了有多少个区间

$ [2^(2^j),2^(2^(j+1))) quad (j=0,1,2,dots) $

含有例外三元组的 $c$。即便知道只有一个区间含有例外，也未必知道它是第几个。不能据此写出最末一个例外的位置。

#sub[另一条论证给了什么]

在射影直线上取点 $[a:c]$。模 $p$ 约化后，它落在 $0,1,infinity$，分别等价于 $p$ 整除 $a,c-a,c$。三种情形互斥。每个碰到标记点的素数只计一次 $ln p$，相加正是 $ln r(a b c)$。这个点的通常对数高度则是 $ln c$。

因此能在有三个标记点的直线上比较这两个量，就能估计 $c$。文献 [17] 第 13 节引用文献 [23] 附录 A 定理 A.1。令 $T_0 (u)=u$，$T_(j+1) (u)=2^(T_j (u))$，文献 [17] 定理 A 给出的界为

$ c<=max{T_6 (10^15 (1+ceil(1/epsilon))), r(a b c)^(1+epsilon)}. $

超过这个门槛，常数就可取 1。这里的“明确”是指能用有限次运算写出界限。即使能写出这六层指数，逐个枚举也不可行。两条论证回答的问题有区别，也需要分别核验。

#fresh()
#sub[本章结论与证明范围]
#scope("书内证明","c24",[指数 1 的反例与条件推论])[构造使 $c/(r(a b c))$ 无界的数列。由 abc 不等式推出高次幂方程解的有限性。]
#scope("书内证明","s24.6",[逐处选择与四点几何])[从文献 [17] 定理 9.1 及泛函规则推出引理 9.2 和命题 9.3 的估计。引用复制界，验证所需几何差额。]
#scope("证明思路","s24.8",[同一位置的上界与下界])[说明一次投影、误差分组和最终矛盾。维特坐标构造、传送矩阵、剩余域近似和两种秩估计依赖原文第 3～12 节。]
#scope("前沿待核","s24.10",[abc 猜想与有效界])[文献 [17] 的定理 A、D 及文献 [23] 的数值估计均为研究稿中的主张。本章没有独立验证所依赖的全部论证。]

#scope("引用","s24.7",[复制一个已共享的下标])[文献 [17] 第 10 节从位置的联合凸性推出复制界。命题 9.4 使这些规则可在原文指定的剩余域上以趋于零的误差使用。]

#sub[自己动笔　·　基础计算]
#drill(24,1,false)[在 $1+80=81$ 中分别算出 $r(a b c)$ 和 $Q(a b c)$。当 $epsilon=1/4$ 时，这一组是否例外？]
#drill(24,2,false)[取 $ell=1/100,G=2,t=0.1$。用有理化后的 $f$ 核对 $e,d$ 的近似值，并解释若直接按 $ell$ 付费会怎样。]
#fresh()
#sub[概念辨析]
#drill(24,3,false)[已知任给 $epsilon>0$ 都可选取 $K_epsilon$，能否对固定的三元组直接令 $epsilon$ 趋于零，得到对所有三元组都有效的有限常数？]

#drill(24,4,false)[在表 24-3 中，若把 $k$ 同时写到四个点，为什么不能照用原来的投影论证？指出还缺少哪种信息。]
#sub[方法选择]
#drill(24,5,false)[第 24.2 节取 $epsilon=1$。若只想说明所有 $n>=4$ 的两两互素正整数解构成有限集，怎样换一个固定的 $epsilon$？]
#drill(24,6,false)[把表 24-5 改成 $m=5,j=4$。删去被测因子后，怎样把失配的四行合起来？此时总共要估计多少组误差？]

#sub[独立证明]
#drill(24,7,false)[设所有例外三元组里找不出 $M$ 组，使得 $h_1>=h_0>0$ 且相邻高度比都至少为 $Lambda>1$。选整数 $j_0>=0,L>=1$，使 $2^(j_0) ln 2>=h_0$，$2^(L-1)>=Lambda$。证明第 24.10 节含例外值的区间至多有 $j_0+L(M-1)$ 个。]
#drill(24,8,false)[接受文献 [17] 定理 A。要找最小的 $K_epsilon$，只枚举原门槛以下的三元组还缺一步。因为 $(1,1,2)$ 给出的比值只有 $2^(-epsilon)$，门槛以上只知比值不超过 1。改用 $epsilon/2$ 的门槛，证明当 $c$ 还超过 $2^(2+epsilon)$ 时，比值严格小于 $2^(-epsilon)$。说明 $epsilon$ 为正有理数时怎样准确比较有限批比值。]
#go(24)

#start(25,[三角形与 p 进对数])

把 $2,3,6,9$ 分别取对数，排成一张表。先用熟悉的自然对数，暂记 $a=ln 2,b=ln 3$。利用乘法公式，
$ mat(ln 2,ln 3; ln 6,ln 9)=mat(a,b;a+b,2b). $
行列式为 $2a b-b(a+b)=b(a-b)$。我们知道 $b>0$，又知道 $2<3$，所以行列式不为零。

现在把自然对数换成第十四章介绍的 $p$ 进距离下的对数。乘法公式仍然成立，可是比较 $2$ 和 $3$ 的大小已经帮不上忙了。要是恰有两个因子中的一个变成零，矩阵的秩就会下降。

#sub[更难办的一张表]
再把第二行的 $6,9$ 换成 $3,4$。用同样的简记法，行列式变为
$ det mat(a,b;b,2a)=2a^2-b^2. $
这回即使知道 $a,b$ 都不为零，且谁也不是谁的有理数倍，够用吗？试代 $a=1,b=sqrt(2)$ 就知道了。

数论里有两个著名的猜想，问的都是换过对数以后，一张特定的表究竟有多大的秩。文献 [18] 先研究一个更强的问题，能不能排除对数之间所有意外的多项式关系？为此，作者要估计在三角形的三个顶点共享号码的代价。

#sec("25.2",[这里的下标 5 代表什么])

在高中，$log_5 5=1$。本章以后用 $L_p$ 表示 *$p$ 进对数*，以免和通常的底数混淆。它把乘积化为和，约定 $L_p (p)=0$。这两条规定还不能确定它。靠近 $1$ 时，用级数
$ L_p (1+x)=x-x^2/2+x^3/3-x^4/4+… , quad abs(x)_p<1. $
这里的“靠近”要用 $p$ 进距离来量。例如 $6-1=5$，所以 $abs(6-1)_5=1/5$，可以把 $x=5$ 代进去。

要知道 $L_(5)(6)$ 是否为零，先算到模 $125$。第 $k$ 项含因子 $5$ 的次数为 $k-v_(5)(k)$。即使分母里有 $5$，它也至多扣掉 $log_5 k$ 次（此处 $log_5$ 仍指通常的对数），所以各项确实趋于零。为什么各项趋于零就够了？因为两个部分和之差是中间若干项的和，它的 $5$ 进绝对值不超过这些项的 $5$ 进绝对值的最大者。后面的部分和因而彼此任意靠近，完备性就保证了收敛。

当 $k=3,4$ 时次数至少是 $3$。当 $k≥5$ 时，$5^(k-3)≥k$（从 $k=5$ 起归纳），故次数仍至少是 $3$。于是
$ L_(5)(6) ≡ 5-25/2 ≡ 55 quad ("模 " 125). $
可以把最后一步乘以 $2$ 验算，$10-25=-15$ 与 $110$ 相差 $125$。余数非零就足够了。

#note[给定任意非零有理数，先去掉它所含的 $5$ 的幂，余下的数 $u$ 满足 $u^4≡1$（模 $5$）。据此可用 $L_5 (u)=(L_5 (u^4))/4$ 计算。对一般代数数，采用 [18] 第 1 节规定的对数。]

#sec("25.3",[从一次关系到多项式关系])

回到开头的两张表，取 $a=L_(5)(2),b=L_(5)(3)$。先证明 $a,b$ 在有理数域上线性无关。若有关系，清分母后得到
$ m a+n b=0 quad ⇒ quad L_(5)(2^m 3^n)=0, quad m,n in ZZ. $
令 $u=2^m 3^n$。上页的算法让我们考察 $x=u^4-1$。若 $x≠0$，记 $r=v_(5)(x)≥1$。级数首项的赋值为 $r$，第 $k≥2$ 项的赋值为
$ k r-v_(5)(k) ≥ r+1, $
因为 $5^(k-1)>k$，所以 $v_(5)(k)≤k-2$。其余各项的和的 $5$ 进绝对值至多为 $5^(-r-1)$，比首项的 $5^(-r)$ 小，首项不可能被抵消。故 $u^4=1$，再由素因数分解得 $m=n=0$。

于是 $b≠0$ 且 $a-b≠0$，第一张表的秩仍为 $2$。第二张表还需要排除二次关系。若一组数代入任何非零的有理系数多项式都得不到零，就说它们在 $QQ$ 上*代数无关*。

#note[*研究稿 [18] 定理 1.1 的主张*　把非零代数数 $α_1,…,α_s$ 按同一个嵌入放到 $CC_p$ 中。若 $L_p (α_j)$ 在 $QQ$ 上线性无关，则它们在代数数域 $overline(QQ)$ 上代数无关。这称为弱 $p$ 进 Schanuel 猜想的对数形式。]

$CC_p$ 是给 $QQ_p$ 添入所有代数根再取完备化得到的域。若采用这项主张，取多项式 $2X^2-Y^2$ 就解决了第二张表的问题。以下先看证明这项主张时，张量在哪里派上用场。

#sec("25.4",[少写一份记录，究竟省了多少])

设输入是一个只有两种取值的号码 $j$，输出要和输入一致。在中途再记一次 $j$，会增加多少代价？看图时，先找出每幅图里能读到 $j$ 的地点，再围出它们的凸包。图中相邻顶点间距离都取 $1$。
#v(15pt)

#sketch(286,99,
 ((20,66,110,66),(176,66,266,66),(176,66,221, -12,warm),(221, -12,266,66,warm)),
 ((20,66),(110,66),(176,66),(266,66),(221,-12)),
 ((8,75,[输入]),(100,75,[输出]),(164,75,[输入]),(254,75,[输出]),(229,-16,[记录]),(47,42,[$x_j y_j$]),(200,42,[$x_j z_j y_j$])))
#figcap("图 25-1")[同一号码在两地和三地共享。每幅图把 $j=0,1$ 对应的两个单项式相加，才得到相应的张量。]

按第四章的公式，左图的线段费用为 $1$，右图的半周长为 $3/2$。每略去一份中途记录就省 $1/2$。把它们换成 $n$ 个独立的二进制位，若有 $k$ 位直接从左传到右，其余照旧，费用从 $(3n)/2$ 变成
$ k+3/2(n-k)=(3n)/2-k/2. $

然而删掉记录就改变了任务！例如输入、记录、输出依次为 $0,1,0$ 时，目标格子必须为零。仅检查首尾相同会把这一格也算进来。真正要问的是，允许第十三章的两种误差以后，能否用省了许多费用的张量逼近原任务？
#sec("25.5",[两种误差都趋于零，够不够])

仍用等边三角形。把 $n$ 位合成一个取值数为 $2^n$ 的号码，三地各拿一份，所得目标记为 $Y$。全表共有 $D_Y=2^(3n)$ 格，非零格只有 $2^n$ 个。下面的估计要用哪一个数？

写 $Y=Z+G+L$。$Z$ 是所提方案，每格在 $2^(-b) ZZ$ 中。这里 $b≥0,q≥1$ 是整数。$G$ 每格被 $2^q$ 整除，$L$ 按通常的大小计。记
$ ε=norm(L)_F/norm(Y)_F, quad δ=log_(2)(1+3ε)+b/(b+q). $
由 [1] 定理 1.1，当 $δ<1$ 时，平面谱值 $P(Z)$ 满足
$ (1-δ)(w(Y)-P(Z)) ≤ δ "diam"(S) log_2 D_Y + Δ(S) log_2 3. $
这里 $S$ 是全部地点，直径为 $1$，半周长为 $3/2$。所以
$ (3n)/2-P(Z) ≤ (3n δ+3/2 log_2 3)/(1-δ). $

例如取 $n=100$，让 $δ=0.1$，代入右边约得 $35.97$。若有人声称节省了 $20$，这条估计还不能排除。把 $δ$ 降到 $0.01$，上界约为 $5.43$，便能排除这种声称。

若 $δ=1/sqrt(n)$，误差虽越来越小，上界却随 $sqrt(n)$ 增长，排除不了节省 $log_2 n$ 的方案。症结在于全表的格数要取对数再乘 $δ$。

反过来，若 $δ≤1/n$ 且 $n≥2$，右端至多为 $6+3 log_2 3$，不随 $n$ 增长。现在无论节省量增长得多慢，只要能趋于无穷，就会发生矛盾。注意这个结论适用于任何满足条件的 $Z$，并未假设它由删去记录得到。

#sec("25.6",[多项式关系怎样影响一串矩阵])

假设对数线性无关，却满足一条非零多项式关系。这条关系能把什么东西变小？先试一个比原文简单得多的插值问题。

在平面上取任意多个点 $(x_j,y_j)$，把每个点处的
$ 1, quad x, quad y, quad x^2, quad x y, quad y^2 $
排成一行。若所有点都满足 $y=x^2$，第三、四列就相同。原来要保留的六列至多只需五列。若 $y_j-x_j^2$ 仅仅被 $p^h$ 整除，两列在通常的大小下可能相差很远，在模 $p^h$ 的计算中却仍可合用一列。例如 $p=5,h=2$，取 $(2,29),(3,59)$。普通算术下 $29≠4,59≠9$，模 $25$ 却有 $29≡4,59≡9$。

#sub[原文需要哪两件事同时发生]
[18] 第 7、8 节用代数数构造一串矩阵。选定一个复嵌入后，乘积近似把一个二进制串原样送到终点，并在第 $j$ 站记录第 $j$ 位。为什么要费事把每一位写下来？如果只在终点核对，目标本来就只需付线段的钱。

另一方面，第 9 至 11 节把假设的多项式关系用于 $p$ 进插值。经过变量变换和精度估计，一些原本按不同号码进行的计算可以反复使用同一块矩阵，另加秩很小的修正。这正是下面要用的重复结构。

#note[上面的六列只示范了方程怎样减少独立数据。由一处的对数关系得到许多受约束的取值，还要构造特定的插值点并控制分母。这部分引用原文，不能把一个点满足方程当作所有点都满足。]

#sec("25.7",[为什么把三角形压得这样扁])

看两个输入号码分别对应的矩阵块。若两块都是 $B$，那么
$ mat(B,0;0,B)=I_2 tensor B. $
左因子原封不动地保留块号，右因子才参与运算。块号可以沿底边传递，参与记录的号码仍沿折线传递。图中把高度放大了，要比较的是两条路线的长度。

#sketch(284,88,
 ((16,62,268,62),(16,62,142,12,warm),(142,12,268,62,warm),(142,12,142,62,gray)),
 ((16,62),(142,12),(268,62),(108,25),(125,19)),
 ((5,70,[$(0,0)$]),(246,70,[$(1,0)$]),(153,0,[$(1/2,η)$]),(147,39,[$η$]),(96,68,[直接传递块号]),(39,6,[中途记录])))
#figcap("图 25-2")[原文的各记录点集中在左斜边靠近顶点的一小段上。顶点到两端的距离相等。]

两腰之和为 $sqrt(1+4η^2)$。在顶点记录一位的半周长比底边多
$ γ=(sqrt(1+4η^2)-1)/2=(2η^2)/(sqrt(1+4η^2)+1). $
若沿折线传递一位，路程比底边多 $2γ$。所以必须让足够多的号码走底边，才有希望省钱。高度越小，修正项涉及的横跨两条路线的距离也越短，代价是 $γ$ 随之减小。[18] 第 5 节取 $η=U^(-20)$，其中 $U$ 是趋于无穷的尺度。分母趋于 $2$，故 $γ$ 与 $U^(-40)$ 的比趋于 $1$。

#sec("25.8",[一次只省一点，怎样积少成多])

设输入有 $n$ 位，另有 $d_0$ 种只需在两端共享的辅助号码。简记单份目标为 $T$。由图中每位的三角形，[18] 第 5 节算得
$ w(T)=(1+γ)n+log_2 d_0+O(γ U^(-2)). $
最后一项计入记录点没有全放在顶点的影响。这里 $O(h)$ 表示绝对值不超过常数乘 $h$，常数与 $U$ 无关。

若走底边和折线的号码分别有 $C,R$ 种取值，暂时假定 $C R=2^n d_0$，忽略修正。按路线估计费用，得到
$ log_2 C+(1+2γ)log_2 R=n+log_2 d_0+2γ log_2 R. $
目标费用减去这项，主要部分是 $γ(n-2 log_2 R)$。这说明为什么要争取 $n-2 log_2 R≥1$。例如 $n=10,d_0=1$ 时，取 $C=R=32$ 一点也省不下。改取 $C=64,R=16$ 就能省 $2γ$。因此要尽量把重复块的编号分给 $C$。

#sub[把修正放回来]
[18] 引理 5.1、5.2 对定义 4.1 所规定的矩阵串证明，每份至少省 $γ/2$。原文还须给号码重新编号，并在每一步相加时就计入低秩修正。若把 $n$ 个和先乘开，可能产生 $2^n$ 项，合并的费用就足以抵消这点节省。

既然 $γ$ 只有 $U^(-40)$ 的量级，做固定份数就无济于事。原文选 $t=U^100$ 份。这样 $(t γ)/2$ 约为 $(U^60)/2$，即使最后合并与取整花去常数倍的 $U$，还会有趋于无穷的余额。
#sec("25.9",[为什么研究素数 p，最后却用到 2])

现在有一道难关。前面说的“近似照抄”是在复数中说的，“两列相同”却可能只在模某个素数幂时才成立。两张不同的表各有一项好性质，怎么用第 25.5 节的不等式？

第十五、十六章用过域迹。举个小例子，$a,b$ 为整数，把 $a+b sqrt(2)$ 和它的共轭相加得到 $2a$。想要这个和被 $8$ 整除，就要让 $a$ 是 $4$ 的倍数。只知道第一个实数非常小，完全保证不了这个条件。例如 $3-2 sqrt(2)$ 约为 $0.17$，迹却是 $6$。

[18] 第 6 节为矩阵乘积的张量幂选择乘数再取迹。乘数在各处须同时满足近似和整除条件。选定的复嵌入给出目标，其余需要保留的贡献用重复矩阵块的模型来表示，最后还要把参数舍入。这一步的具体结论是得到同一张表上的等式
$ Y=T^(tensor t)=G+Z+L, quad G_i in 2^q ZZ, quad Z_i in 2^(-b) ZZ, $
且 $ε=norm(L)_F/norm(Y)_F$ 和 $b/q$ 都比 $U$ 的任一固定负幂衰减得快。同时
$ t w(T)-P(Z) ≥ (t γ)/2-O(U). $

$p$ 是最初检验对数关系的素数，$2$ 是最后给有理数选用的分母和模数的底。上式要靠域迹、局部逼近和对舍入误差的估计才能得到。例如 [18] 中 $G$ 来自有整除保证的迹，$Z$ 是舍入后的近似，近似与舍入留下的差放进 $L$。单凭被 $5^h$ 整除，当然推不出被 $2^q$ 整除。

#sec("25.10",[相同的差额，两种相反的估计])

刚才从重复矩阵块得到的差额下界趋于无穷。现在忘掉矩阵怎样构造，只保留上页等式、两项精度和各地共享的号码。用第 25.5 节的估计来算同一个差额。

每一份里，输入、输出各有 $2^n d_0$ 种取值，各站写下的 $n$ 位合起来有 $2^n$ 种取值。所以
$ log_2 D_Y=t(3n+2 log_2 d_0)=O(U^101), $
最后一步用了原文的 $n+log_2 d_0≤U/2$。假如两种误差都只控制到 $1/U$，这里便过不了关。

由 $ln(1+x)≤x$（$x≥0$），有
$ δ≤(3ε)/(ln 2)+b/q. $
上页的精度允许我们只用下面这条较弱的保证，充分大的 $U$ 有 $ε,b/q≤U^(-102)$。于是 $δ log_2 D_Y=O(1/U)$。同时 $1-δ≥1/2$，图中的直径为 $1$，半周长 $1+γ≤2$。代回去就得到
$ t w(T)-P(Z)≤2(O(1/U)+2 log_2 3). $

#note[*矛盾出在哪里*　右端有固定上界，左端按上页至少以 $U^60$ 的量级增长。这就是 [18] 引理 5.3 与第 6 节末尾所用的矛盾。作者先用命题 4.2 排除复插值点分不开的障碍，再用命题 4.3 处理 $p$ 进关系。两次都靠这条费用上界。]

#sec("25.11",[换一种数，怎样保证秩不会算高])

下面采用 [18] 定理 1.1，看看它怎样用到本章开头的秩问题。先试一个危险的做法，把表中每个对数随意换成比较好算的数。例如
$ mat(a,b;2a,2b) quad "换成" quad mat(1,2;3,4). $
后一个行列式是 $-2$，前一个却恒等于零。我们把第二行等于第一行两倍的关系弄丢了。

换法应当保留所有有理线性关系。具体说，在原表各项张成的有理向量空间中选一组基 $λ_1,…,λ_s$，可从原来的代数数的对数中挑选。把各项写成这些基的有理线性组合，再把 $λ_j$ 换成待定数 $X_j$。例如
$ mat(a,b;a+b,2b) quad "给出" quad det mat(X,Y;X+Y,2Y)=Y(X-Y) $
（这里假定 $a,b$ 有理线性无关）。这回无论代入什么数，$a+b$ 那格都要照同一规则相加。

#sub[证明秩的下界只要找到一次成功的代入]
假设某次代入后，一个 $r$ 阶子式非零。这个子式作为 $X_1,…,X_s$ 的多项式就不恒为零。由定理 1.1，基中各数代数无关，所以在原来的 $λ_1,…,λ_s$ 处它也非零。原表的秩至少是 $r$。反过来，某次代入得到零说明不了什么，取 $X=Y=1$ 就知道了。

这就证明了 [18] 推论 2.3 中下面会用到的方向。若表中某格已经是几个对数的和，先在所有单个对数中选基，再相加即可。

#sec("25.12",[Leopoldt 猜想中的表])

数域 $F$ 的整数环里，倒数也在环里的数称为*单位*。例如 $1+sqrt(2)$ 的倒数为 $sqrt(2)-1$。单位的范数是 $±1$，因为它和它的倒数的范数都是整数。

设 $F$ 有 $r_1$ 个实嵌入、$r_2$ 对非实嵌入。引用狄利克雷单位定理，可取 $r=r_1+r_2-1$ 个基本单位 $u_j$，使实数表
$ B=(ln abs(σ(u_j)))_(σ,j) $
的秩为 $r$。每行对应一个嵌入，每列对应一个基本单位。固定代数数到 $CC_p$ 的嵌入后，把每格换成 $L_p (σ(u_j))$，得到 $A$。Leopoldt 猜想断言 $A$ 仍有秩 $r$。

#sub[能否把 A 换回 B]
要检查第 25.11 节的条件。若若干格有有理线性关系，清分母后，取相应单位的整数次幂的乘积 $v$，则 $L_p (v)=0$。[18] 引理 2.1 说，某个正整数次幂 $v^m=p^k$，其中 $k in ZZ$。左边仍是单位，右边只有 $k=0$ 才是单位。因此 $abs(v)=1$，取自然对数得到同一条线性关系。

于是 $B$ 中一个非零的 $r$ 阶子式，保证 $A$ 中相应子式也非零。$A$ 一共只有 $r$ 列，秩恰为 $r$。这给出了 [18] 定理 1.2 第一部分的嵌入矩阵表述。

以 $F=QQ(sqrt(2))$ 为例，$r_1=2,r_2=0$。单位 $1+sqrt(2)$ 在两个实嵌入下给出互为相反数的两个对数，且都不为零。换到 $p$ 进以后，两个对数仍相加得零，且由上面的单位论证都不为零，秩仍为 $1$。

上面的单位条件不能随意删掉，因为 $L_p (p)=0$，而 $ln p≠0$。

#sec("25.13",[Gross–Kuzmin 猜想中的表])

若允许分母含 $p$，环变成 $cal(O)_F [1 slash p]$，其中的单位称为 $p$ 单位。这时 $p$ 本身也成了单位。上页的换法出了问题。

先弄清新表的行。把 $F$ 的嵌入按诱导的 $p$ 进绝对值分组，组称为 $p$ 上方的*地方*，记作 $v$。设各组大小为 $d_v$，共有 $g$ 组，$sum_v d_v=N=[F:QQ]$。每个 $p$ 单位 $u$ 给出一列，第 $v$ 格为
$ ℓ_v (u)=sum_(σ "属" v) L_p (σ u). $
同组中各共轭的乘积称为局部范数，属于 $QQ_p$。因此每一格也可以先取局部范数再取对数，所得的值仍在 $QQ_p$ 中。全列之和是整体范数的对数。$p$ 单位的范数是 $±p^k$，故全列之和为零。猜想说所有这些列能张成整个坐标和为零的空间，即秩为 $g-1$。

#sub[先试两组，大小分别为 1 和 2]
若把对数换成赋值 $v_p$，数 $p$ 在三个嵌入下都取值 $1$，分组求和会给出 $(1,2)$。但 $p$ 对应的对数列等于零。可以先从每个数的三个赋值中减去它们的平均数。这样 $p$ 就给出零列了。

例如原来三个赋值为 $(3,0,0)$，减去均值 $1$ 后成为 $(2,-1,-1)$，按组求和得 $(2,-2)$。若能找到这样的列，它一个就能张成这条直线。下一页说明一般情形为什么也行。

#fresh()
#sub[减去平均数会不会多消去一个方向]

先验证换法。固定包含所用各共轭数的公共数域 $K$，对每个数 $a$，令
$ χ(a)=v_p (a)-(v_p (N_(K slash QQ) (a)))/[K:QQ]. $
第二项正是所有嵌入的赋值的平均数。$χ$ 把乘积化为和，且 $χ(p)=0$。因此若 $L_p (a)=0$，由引理 2.1，存在 $m>0$ 使 $a^m=p^k$，故 $m χ(a)=k χ(p)=0$。把 $a$ 换成整数次幂的乘积，便知换法保留了所有有理线性关系。

设未减均值前各组的和为 $x=(x_v)$，记 $d=(d_v)$。每组扣去 $d_v$ 份均值，合起来得到
$ x ↦ x-(sum_v x_v)d/N. $
结果的坐标和为零，并且原来坐标和已为零的向量原封不动。故这个映射的像恰好是所求的超平面。

最后需要足够多的 $x$。[18] 第 2 节用理想类群有限性，给每个地方 $w$ 找到一个 $p$ 单位，其主理想恰为对应素理想的某个正次幂。它只有在该组的赋值为正，别组为零。于是这些 $x$ 是各坐标向量的非零倍，张成整个空间。

减去均值后的列因而张成超平面。第 25.11 节给原表的秩下界 $g-1$，与上页上界吻合。$g=1$ 时全列之和已迫使唯一一格为零。这就是 [18] 定理 1.2 的第二部分。

#sub[本章结论与证明范围]
#scope("书内证明","s25.3",[25.2—25.5　两个对数与一项费用上界])[在给定的对数性质和 [1] 定理 1.1 下，证明了 $L_(5)(2),L_(5)(3)$ 在 $QQ$ 上线性无关，算出了等边三角形的误差预算。]
#scope("证明思路","s25.6",[25.6—25.10　从重复矩阵块得到矛盾])[展开了几何差额与精度的比较。矩阵的构造、低秩修正、迹与插值依赖 [18] 第 4 至 11 节。读原证还要补伽罗瓦理论、分圆域与局部域上的插值。]
#scope("前沿待核","s25.11",[25.11—25.13　两项秩结论])[采用 [18] 定理 1.1 和引理 2.1，另引单位定理与理想类群有限性，推导了定理 1.2 的两个秩公式。关键的对数代数无关性仍按研究稿处理。]

#sub[自己动笔　·　基础计算]
#drill(25,1,false)[用前两项求 $L_(5)(11)$ 模 $125$ 的余数。为何第三项以后不影响答案？]
#drill(25,2,false)[将图 25-2 中的 $η$ 取作 $3/8$。求 $γ$，再求沿折线传递一位比走底边多花多少。]

#sub[概念辨析]
#drill(25,3,false)[若 $L_(5)(2),L_(5)(3)$ 代数无关，是否能推出 $L_(5)(2),L_(5)(3),L_(5)(6)$ 代数无关？指出第 25.11 节中应当用几个未知数。]
#drill(25,4,false)[有三组嵌入，大小为 $1,1,2$。有人想把各组的和都减去这三个和的平均数。这能保证 $p$ 给出零列吗？]

#sub[方法选择]
#drill(25,5,false)[在第 25.5 节取 $b=n$，$ε≤n^(-2)$。从 $q=n,n^2,n^3$ 中选出最小的一项，使该节估计能给出与 $n$ 无关的差额上界（只考虑充分大的 $n$）。]
#drill(25,6,false)[取 $η=U^(-20)$。若只知道合并费用至多为 $C U$，其中 $C>0$ 未知，$t=U^41$ 够不够？最小的可用整数指数是多少？只考虑节省与合并费用的比较。]

#sub[独立证明]
#drill(25,7,false)[对第 25.13 节减去均值后的映射，证明它的核恰是 $d$ 张成的直线。只取前 $g-1$ 个坐标向量的像，够不够张成所求超平面？]
#drill(25,8,false)[设 $a,b$ 在 $QQ$ 上代数无关。用一次合适的代入证明下面的矩阵可逆，再解释为什么代入 $a=b=1$ 没有帮助。
$ mat(a,b,a+b; b,a,2b; 0,b,a). $]
#go(25)

#start(26,[从指数函数到代数独立性])

只凭 $e$ 和 $π$ 各自都是超越数这一点，能不能断定 $e+π$ 也是超越数？

先别急着把两个数加到小数点后几百位。把 $π$ 暂时换成 $1-e$，这个数也是超越数。否则从代数数 $1$ 减去代数数 $1-e$ 就得到代数数 $e$。可是 $e+(1-e)=1$。

假如 $e+π$ 是代数数，就有一个非零的整系数多项式 $f$ 使 $f(e+π)=0$。把两个数各用一个字母代替，得到
$ F(X,Y)=f(X+Y), quad F(e,π)=0. $
$F$ 会不会恰好是零多项式？令 $Y=0$ 就还原了 $f(X)$，所以不会。可见若要排除这种可能，一个充分条件是证明 $e,π$ 在 $QQ$ 上代数无关。

#sub[能把这两个数放进同一道题吗]
$e$ 是指数函数在 $1$ 处的值。$π$ 呢？想一想单位圆，逆时针走半圈就从 $1$ 走到了 $-1$。这使我们想到
$ exp(1)=e, quad exp(i π)=-1. $
这里 $i^2=-1$，并且 $exp(i t)=cos t+i sin t$。若对这个公式还不熟悉，可以先把 $exp(i t)$ 看成从正实轴出发转过 $t$ 弧度后单位圆上的点。

一个数出现在等号右边，另一个藏在左边的指数里。文献 [19] 把等号两边的数放在一起计数。我们先学会怎样数，再看为什么它的论证要用到第十七章的张量比较。

#sec("26.2",[一张表里有几个代数无关的数])

比较两种问法。已知 $x$ 是超越数，$x$ 和 $x^2$ 在 $QQ$ 上线性无关吗？若 $a x+b x^2=0$ 且 $a,b$ 为有理数，除以 $x$ 得 $a+b x=0$，故 $a=b=0$。若问代数无关，答案便不同，$Y-X^2$ 代入这两个数等于零。

若一个域 $K$ 包含 $QQ$，那么 $K$ 中能选出的代数无关的数的最大个数，称为它在 $QQ$ 上的*超越次数*，记为 $"trdeg"_QQ K$。本章只用有限生成的情形。$QQ(x_1,…,x_r)$ 指从有理数和列出的数出发，用有限次四则运算得到的域。

#note[*研究稿 [19] 定理 1.1 的主张　复 Schanuel 猜想*　任取复数 $z_1,…,z_m$，有
$ "trdeg"_QQ QQ(z_1,…,z_m,e^(z_1),…,e^(z_m)) ≥ rk_QQ (z_1,…,z_m). $
右边是在输入中最多能选多少个在 $QQ$ 上线性无关的数。]

例如输入 $1,2$，右边只有 $1$。左边的域是 $QQ(e,e^2)=QQ(e)$，超越次数也只有 $1$。把一个输入的整数倍也列进去，并没有让我们多得到一个代数无关的数。

再试 $x,x^2$。只要 $x$ 超越，刚才的计算就告诉我们右边为 $2$。左边的域可以写成 $QQ(x,e^x,e^(x^2))$。若采用这个不等式，就知道至少有一个指数函数值在 $QQ(x)$ 上不是代数的。否则两个都能由 $x$ 再添入代数根得到，超越次数仍只有 $1$。

若输入 $m$ 个有理线性无关的数，左边至少是 $m$。怎样利用它证明指定的 $m$ 个数代数无关？最好是能把整个域用这 $m$ 个数和少数代数数生成。下一页解释为什么这就够了。

#sec("26.3",[添入一个平方根，为什么不多算一个])

以 $QQ(x,i)$ 为例，其中 $i^2=-1$。每个元素都可以写成 $a(x)+i b(x)$，这里 $a,b$ 是有理系数的有理函数。若 $i$ 已在 $QQ(x)$ 中，取 $b=0$ 即可。否则遇到分母 $c+i d$ 就上下同乘 $c-i d$，分母化成 $c^2+d^2$。若它为零且 $d≠0$，便有 $c/d=±i$，与 $i$ 不在原域矛盾。

能从中选出两个代数无关的数 $u,v$ 吗？给它们的四个系数取公分母 $Q(x)$。取正整数 $D$，使所有分子和这个分母的次数都不超过 $D$。考虑
$ u^j v^k, quad 0≤j,k≤n. $
每项乘上 $Q(x)^(2n)$，再用 $i^2=-1$，都落在下面这串数的有理线性张成空间中，
$ 1,x,…,x^(2n D), quad i,i x,…,i x^(2n D). $
例如取 $n≥2$，$u^2v$ 有三个因子，未用完的 $2n-3$ 个分母因子直接留在分子里，总次数仍不超过 $2n D$。

前面列了 $(n+1)^2$ 项，后面的空间维数至多为 $2(2n D+1)$。取足够大的 $n$，前者超过后者，必有一条非平凡的有理线性关系。去掉公因子 $Q(x)^(2n)$，得到
$ sum_(j,k) c_(j k) u^j v^k=0, $
系数不全为零。于是 $u,v$ 代数相关。这里用的办法与插值时数未知数一样，关键是使一种计数随 $n$ 增长得快些。

#fresh()
#sub[从一个参数推广到任意多个]

设手中有 $r$ 个数 $x_1,…,x_r$，从中选一个尽可能大的代数无关子集 $t_1,…,t_s$。其余每个数都在 $K=QQ(t_1,…,t_s)$ 上代数。理由是把它加进来就出现一个多项式关系，按新数的幂次整理，至少有一个系数不为零，因为 $t_1,…,t_s$ 代数无关。

在 $K$ 上添入一个满足 $d$ 次方程的数 $a$，高次幂都能降到 $1,a,…,a^(d-1)$ 的线性组合。除法也留在这个空间里，乘一个非零元素是单射，在有限维空间中必为满射，所以可乘出 $1$。逐个添入，连同额外给定的有限个代数数一起添入，最后的域仍是 $K$ 上的有限维空间，设维数为 $B$。

若从最后的域里选 $s+1$ 个数，每个数的乘法由一个 $B$ 阶矩阵表示。矩阵元素是 $t_1,…,t_s$ 的有理函数。给这些矩阵取同一个分母，分子与分母的总次数都不超过某个 $D$。

仿照上页，取各指数从 $0$ 到 $n$ 的 $(n+1)^(s+1)$ 个乘积。对应矩阵至多乘 $N=(s+1)n$ 次。清去分母的 $N$ 次幂后，各格中每个变量的次数至多是 $N D$，故矩阵所在的有理向量空间维数至多为 $B^(2)(N D+1)^s$。前一项是 $n$ 的 $s+1$ 次多项式，后一项至多是 $n$ 的 $s$ 次多项式。取 $n$ 充分大，矩阵必线性相关。把这条关系作用于 $1$ 即得数之间的多项式关系。

这样就证明了超越次数恰为 $s$。特别地，若它至少为 $r$，原来的 $r$ 个数必定全都代数无关。

以 $x$ 超越、$x^2$ 和 $i$ 也列入表中为例，我们可以取 $s=1,t_1=x$。$x^2$ 已在 $QQ(x)$ 中，添入 $i$ 至多使空间维数加倍，却不能让超越次数从 $1$ 变为 $2$。

#sec("26.4",[第一步为什么选 1 和 iπ])

以下几节暂且采用第 26.2 节的不等式，逐步推导 [19] 推论 1.2。先把打算试的输入排成两行。哪一行引入的、需要另外考虑的数较少？

#tab3(3,[输入],[指数函数值],[除 $i$ 外用到的数],
 [$1,π$],[$e,e^π$],[$e,π,e^π$],
 [$1,i π$],[$e,-1$],[$e,π$])
#figcap("表 26-1")[最后一栏省去有理数。第二行的 $-1$ 无须另添一个数。]

第一行的输入在 $QQ$ 上线性无关，因为 $π$ 无理，但不等式只保证三个数中能挑出两个代数无关的，未必就是我们想要的那两个。

第二行若有 $a+b i π=0$，其中 $a,b in QQ$，比较虚部得 $b=0$，再看实部得 $a=0$。故不等式给出
$ 2≤"trdeg"_QQ QQ(1,i π,e,-1). $
把 $i$ 添进去就得到 $QQ(i,π,e)$，原来选到的无关数都还在。由第 26.3 节，$i$ 是代数数，不计入超越次数。因此 $e,π$ 代数无关。由本章开头的论证，$e+π$ 也就超越了。

#note[*留心推理的前提*　这里的结论依赖研究稿 [19] 定理 1.1。本章证明的是如何从该不等式推出这些结果。光靠 $e^(i π)=-1$，并没有得到超越次数的下界。]

#sec("26.5",[为什么不直接把五个输入都写上])

还想得到 $ln π,e^π,π^e$。后两项容易安排，$e^π$ 需要输入 $π$，而正实数的幂 $π^e=exp(e ln π)$ 需要输入 $e ln π$。我们还可以输入 $ln π$，因为它的指数函数值正好是已有的 $π$。

问题是我们有把握证明 $1,π,ln π,e ln π$ 在有理数域上线性无关吗？上节只处理了 $e,π$，还没有研究过 $ln π$。先少放两个数，改试
$ 1, quad i π, quad ln π. $

虚部仍能单独排除中间那项。剩下的 $1,ln π$ 有理线性无关，只须知道 $ln π$ 是无理数。这个要求不高，上节的结论已经足够了。若 $ln π=a/b$，因 $π>1$，可取正整数 $a,b$。则
$ b ln π=a quad ⇒ quad π^b=e^a. $
这给 $e,π$ 添了一条非零多项式关系 $Y^b-X^a=0$，与上节矛盾。

三个输入有理线性无关，三个指数函数值为 $e,-1,π$。添入 $i$ 后，生成的域是 $QQ(i,e,π,ln π)$。由同一条不等式，其超越次数至少为 $3$。所以
$ e, quad π, quad ln π $
在 $QQ$ 上代数无关。

这里先用 $ln π$ 无理，最后才得到一个强得多的结论。若在检查输入时就写“由于这三个数代数无关”，那便是把要证的事当作已知了。

#sec("26.6",[五个常数，最后一次计数])

现在可以重新拿出全部输入。沿着每一列往下看，逐个核对最后究竟添了几个数。

#tab3(6,[输入],[$1$],[$i π$],[$π$],[$ln π$],[$e ln π$],
 [函数值],[$e$],[$-1$],[$e^π$],[$π$],[$π^e$])
#figcap("表 26-2")[两行合在一起看。$π$ 出现两次，$e ln π$ 也能由已经列出的数相乘得到。]

验证第一行有理线性无关。虚部只出现在第二列，故有理关系中第二项的系数为零。余下的是
$ a+b π+c ln π+d e ln π=0. $
把 $e,π,ln π$ 分别记作 $X,Y,Z$，左边对应于多项式 $a+b Y+c Z+d X Z$。四个单项式各不相同，上节已证明三数代数无关，所以只有 $a=b=c=d=0$ 才行。

由此得到超越次数下界 $5$。把 $i$ 添入全表生成的域，得到
$ QQ(i,e,π,ln π,e^π,π^e). $
除去代数数 $i$，只剩五个生成元。于是从 [19] 定理 1.1 确实可以推出
$ e, quad π, quad ln π, quad e^π, quad π^e $
代数无关。

#sub[能顺手得到什么]
例如最后两个数不能相等，甚至它们的比也不能是代数数。若这个比满足 $d$ 次整系数方程，乘上分母的 $d$ 次幂，便得到最后两个数之间的非零多项式关系。怎样判断哪个更大？那是另一个问题，练习中用求导就可以解决。
#sec("26.7",[沿路积分，怎样找回原来的指数])

现在回头追问第 26.2 节的不等式。已知终点 $e^z$，能不能反推出 $z$？试看下面两条从 $1$ 到 $-1$ 的路。沿上半圆走时，角度从 $0$ 增加到 $π$。沿下半圆走时，角度怎样变化？

#align(center,block(width:290pt,height:106pt,above:9pt,below:4pt,{
 for (a,toparc) in ((73,true),(217,false)){
   place(top+left,dx:(a - 40)*1pt,dy:13pt,circle(radius:40pt,stroke:.6pt+gray))
   place(top+left,dx:(a - 49)*1pt,dy:53pt,line(length:98pt,stroke:.55pt+gray))
   for k in range(40){
      let sign=if toparc {-1} else {1}
      let pt(j)=((a + 40*calc.cos(j*4.5deg))*1pt,(53+sign*40*calc.sin(j*4.5deg))*1pt)
      place(top+left,line(start:pt(k),end:pt(k+1),stroke:1.6pt+sea))
   }
   for x in (-40,40){
     place(top+left,dx:(a+x - 2.5)*1pt,dy:50.5pt,circle(radius:2.5pt,fill:warm))
   }
   place(top+left,dx:(a - 58)*1pt,dy:40pt,text(size:9pt,[$-1$]))
   place(top+left,dx:(a+44)*1pt,dy:40pt,text(size:9pt,[$1$]))
   place(top+left,dx:(a - 4)*1pt,dy:if toparc {0pt} else {81pt},text(size:13pt,fill:sea,[$←$]))
   place(top+left,dx:(a - 19)*1pt,dy:if toparc {64pt} else {29pt},text(size:10pt,if toparc {[$z=i π$]} else {[$z=-i π$]}))
 }
}))
#figcap("图 26-1")[沿深色半圆从右到左。两次角度的改变量相差 $2π$，终点却相同。]

把路径写成 $u(s)=exp(s z)$，其中 $0≤s≤1$。复数值函数的积分，先分别对实部、虚部作普通积分，再合起来。沿这条路有
$ integral_"路径" (d u)/u = integral_0^1 (u'(s))/(u(s)) d s = integral_0^1 z d s = z. $
两幅图的积分分别为 $i π$ 与 $-i π$。左路接上反向的右路，恰好绕原点逆时针一圈，积分为 $θ=2π i$。

这就是 [19] 先把 $θ$ 添进输入的缘故。终点相同，路径仍可多绕几圈，每多绕一圈就多一个 $θ$。从现在起，既要看终点满足哪些代数关系，也要看沿路积分得到的数满足哪些代数关系。

#sec("26.8",[为什么要引入一种不同的微分])

在通常的微积分里，若 $y=e^z$，就有 $d y=y d z$。这里要考察的恰恰是，哪几条关系只用加减乘除和多项式恒等式就能推出来。若一开始就把指数函数的求导公式也用上，便看不出两类关系有什么区别。

为此引入*代数微分*。对每个数 $a$ 引进符号 $d a$，把这些符号作为向量，只规定有理数的微分为零，并要求
$ d(a+b)=d a+d b, quad d(a b)=a d b+b d a. $
例如 $a^2=2$ 给出 $2a d a=0$，故 $d a=0$。若 $z=1,y=e$，则 $d z=0$，却不能据此写下 $d y=0$。$e$ 是超越数，这两条运算法则没有把它的微分消去。

[19] 考察 $w(z)=d z-(d y)/y$，其中 $y=e^z$。由于 $e^(u+v)=e^u e^v$，用乘法法则可得
$ (d(e^u e^v))/(e^u e^v)=(d(e^u))/e^u+(d(e^v))/e^v. $
所以 $w(u+v)=w(u)+w(v)$，进而 $w$ 对有理系数线性。例如 $w(z)=3w(z slash 3)$，因为三个 $z slash 3$ 相加得到 $z$。这正好使第 26.2 节中的有理秩有了对应的微分问题。

#note[*[19] 定理 1.5 要证明的事*　若输入有理线性无关，对应的 $w(z)$ 就在复数域上线性无关。代数微分理论告诉我们，一个有限生成域中所有数的微分在复数上张成的空间维数等于它的超越次数。每个 $w(z)$ 都在这个空间里，因而这一步足以推出定理 1.1。]

#sec("26.9",[张量比较用在什么地方])

先看一个线性代数问题。要比较两组基，写下换基矩阵即可。可是当一种描述采用路径，另一种采用微分形式，比较矩阵中就会出现上面那样的积分。想知道它会不会把某个指定向量送进一个指定的超平面，正是要判断某个数是否为零。

研究稿还用到各个数域嵌入下的比较。这里有一项困难，某个嵌入处的估计很好，换一个嵌入，原来的估计未必好用。第十七章给了一个同时约束各处偏差的办法。对全虚数域上的非零张量 $T$，由 [3] 定理 A.1，
$ sum_v n_v EE D_v ≤ λ h_F (T), quad D_v≥0. $
$D_v$ 是第 17.7 节的局部上界减实际读数，$n_v$ 是地方权重。右端用到的是整张表的对数高度。

例如在 $QQ(i)$ 上取换基矩阵 $T=mat(1,0;0,2)$。有限处各格绝对值的最大值为 $1$，复数处长度为 $sqrt(5)$，所以 $h_F (T)=ln sqrt(5)$。若 $λ=1/100$，所有满足 $EE D_v≥1/10$ 的地方的权重和至多为
$ (λ ln sqrt(5))/(1/10) < 0.081. $

[3] 把这种比较用于特定的换基张量。这里受高度约束的是数域上定义的辅助数据。若把含有待研究超越数的积分矩阵当成代数数矩阵，直接代入这个公式，第一步就越出了定理的适用范围。

#fresh()
#sub[从换基矩阵到消失的阶数]

给多项式空间排一列逐渐缩小的子空间。例如在次数至多为 $2$ 的多项式中，依次要求常数项为零、再要求一次项为零、再要求二次项也为零，得到
$ ⟨1,x,x^2⟩ ⊃ ⟨x,x^2⟩ ⊃ ⟨x^2⟩ ⊃ 0. $
尖括号表示线性张成。这种逐层缩小的子空间序列叫作*递减滤过*。这里第 $j$ 层正好由在零点至少消失到 $j$ 阶的多项式组成。例如 $x^2$ 的消失阶为 $2$，求导后变成 $2x$，消失阶降到 $1$。

有一类来自几何的滤过叫作 Hodge 滤过。[3] 定理 H.1(1) 在其假设下能选出两个嵌入，使有限组指定检验中的极限平方位移一致。这是从各处张量估计到几何比较的关键一步。要证明它，须研究随参数变化的 Hodge 结构。上页的数字例子只解释了其中的偏差控制。

再看换基对滤过有什么影响。用 $1,x,x^2$ 作基时，第一层由后两项张成。改用 $1,1+x,(1+x)^2$ 呢？三个基向量的常数项都是 $1$，谁都不在第一层里。要从坐标恢复这一层，必须改写成三个系数之和等于零的条件。

这和多项式有什么关系？在原文所考虑的变化中，Hodge 滤过和按消失阶排出的滤过有一个共同性质，求导至多下降一层。[20] 定理 5.5 在额外的几何和算术条件下建立这类滤过的比较，再由命题 7.1 限制平均消失阶。共同性质本身不足以推出这个限制。

以下分两种情形看限制怎样起作用。若终点都是代数数，只需检验一条直线。若终点可以变化，就要同时计算很多多项式的消失阶。

#sec("26.10",[终点是代数数时，怎样检验一条直线])

先在有理系数的次数至多为二的多项式空间里，试一试“在一点取值”这个线性函数。把 $a+b X+c X^2$ 的系数竖排，在 $t$ 处取值相当于左乘一行 $(1,t,t^2)$。只试 $t=0$，就漏掉了整个 $b X+c X^2$。试 $0,1,-1$ 三处，得到
$ mat(1,0,0;1,1,1;1,-1,1), quad det=2. $
于是一个多项式若被这三行同时消去，它只能是零。

现在设 $θ,z_1,…,z_s$ 有理线性无关，且各 $e^(z_j)$ 都是代数数。要排除次数不超过 $d$ 的多项式关系，仍把待查多项式看成系数向量。[19] 引理 3.1 及命题 3.2 的论证利用伽罗瓦作用，从一个取值行产生许多行。即使把定义域作任意有限扩张，这些行仍能在 $QQ_2$ 上张成整个对偶空间。

#sub[只知道一行取值为零，怎么办]
不能仿照上面的小例子，直接宣布所有行同时为零。我们手中只有原来的一条复数等式，另一些行还在不同的数域里。这里用 [20] 推论 7.2。在原文给定的比较系统及上述张成条件下，若取值行在逆比较后消去一个代数系数向量，该向量就只能是零。检验的直线由这个假定非零的向量张成。

推论的证明也用平均阶。若真有这样一条直线，就把同一条线放在滤过的第 $1$ 层至第 $n$ 层。取值行在这些层上全都为零。于是与消失阶对应的量能随 $n$ 任意增大，超过 [20] 命题 7.1 在固定系统中给出的上界。

[19] 把比较后的取值认作代入 $(θ,z_1,…,z_s)$。这就排除了非零多项式关系。原来一条等式和许多行之间缺的一步，正由这个推论补上。

#sec("26.11",[终点会变时，数一数有多少项消失])

第 26.4 节已经用到了终点 $e$，它是超越数。上节只处理代数终点，还不足以解释我们最先试的例子。

先看一个小问题。把总次数至多为 $3$ 的二元多项式限制在直线 $y=0$ 上，十个单项式中还看得见几个？按 $y$ 的次数分行看。

#tab3(3,[$y$ 的次数],[原有的单项式],[沿 $y=0$ 保留],
 [$0$],[$1,x,x^2,x^3$],[$1,x,x^2,x^3$],
 [$1$],[$y,x y,x^2 y$],[无],[$2$],[$y^2,x y^2$],[无],[$3$],[$y^3$],[无])
#figcap("表 26-3")[观察范围从平面缩到直线，六个单项式在整条直线上都为零。]

把消失阶记到 $n$ 为止，超过 $n$ 的也算 $n$，恒等于零的同样算 $n$。这叫*截断*。取 $n=12$，保留下来的四个单项式在原点阶数依次为 $0,1,2,3$，另外六个都记 $12$，平均值为
$ (0+1+2+3+6 times 12)/10=7.8. $

若总次数改成 $d$，原来有 $((d+1)(d+2))/2$ 个单项式，限制后只余 $d+1$ 个。取 $n=L d$，平均截断阶至少为
$ (1-2/(d+2))L d ≥ L d-2L. $
在这个例子中，观察范围缩小了一个维数，原来许多独立方向就完全看不见了。这件事会把平均值推到接近截断值的位置。

#sec("26.12",[把两个平均值的估计放在一起])

回到 [19]。将原来的输入和终点看作满足一批多项式方程的点，允许这些点在方程组上移动。移动后 $y$ 不必等于 $e^z$。在原来那一点附近选定对数的一支，就能用 $z-log y$ 记录两者的不符。作者研究这类差值和周期的变化，在一个变换群附近比较两种取值范围。

所要证明的是，局部所得的像包含指定子群在单位元附近的那一小块。假如包含失败，就只能在维数更小的交集上观察多项式。上页的平面和直线给出了一个可以手算的情形。

要在不同分支上使用同一套估计，[19] 第 4 节先用 [20] 定理 6.1 控制由算术作用产生的向量所张成的空间，给出一组高度可控的有理基。

设群有 $h$ 维。由 [19] 引理 5.1、5.2 及第 7 节，在适合消失阶的基下，平均截断阶 $A$ 满足
$ A ≥ n-(C_1 sum_(j=1)^n j^(h-1))/binom(d+h,h) ≥ L d-C_1 h! L^h. $
这里 $n=L d$，用到分子中的和至多为 $n^h$，分母至少为 $(d^h)/(h!)$。第二项与 $d$ 无关。

另一方面，[19] 命题 6.1 用 [20] 的平均阶估计给出 $A≤C d$，常数 $C$ 与 $L,d$ 都无关。先选整数 $L>C$，再取
$ d>(C_1 h! L^h)/(L-C). $
两个界便互相矛盾。可能的 $h$ 只有有限种，取其中最大的门槛即可。最后才取足够靠后的局部分支，使两个估计同时适用。

#note[若上界常数能随截断倍数 $L$ 增长，例如 $C=2L$，这条论证就失效了。张量比较经由滤过给出的正是一个不依赖截断倍数的上界。]

#fresh()
#sub[从局部包含回到有理线性关系]

上页排除了局部包含失败。离第 26.8 节的微分无关性，还差哪一步？

假设有反例，把 $θ=2π i$ 添入，取有理线性无关的最短反例 $θ,z_1,…,z_s$。添入 $θ$ 若使有理秩增加一，微分的秩至多增加一，所以原来的差距不会消失。把微分 $d θ,w(z_1),…,w(z_s)$ 用同一个线性函数取值，所有结果构成 $CC^(s+1)$ 的一个真子空间 $V$。

#sub[一个可以单独证明的事实]
$V$ 中不可能有非零整数向量 $v=(0,m_1,…,m_s)$。否则，取 $s-1$ 个线性无关的整系数行，恰好把最后 $s$ 个坐标中的方向 $m$ 消掉。这可以先对 $m^T x=0$ 用有理数消元求一组基，再清分母。保留首坐标，这样的投影的核恰是 $v$ 张成的直线。

用这些行对输入作同样的线性组合，得到更短的有理线性无关组。由最短性，投影后的 $V$ 是整个 $s$ 维空间。若 $V$ 还含投影的核，它就有 $s+1$ 维，矛盾。

[19] 第 2、7 节正是借上页的包含结论和留数论证找出这样一个整数向量。整数来自零点或极点的重数。局部若 $y=t^m u(t)$ 且 $u(0)≠0$，则
$ (d y)/y=m (d t)/t+(d u)/u. $
其中 $(d t)/t$ 的系数就是 $m$。如何找到合适的零点或极点，并把向量送回原来的 $V$，需要代数几何，引用原文。

#sub[本章结论与证明范围]
#scope("书内证明","s26.3",[26.3—26.6　从一个不等式到五个常数])[证明了有限生成域里的计数规则，并在 [19] 定理 1.1 的前提下完整推出该文推论 1.2，另推出 $e+π$ 超越。]
#scope("证明思路","s26.9",[26.7—26.12　从张量比较到微分无关性])[给出路径积分、平均截断阶的算例，展开两界矛盾与最短反例的投影。引用 [3] 定理 A.1、H.1，[20] 定理 5.5、6.1，命题 7.1 和推论 7.2。原证还需伽罗瓦作用、Hodge 理论与代数几何。]
#scope("前沿待核","s26.2",[26.2、26.8　两条关键主张])[复 Schanuel 猜想及更强的微分无关性按研究稿 [19] 定理 1.1、1.5 介绍。各项条件推论不构成对这两条主张的独立证明。]

#sub[自己动笔　·　基础计算]
#drill(26,1,false)[对输入 $1,2,i π,3i π$，求有理秩，列出对应的指数函数值，写出全部数生成的域。]
#drill(26,2,false)[输入 $z=3π i$，计算第 26.7 节路径的终点和积分。与图中上半圆相比，多绕几圈？]

#sub[概念辨析]
#drill(26,3,false)[假设 $x,y$ 代数无关。在 $x,y,x y,x+y$ 中，最多能选几个有理线性无关的数？几个代数无关的数？]
#drill(26,4,false)[在 $y=0$ 上，基 $1,y$ 的平均截断阶与基 $1,1+y$ 的相同吗？设截断值为 $10$。为什么原文要求基适合消失阶？]

#sub[方法选择]
#drill(26,5,false)[比较 $e^π$ 与 $π^e$ 的大小。只用 $π>e$ 和实函数求导。]
#drill(26,6,false)[设平均阶满足 $A≤4d$。若又有 $A≥L d-3L^2$，取 $L=5$ 时从哪个正整数 $d$ 起发生矛盾？]

#sub[独立证明]
#drill(26,7,false)[假设复 Schanuel 猜想成立，证明 $π,ln 2,ln 3$ 代数无关。说明取哪些输入可以让全部终点都是代数数。]
#drill(26,8,false)[仍在该猜想下，证明 $e+π$ 和 $e π$ 代数无关。提示，若只知道和与积，怎样把原来的两个数找回来？]
#go(26)

#start(27,[奇数点的 ζ 值与多重求和])

把自然数的平方取倒数再相加，欧拉得到了 $π^2/6$。如果把平方改成立方呢？把奇数次幂都试一试，会不会也有几个和能用 $π$ 和四则运算表示出来？

给这些和起一个共同的名字。对整数 $s ≥ 2$，记
$ Z_(M)(s)=sum_(m=1)^M 1/m^s, quad ζ(s)=lim_(M→∞) Z_(M)(s). $
这里的 $ζ$ 读作“泽塔”。先要知道这个极限存在。对 $m ≥ 2$，
$ 0<1/m^s ≤ 1/(m(m-1))=1/(m-1)-1/m. $
把右边从第 2 项加到第 $M$ 项，只剩 $1-1/M$。所以部分和递增，有上界 2。算到第 $M$ 项，余项至多为 $1/M$。

#sub[算得多准才够]

以立方为例。把上面的估计再利用一次。在尾和中，三个因子 $1/m$ 里先拿出一个，放大成 $1/(M+1)$。剩下两个用刚才的办法相加，得到
$ 0<ζ(3)-Z_(M)(3) ≤ 1/(M(M+1)). $
加一百项就能把误差压到万分之一以下。若要推翻一个具体的等式，这样的估计有时已经够用。若要排除无穷多个可能的等式，先得弄清这些等式有些什么共同特点。

#sec("27.2",[乘起来以后，哪一些项会相遇])

先算 $Z_(4)(3)^2$。展开后每一项都有两个编号 $m,n$。把第一份和的编号写在横轴，第二份写在纵轴。请先找出 $(1,3)$，再找交换两个编号后得到的点。哪些点交换后留在原处？

#sketch(295,120,((22,96,122,96,gray),(22,96,22,0,gray),(22,96,116,2,gray)),((42,76,ink),(62,56,ink),(82,36,ink),(102,16,ink),(42,56,sea),(42,36,sea),(42,16,sea),(62,36,sea),(62,16,sea),(82,16,sea),(62,76),(82,76),(102,76),(82,56),(102,56),(102,36)),((39,100,[1]),(59,100,[2]),(79,100,[3]),(99,100,[4]),(120,98,[$m$]),(7,71,[1]),(7,51,[2]),(7,31,[3]),(7,11,[4]),(20,0,[$n$]),(148,19,[#text(fill:sea)[绿色]　$m<n$，六项]),(148,48,[#text(fill:ink)[深蓝]　$m=n$，四项]),(148,77,[#text(fill:warm)[橙色]　$m>n$，六项])))
#figcap("图 27-1")[一个点代表一项 $1/(m^3 n^3)$。交换编号相当于沿对角线翻折。]

两个三角形中的和相等。对角线上两个编号相同，因而幂次相加。任取正整数 $M$，这三块给出
$ Z_(M)(3)^2=2 sum_(1≤m<n≤M) 1/(m^3 n^3)+Z_(M)(6). $

三角形中的和随 $M$ 增大而增大，又不超过整个正方形中的和，因而有极限。把它记作 $ζ(3,3)$，得到
$ ζ(3)^2=2ζ(3,3)+ζ(6). $
这里的逗号提醒我们，求和时要保持两个编号的先后次序。少了这个限制，得到的恰好是左边的平方。

#sec("27.3",[把多项式关系改写成线性关系])

若第一个指数是 2，第二个是 3，交换编号会把 $1/(m^2 n^3)$ 变成 $1/(m^3 n^2)$。这时要把两个三角形分开记。
$ ζ(2)ζ(3)=ζ(2,3)+ζ(3,2)+ζ(5). $
一般地，本章按编号递增的约定写
$ ζ(a_1,…,a_r)=sum_(0<m_1<dots<m_r) 1/(m_1^(a_1) dots m_r^(a_r)). $
指数是正整数，最后一个至少为 2。这样的数叫作多重 ζ 值。指数的和叫作权。对本章计算用到的各指数都至少为 2 的情形，把编号的大小限制去掉，立刻得到上界 $ζ(a_1) dots ζ(a_r)$。容许前面的指数取 1 时，还需要另作估计，见本章第 6 题。

#sub[再乘一次会怎样]

把 $ζ(2,3)$ 乘以 $ζ(2)$。在已有的 $m<n$ 中插入 $k$。三个空隙给出三个严格排序，还有两种相等的可能。逐项写出
$ ζ(2,3)ζ(2) &= 2ζ(2,2,3)+ζ(2,3,2) \
 &quad +ζ(4,3)+ζ(2,5). $
前两种插入产生同一个指数串，系数要相加。每一项的权都是 7。以上计算都可以先限制所有编号不超过 $M$，最后取极限。

这样反复做，单个 ζ 值的多项式就化成多重 ζ 值的线性组合和一个常数。新的困难是，我们列出的这些数本身也可能有线性关系。

#sec("27.4",[同一个权，究竟有多少种选择])

先数一数权为 5 的指数串。在五个 1 中间有四个空隙。最后一个空隙不能切开，否则末项就是 1。其余三个空隙各有两种选择，共有八串。比如
$ (1,1,1,2), quad (1,4), quad (2,3), quad (5). $
若只准用 2 和 3，就只剩 $(2,3)$ 与 $(3,2)$。霍夫曼提出的选择如此节省，凭什么够用？

先把“够用”说准确。布朗的工作给出了张成性。固定权，把所有多重 ζ 值作有理线性组合，所得空间也可以只用指数为 2 或 3 的那些值张成。要说后者是一组基，还要排除它们之间的非平凡线性关系。

#sub[基的候选者有多少]

记只用 2 和 3 凑成权 $w$ 的有序串数为 $d_w$。空串的权是 0。按最后一个数分类，删去它就知道
$ d_0=1, quad d_1=0, quad d_2=1, quad
 d_w=d_(w-2)+d_(w-3) quad (w≥3). $
#tab3(7,[$w$],[2],[3],[4],[5],[6],[7],[全部],[1],[2],[4],[8],[16],[32],[候选],[1],[1],[1],[2],[2],[3])
#figcap("表 27-1")[权越大，删去的候选越多。两行都在数指数串。]

递推下去，权 12 有 1024 个允许的串，候选只剩 12 个。数出 12 个名字，并不能保证代入实际数值以后，空间的维数还有 12。怎样在代入时保住独立性，是文献 [21] 的中心问题。

#sec("27.5",[为什么积分也会出现在这里])

前一章研究了指数和对数。若想借用关于积分的算术结果，得先把求和中的 $1/m$ 解释成一次积分。只要注意
$ integral_0^x t^(m-1) dif t=x^m/m. $
想再除一个 $m$，应该积哪个函数？如果直接积 $x^m$，分母会出现 $m+1$。先除以 $x$，就把指数调回了 $m-1$。

对从 1 到 $M$ 的和做同样的事。令 $g_(0)(x)=1+x+dots+x^(M-1)$，逐次算得
$ g_(1)(x)&=integral_0^x g_(0)(t) dif t=sum_(m=1)^M x^m/m, \
 g_(2)(x)&=integral_0^x (g_(1)(t))/t dif t=sum_(m=1)^M x^m/m^2, \
 g_(3)(x)&=integral_0^x (g_(2)(t))/t dif t=sum_(m=1)^M x^m/m^3. $
看似在 0 处有除法问题，约去公共因子 $t$ 后，被积函数就是多项式。取 $x=1$ 就回到 $Z_(M)(3)$。

#sub[两个端点怎样处理]

在 $0≤x≤r<1$ 上，第一行用到的等比和与 $1/(1-x)$ 相差至多 $r^M/(1-r)$。后两行有除以 $t$ 的步骤。直接拿这个常数再除以 $t$ 会遇到发散积分。保留原来的幂 $t^M$ 就可以解决这个问题。

#fresh()
#sub[先固定上端点，再让它向 1 靠近]

等比和的余项是 $t^M/(1-t)$。在 $0≤t≤r$ 上先把分母换成 $1-r$。记相应三次积分的误差为 $E_(j)(x)$。第一次积分以后，
$ 0≤E_(1)(x)≤x^(M+1)/((M+1)(1-r)). $
右边除以 $x$ 再积分，分子仍是 $x^(M+1)$，分母多一个 $M+1$。重复一次，得到
$ 0≤E_(3)(r)≤r^(M+1)/((M+1)^(3)(1-r)). $
固定 $r$ 让 $M$ 趋向无穷，右端趋于 0。于是
$ integral_0^r 1/u (integral_0^u 1/t (integral_0^t (dif v)/(1-v)) dif t) dif u
 = sum_(m≥1) r^m/m^3. $
现在才令 $r$ 从左边趋向 1。右边不超过 $ζ(3)$，又大于等于任取的前 $K$ 项之和。要使两者相差很小，先取 $K$ 使 $ζ(3)$ 的尾和足够小，再把 $r$ 取得靠近 1，使这有限项的误差也很小。

#note[所以左边作为反常积分有意义，值就是 $ζ(3)$。在最里层直接把上限取成 1，单独算 $integral_0^1 (dif v)/(1-v)$，却会发散。积分的次序和区域都是数据的一部分。]

把有理函数沿合适的区域积分，可以得到一类称为周期的数。这里的“周期”与正弦函数的周期用意不同。研究稿把许多这样的积分同时放进一个矩阵。

#sec("27.6",[从一个矩阵推广到一族矩阵])

设一个多项式 $F$ 在一个矩阵 $A$ 的各个元素上取值为 0。这条信息通常很弱。假如知道等式对一族矩阵都成立，事情就不同了。

以 $A=mat(1,x;0,1)$ 为例。取 $B(t)=mat(1,t;0,1)$，就有
$ A B(t)=mat(1,x+t;0,1). $
假定对每个有理系数多项式 $f$，都有如下推论
$ f(x)=0 quad ⇒ quad f(x+t)=0 quad (t in CC). $
那么 $x$ 一定超越。因为非零的一元多项式只能有有限多个根。注意这条推论本身是额外的条件。比如 $x=2$ 时，取 $f(X)=X-2$ 就知道条件不成立。

#sub[研究稿里真正需要的推论]

记 $k$ 为全体代数数构成的域。文献 [21] 选定一个权的上限，把所需的积分放进可逆的比较矩阵 $P_N$。文献 [20] 的定理 7.3 在规定的几何条件下，把 $P_N^(-1)$ 满足的每个 $k$ 系数多项式等式推广到
$ g P_N^(-1), quad g in G(CC). $
这里 $G(CC)$ 是一群允许的可逆矩阵。对它取遍所有元素，就得到一个轨道。轨道未必能任意改变每个元素。比如上例始终保留了对角线上的两个 1。

我们要的是 $P_N$ 满足的等式。这个逆号怎么办？

#fresh()
#sub[把多项式中的分母清掉]

假设 $F(P_N)=0$，总次数为 $d$。把每个变量换成矩阵 $X^(-1)$ 的相应元素。由逆矩阵的余子式公式，每个元素的分母都是 $det X$。于是
$ H(X)=(det X)^d F(X^(-1)) $
在可逆矩阵上与一个多项式相等。对这个多项式用刚才的轨道结论，从 $H(P_N^(-1))=0$ 得到 $H(g P_N^(-1))=0$。行列式非零，除去它的幂以后有
$ F(P_N g^(-1))=0. $
当 $g$ 取遍一个群时，$g^(-1)$ 也取遍这个群。所以等式已推广到整个右轨道。

#sub[算术张量几何究竟用在哪里]

轨道推论的困难在于，已知某些数在通常的复数意义下满足精确等式，怎样限制另一个地方的变换？文献 [20] 先记录一个关系在变换后可能产生的各项，再对这些项作张量比较。文献 [3] 的定理 H.1 使复数一端的估计和素数一端的估计能够同时使用。其基础比较定理 A.1 用文献 [1] 的定理 5.8 控制带权的间隔总量。若某些变换真能破坏关系，所得下界就会与上界冲突。

这些比较用到上同调和伽罗瓦作用。对于这里带端点的积分，文献 [21] 第 3 节还要验证适用条件，第 4 节要证明得到的群足够大。这两步都不能从积分公式直接读出。

#sec("27.7",[字母可以重排，数字还能分清吗])

最后来看独立性证明中可以单独做完的一步。把 $f_3,f_5,…$ 当成字母。不同的有限字串是线性无关的基向量。规定两串的乘法为保持各自原有次序的所有穿插之和。用 $⋆$ 表示这种乘法，有
$ f_3 ⋆ f_3=2 f_3 f_3, \
 f_3 ⋆ f_5=f_3 f_5+f_5 f_3. $
右边字母并排只表示写成一个串。哪怕两个字母相同，也要数两种穿插。从三串中穿插，先合并哪两串都得到同一批带来源标记的排列，所以可以连续相乘。

若单项式中每个字母 $f_i$ 出现 $b_i$ 次，去掉标记后，每个可能的字串都出现 $product_i b_i !$ 次。因为同一个字母的来源标记可以任意互换。不同单项式的字母计数不同，因而没有公共的字串，无法彼此抵消。这就证明这些单字母在穿插乘法下代数无关。

#sub[两种乘法别混用]

第 27.3 节把两个级数相乘时，编号可能相等，出现了合并指数的项。这里的字母属于布朗构造的另一套形式表示。没有哪一步允许把 $f_3 f_3$ 直接译作数 $ζ(3,3)$。

文献 [21] 第 5 节借助布朗的结果，把形式的奇数 ζ 值表示成这些单字母，形式的 $ζ(2)$ 对应额外的多项式变量 $f_2$。还差从形式对象到实际数值的一步。

#fresh()
#sub[为什么代入数值时不会多出等式]

设一个形式表达式代入实际积分后为零。轨道结论使它在整个轨道上都为零。再用文献 [21] 证明的群的大小，以及形式表达式在相应函数空间中的表示，就得到它原来已经是零。这叫作取值映射的单射性。若缺少群的大小这一环，即使等式在整个轨道上成立，也可能只说明这个轨道碰巧太小。

#result("文献 [21] 的研究结论")[在该稿的论证成立的条件下，$π,ζ(3),ζ(5),ζ(7),…$ 在代数数域 $k$ 上代数无关。也就是说，任取其中有限个不同的数，都没有非零的 $k$ 系数多项式在这组数上取值为零。]

上节的论证先给出 $ζ(2)$ 与奇数点的结论。由欧拉公式 $π^2=6ζ(2)$，若 $π$ 在奇数点的值生成的域上代数，则 $π^2/6$ 也代数，矛盾。同一篇稿件还用单射性把形式的霍夫曼基传到数值上。这里用了两项形式理论的结论，各有各的用途。

#sub[本章结论与证明范围]
#scope("书内证明","s27.2",[拆分求和与积分])[给出乘积展开、候选串计数、立方倒数和的积分表示，以及清分母和字串独立性的代数步骤。]
#scope("研究稿选读","s27.6",[从周期到数值])[欧拉公式和布朗的结构定理采用已有结果。轨道估计、群的确定及取值单射性见文献 [3]、[20]、[21]，尚待独立核验。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(27,1,false)[要用本章开头的估计保证 $ζ(3)$ 的截断误差小于 $10^(-6)$，至少取多少项？]
#drill(27,2,false)[列出只用 2 和 3、权为 8 的全部指数串。用递推式检查是否有遗漏。]
#sub[概念辨析]
#drill(27,3,false)[有人把 $ζ(2)ζ(3)$ 写成 $2ζ(2,3)+ζ(5)$。对同一对 $m<n$ 比较两项的大小，说明错误会使结果偏大还是偏小。]
#drill(27,4,false)[给出两个在有理数域上线性无关、却代数相关的数。说明只验证线性无关有什么局限。]
#sub[方法选择]
#drill(27,5,false)[不用计算小数，把 $ζ(3)^3$ 按三种编号全异、恰有两个相同、全部相同分类，写成多重 ζ 值的线性组合。]
#sub[独立证明]
#drill(27,6,false)[允许前面的指数为 1。固定最后一个编号 $n$，先用调和和的幂控制其余编号的和，再按 $2^j≤n<2^(j+1)$ 分组，证明第 27.3 节的级数仍收敛。]
#drill(27,7,false)[对 $A=mat(1,x;0,1)$，若只知道每个在 $x$ 处消失的有理系数多项式也在 $x+1$ 处消失，能否推出 $x$ 超越？]
#go(27)

#start(28,[量子计算中的稳定子秩])

一个向量已经写成了 $n$ 个向量的张量积。照第一卷的定义，它只要非零，张量秩就是 1。现在给加法中的每一项加一条限制，答案会改变多少？

一个量子比特的纯态可以用 $CC^2$ 中的单位向量表示。记
$ e_0=vec(1,0), quad e_1=vec(0,1), quad
 T=1/sqrt(2)(e_0+e^(i π/4)e_1). $
这里两个竖排数字表示列向量，$i^2=-1$，$e^(i π/4)=(1+i)/sqrt(2)$。把 $T$ 制备 $n$ 份，就得到
$ θ_n=underbrace(T tensor dots tensor T,n "份"). $
按二进制串给坐标编号，每个位置选 $e_0$ 或 $e_1$。比如 $θ_2$ 的四个坐标依次是 $1, e^(i π/4), e^(i π/4), i$ 各除以 2。

#sub[允许怎样的加数]

某一类量子态可以用少量矩阵指令描述。对一批常用的计算操作，只须更新这些指令，就能追踪状态怎样变化。这样的态叫作稳定子态。若能把 $θ_n$ 写成少量稳定子态的线性组合，就可以分别跟踪这些项。

本章要问，允许有一点误差，能否把项数一直保持在 $n$ 的某个固定次幂以内？回答这个问题要用到第二卷学过的平面几何下界。

#sec("28.2",[哪些向量可以作为一项])

先看三个矩阵
$ X=mat(0,1;1,0), quad Z=mat(1,0;0,-1), quad Y=i X Z. $
它们叫作泡利矩阵。$Z$ 的两个特征方向沿着坐标轴。$X$ 交换两个坐标，所以它的两个特征方向是 $e_0±e_1$。算出 $Y$，还得到 $e_0±i e_1$。各方向取单位向量，这六种选择就是单比特稳定子态，整体相位随意。

#sub[两个比特不能只列三十六个乘积]

向量 $b=(e_0 tensor e_0+e_1 tensor e_1)/sqrt(2)$ 同时被 $X tensor X$ 和 $Z tensor Z$ 保持不变。前者交换两项，后者在第二项上连续变号两次。这两个条件也确定了它的方向。后一个条件要求编号 01、10 的坐标为零，前一个条件要求剩下两项相等。

#result("稳定子态")[在 $n$ 个位置分别取 $I,X,Y,Z$ 之一，作张量积，整体还可以带负号。选若干个这样的两两可交换的矩阵。如果被它们同时固定的向量构成一条复直线，就把这条直线上的单位向量叫作稳定子态。]

刚才的 $b$ 称为贝尔态。它的系数矩阵秩为 2，不能拆成两个单比特向量的乘积。可见允许的加数里也有纠缠态。

非零向量 $v$ 写成稳定子态的复线性组合，最少需要的项数记作 $χ(v)$，叫作稳定子秩。标准基向量都可以用带符号的 $Z$ 固定，故总有这样的分解。

#sec("28.3",[一项能近似到什么程度])

$T$ 的第二个坐标与第一个坐标之比为 $e^(i π/4)$，不在上节的六个方向中。又因为它本来就是两个标准基向量的线性组合，$χ(T)=2$。

如果只许用一项 $λ u$，怎样选择复系数 $λ$？约定内积 $⟨u,v⟩=sum_j overline(u_j) v_j$。对单位向量 $u$ 和目标 $θ$，配方得到
$ norm(θ-λ u)^2
 =norm(θ)^2-abs(⟨u,θ⟩)^2+abs(λ-⟨u,θ⟩)^2. $
所以最好的系数就是 $⟨u,θ⟩$。取 $θ=T$，六个方向的内积模平方如下。
#tab3(3,[方向（归一化前）],[加号或 $e_0$],[减号或 $e_1$],[$e_0,e_1$],[$1/2$],[$1/2$],[$e_0±e_1$],[$(2+sqrt(2))/4$],[$(2-sqrt(2))/4$],[$e_0±i e_1$],[$(2+sqrt(2))/4$],[$(2-sqrt(2))/4$])
#figcap("表 28-1")[比较的是投影长度的平方。数值越大，剩余误差越小。]

比如第二行的加号给出 $abs(1+e^(i π/4))^2/4$。一项所能做到的最小距离就是
$ sqrt((2-sqrt(2))/4)≈0.383. $
允许误差 0.4，一项就够了。若只允许 0.3，仍须两项。

#note[一般记 $χ_(ε)(θ_n)$ 为 $norm(v-θ_n)≤ε$ 时 $χ(v)$ 的最小值。本章取 $0≤ε<1$，因而 $v≠0$，也不强求它的长度等于 1。]

#sec("28.4",[两条近乎重合的直线给我们的教训])

若能证明 $θ_n$ 在每个允许方向上的投影都很小，是否就能推出至少需要很多项？先在平面上试一试。

取 $u=(1,0)$，$v=(1,t)$，目标 $z=(0,1)$，其中 $t>0$。在下图里比较 $t$ 变小时两个方向的夹角，再看竖直的短线段经过多少倍放大才能得到 $z$。

#sketch(300,106,((16,80,96,80),(16,80,96,40),(96,80,96,40,warm),(16,80,16,0,ink),(175,80,255,80),(175,80,255,70),(255,80,255,70,warm),(175,80,175,0,ink)),(),((2,5,[$z$]),(161,5,[$z$]),(100,49,[$t$]),(259,66,[$t$]),(46,85,[$t=1/2$]),(201,85,[$t=1/8$]),(76,21,[$v$]),(233,51,[$v$]),(87,83,[$u$]),(247,83,[$u$])))
#figcap("图 28-1")[绿色向量之差是橙色线段，方向始终与目标平行。两图采用相同的比例。]

$z$ 在第一个方向的投影为零，在第二个方向上的投影长度 $t/sqrt(1+t^2)$ 可以任意小。然而
$ z=1/t v-1/t u. $
两项就够，系数却可能很大。仅凭逐项投影小，控制不了相消后的方向。

文献 [22] 改为从给定的和构造一个网络，利用谱点对加法的估计。乘上任意非零系数都可以用可逆的局部线性映射做到，所以这种估计不会随系数增大而失效。

#sec("28.5",[把比特放到两个三角形上])

接下来只用普通张量和矩阵。设 $x=0.56$，$y=sqrt(1-x^2)$。令 $A=(x,y), B=(-x,y)$，$C$ 是原点，$A',B'$ 分别是 $A,B$ 关于原点的对称点。先看左图中每一位共享数据要付多少代价，再看右图中哪两组数据要传到对面。

#sketch(320,159,((38,23,114,23),(38,23,76,79),(114,23,76,79),(38,135,114,135),(38,135,76,79),(114,135,76,79),(206,23,282,135,sea),(282,23,206,135,warm)),((38,23),(114,23),(38,135),(114,135),(76,79,ink),(206,23),(282,23),(206,135),(282,135)),((29,6,[$B$]),(111,6,[$A$]),(24,137,[$A'$]),(110,137,[$B'$]),(83,73,[$C$]),(68,5,[$2x$]),(41,46,[1]),(102,46,[1]),(197,6,[$B$]),(279,6,[$A$]),(192,137,[$A'$]),(279,137,[$B'$]),(194,47,[$q$]),(270,46,[$q+h$])))
#figcap("图 28-2")[左边在 $C$ 收缩。右边两条线交叉处没有共同的张量。]

左边三角形的边长为 $2x,1,1$，半周长为 $1+x$。右边四点的凸包是长方形，半周长为 $W=2(x+y)$。每条对角线的长度为 2。

在 $A,A'$ 之间共享 $q+h$ 位，在 $B,B'$ 之间共享 $q$ 位。按上方两点排成行，下方按对应次序排成列，只有两组编号分别相等时系数为 1，得到单位矩阵 $I$。它的几何代价为
$ w(I)=2(q+h)+2q=4q+2h. $

#sec("28.6",[为什么要把两条边的费用拆开])

先估计左图能造出的张量。文献 [22] 的引理 2.2 采用三方稳定子态的标准形定理。去掉各方自己的纯态因子以后，经过各方内部的可逆变换，只剩两方共享一位的贝尔态和三方共享一位的态。后一种常记为 GHZ 态，两个非零坐标的编号为 000 和 111，大小相等。

假设上方三处 $A,B,C$ 分别有 $q+h,q,2q$ 位。我们不知道有多少贝尔对、多少三方共享。能否给每处的一位定个价，使任何一种共享都按所占位置付费？

由对称性，给 $A,B$ 标同一个价格 $a$，给 $C$ 标 $c$。要让边长等于端点价格之和，就要
$ 2a=2x, quad a+c=1. $
解出 $a=x, c=1-x$。三方各占一位恰好收费 $2x+(1-x)=1+x$，也就是半周长。因此即使把没用来共享的位也算上，每项代价至多为
$ x(q+h)+x q+(1-x)2q=2q+x h. $

#sub[把分解中的各项合起来]

设有至多 $r$ 项。用 $H$ 记一个平面谱系给出的对数代价，令 $Φ(V)=2^(H(V)/Δ)$，$Δ$ 为所在点集的半周长。对和有 $Φ(sum_j V_j)≤sum_j Φ(V_j)$。所以在这个三角形上，合起来的代价至多为
$ 2q+x h+(1+x) log_2 r. $
这里要用三角形的半周长，因为此时还没把两份输入接起来。

#fresh()
#sub[接起来以后，哪一项没有抵消]

下方三角形也有同样的上界。把两个张量按公共位置 $C$ 的编号排成列，分别记作 $V,V'$。在 $C$ 处对相同编号求和，第二份取复共轭，得到 $M=V overline(V')^T$。收缩不会增加总代价，故对每一个允许的谱系都有
$ H(M)≤4q+2x h+2(1+x) log_2 r. $
先算一个假想的情形，看看问题出在哪里。若 $M=I$，比较两式就有
$ 4q+2h &≤4q+2x h+2(1+x) log_2 r, \
 log_2 r &≥ (1-x)/(1+x) h=11/39 h. $
$q$ 消掉了。多出来的 $h$ 位每位在目标上花 2，在两份输入上合起来只花 $2x$。这就是在一边多安排 $h$ 位的理由。

#sub[为什么不能直接造出单位矩阵]

实际上，$C$ 只有 $2q$ 位，所以 $V$ 只有 $2^(2q)$ 列，乘积 $M$ 的秩至多是 $2^(2q)$。而 $I$ 的秩是 $2^(2q+h)$。只要 $h>0$，$M=I$ 就不可能。要利用上面的费用差额，必须改变比较的办法。

原稿的构造让一串控制位决定交换哪些数据。收缩时两边控制串的差为零，得到单位矩阵。其余的差也各给一个同样大小的酉矩阵。以一位控制为例，另一块会翻转控制位。略去其他数据，情形类似
$ I+X=mat(1,1;1,1). $
去掉单位矩阵以后剩下的 $X$，平方范数和 $I$ 一样大。原稿中不同的控制差占据不相交的矩阵位置。因此理想输入下，其余块的平方范数之和为 $(2^h-1) norm(I)_F^2$。这里 $F$ 表示把所有元素模平方相加再开方。

#sec("28.7",[减去一个矩阵要付多少代价])

从 $M$ 中挑出一些不需要的项，合成 $R$，再令 $U=M-R$。如果随便选，干脆取 $R=M-I$ 就能得到 $U=I$，这样毫无用处。必须同时限制 $R$ 的代价。文献 [22] 的引理 2.3 要求
$ norm(U-I)_F ≤ 1/2 norm(I)_F, quad
 sup_H (Φ_(H)(R))/(Φ_(H)(I))≤1/4. $
这里 $Φ_H$ 都在四个输出点上计算，$Δ=W$。第一条管通常的数值误差，第二条管几何代价。

令 $γ$ 为 $U,I$ 的内积模除以两者范数之积。第 28.3 节的配方给出 $I$ 到 $U$ 所在直线的距离为 $norm(I)_F sqrt(1-γ^2)$。距离至多等于 $norm(U-I)_F$，所以 $γ^2≥3/4$。

#sub[在这里用到算术张量几何]

文献 [1] 的复数平面相关性估计给出
$ sup_H H(U)≥ w(I)+W log_2 (γ^2). $
两边除以 $W$，再取以 2 为底的指数。每个谱系对 $I$ 都给出相同的值，故
$ 3/4 ≤ sup_H (Φ_(H)(U))/(Φ_(H)(I))
 ≤ sup_H (Φ_(H)(M))/(Φ_(H)(I))+1/4. $
最后一步用的是 $U=M+(-R)$ 的和估计。移项得到右边第一个上确界至少为 $1/2$，即 $sup_H H(M)≥w(I)-W$。这个推导不需要上确界能取到。

#fresh()
#sub[从几何不等式读出项数]

和第 28.6 节的上界比较，
$ 4q+2x h+2(1+x) log_2 r ≥ 4q+2h-W, $
整理得到
$ log_2 r ≥ 11/39 h-W/(2(1+x)). $
例如，只要构造满足这些条件，取 $h=39$ 时，右边大于 10，项数就超过 1024。与假想的 $M=I$ 相比，损失与 $h$ 无关。若 $h$ 随输入长度成比例增长，就有机会得到指数下界。

#sub[还要证明这样的构造存在]

上面只做了条件推导。怎样选出 $R$？文献 [22] 第 3 至 6 节把输入分组，用二进制线性码安排交换。对每个非零控制差，先看它使多少组交换，再按这些组里出错的数目分类。错误少的部分可以共享错误编号，用较低的几何代价表示，归入 $R$。其余部分则要估计总的平方误差。

把更多的项归到 $R$，几何代价可能超标。留下太多的项，平方误差又可能太大。原稿为各类控制差分别选择截断位置，证明两个要求可以同时达到。它还须把高精度、特定长度的结论推广到一般向量。这些涉及编码、平均和张量幂的步骤，本书没有逐项验证。

#note[两处出现的误差条件有不同的对象。$1/2$ 是修正后矩阵相对于单位矩阵的距离上限。题目给的 $ε$ 衡量输入向量与 $θ_n$ 的距离。]

#sec("28.8",[最后怎样回到原来的问题])

文献 [22] 定理 1.1 明列了外部假设，见该稿第 2.1 节。采用其中的平面谱系性质和相关性估计，稿件给出的结论为，对每个非零 $n$ 比特向量 $v$，
$ F_(n)(v) := abs(⟨v,θ_n⟩)^2/norm(v)^2
 ≤ χ(v) 2^(-c n), quad c=561/162500. $
分数中的常数还取决于编码和误差估计。它与上文每一位控制提供的 $11/39$ 计量单位不同。

若 $norm(v-θ_n)≤ε<1$，目标到 $v$ 所在直线的距离也至多为 $ε$，故 $1-F_(n)(v)≤ε^2$。于是
#result("近似稳定子秩的条件下界")[$ χ_(ε)(θ_n) ≥ (1-ε^2) 2^((561n)/162500). $]
举例说，固定 $ε=1/2$，取 $n=3250$，指数为 $11.22$，下界超过 $3/4 dot 2^11=1536$。固定任何小于 1 的误差，右边最终都会超过 $n$ 的任意固定次幂。

#sub[本章结论与证明范围]
#scope("书内证明","s28.7",[几何比较])[给出单比特最优近似，引用三方标准形后推导网络代价，并在两条修正条件下得到项数下界。]
#scope("引用研究稿","s28.8",[任意长度的结论])[平面输入见文献 [1] 和文献 [22] 的外部输入 2.1。编码构造和推广见文献 [22] 第 3 至 7 节，尚待独立核验。这里用到复数情形，无须另造素数处的误差。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(28,1,false)[写出 $Y$，分别算出两个特征值对应的单位向量，核对表 28-1 的最后一行。]
#drill(28,2,false)[用 $x=0.56$ 算出 $W$ 的近似值。取 $h=78$，第 28.7 节的条件能否推出 $r>2^21$？]
#sub[概念辨析]
#drill(28,3,false)[说明三比特态 $(e_0 tensor e_0 tensor e_0+e_1 tensor e_1 tensor e_1)/sqrt(2)$ 的普通张量秩为 2，稳定子秩却为 1。]
#drill(28,4,false)[若把近似向量强制归一化，投影得到的最小距离公式还适用吗？对一个单位目标和一个指定方向重新计算。]
#sub[方法选择]
#drill(28,5,false)[若一直把两份分解先两两相乘，再按四点上的和估计收取 $r^2$ 项的费用，和第 28.6 节相比哪一个上界更好？]
#sub[独立证明]
#drill(28,6,false)[把第 28.7 节的 $1/2,1/4$ 分别改成 $a,b$，其中 $0≤a<1$，$b≥0$。找出能推出有限对数下界的条件，并写出下界。]
#drill(28,7,false)[给出 $χ(θ_(m+n))≤χ(θ_m)χ(θ_n)$ 的证明。由此能否直接把单比特的下界乘起来？]
#go(28)

// VOL4
#fresh()
#(head.update)("卷首问题")
= 第四卷　前沿研究选读 <vol4>
#sub[先从一个错误的代入开始]
在纸上写 $1+x+x^2+dots$。只要 $abs(x)<1$，它就等于 $1/(1-x)$。如果让 $x=-2$，右边是 $1/3$。左边呢？

先只取第一项，再取前两项、前三项，依次把取出的项相加。这些和叫作*部分和*。前五个是 $1,-1,3,-5,11$。它们离 $1/3$ 越来越远。用有限求和式检查，取到 $x^n$ 时与 $1/3$ 的差的绝对值为 $2^(n+1)/3$，它还在增大。

第 29 章教我们不把发散的级数当作收敛的来算。第 30 章却要在原级数的收敛域之外研究同一个函数。这两句话可以同时成立吗？读到第 30.2 节，先在图上标出 $-3/2$，再问哪个展开式能用。请顺便检查 $-2$ 在新圆盘的内部还是边界。

#sub[先读懂问题，再核查论证]
第 30.8、30.9 节接在一起，处理边界有无零点。第 31 章把一个偏离中线的假想零点变成计数上的条件。第 32 章要检查两条相反方向的估计，能否同时用在同一批对象上。

读第 29、30 章需要第一卷第 8 章的极限。第 31、32 章还会用到张量限制和第二卷的算术估计。第 33 章另起一个问题，可以接着第 24 章读，看看一个整数等式怎样变成射影直线上的三个标记。

#note[本卷沿文献 \[4\] 的有理数域情形讲解。做完一段反证，另列一张纸写出它借用了哪些定理。能从这些前提导出矛盾，与独立证明全部前提，是两项不同的工作。]

#start(29,[黎曼 ζ 函数与欧拉乘积])

请把 1、2、4、8 写在一张纸上，把 1、3、9、27 写在另一张纸上。从两张纸上各挑一个数，乘起来。你能凑出 36 吗？能凑出 30 吗？

36 很容易。第一张上圈 4，第二张上圈 9。30 却卡在了因子 5 上。把两排数都往后续写一百项，也找不到一个含有因子 5 的数。

现在把每张纸上的数都换成它的平方的倒数。刚才挑出来的两个数会给我们

$ 1/4^2 times 1/9^2=1/36^2=1/1296. $

若想得到 $1/36$，应该圈哪两个数？先把分母开平方，得到 6。再拆成 $2 times 3$，就知道要用 $1/2^2$ 和 $1/3^2$。

#sub[从两张纸增加到许多张]

给每个素数 $p$ 一张纸，从 $p^0=1$ 开始，按顺序写下它的各次幂。我们引用整数论的*算术基本定理*。它说，每个大于 1 的整数都能写成素数的乘积，除去排列顺序，写法唯一。没用到的素数，在它那张纸上圈 1。整数 1 就在每张纸上都圈 1。

这让人想试一件事。能不能把每张纸上的平方倒数先加起来，再把各张纸的和相乘，算出

$ 1+1/4+1/9+1/16+1/25+dots $

的值？要动手，就得弄懂两个省略号。每张纸上有无穷多项，这样的纸还有无穷多张。

#sec("29.2",[等比级数与部分和])

先拿素数 2 的那张纸。只取前四项，和是

$ 1+1/4+1/16+1/64=85/64. $

再加一项，数就变了。以后每加一项还要变一次。我们常说这串数的和是 $4/3$，究竟是哪一次加法得出了它？

一次也没有。把公比暂记成 $q$，加到 $q^k$ 为止，所得的数叫作*部分和* $S_k$。把它乘上 $q$，上下两行相减。

$ S_k&=1+q+dots+q^k, \
q S_k&=quad q+dots+q^k+q^(k+1), \
(1-q)S_k&=1-q^(k+1). $

如果 $|q|<1$，那么 $q^(k+1)$ 趋于零。想检查这一点，设 $0<|q|<1$，写成 $1/|q|=1+c$，其中 $c>0$。由二项式展开，$(1+c)^m>=1+m c$，所以 $|q|^m<=1/(1+m c)$。$q=0$ 时，从第一幂起就全是零。除以 $1-q$，就得到 $S_k$ 的极限 $1/(1-q)$。

#note[*级数的和*　任给 $epsilon>0$，都能找到整数 $K$，使每个 $k>=K$ 都满足 $|S_k-S|<epsilon$，就说级数收敛到 $S$。此时把 $S$ 叫作这个无穷级数的和。]

回到 $q=1/4$。把刚才的式子移一移，得到

$ 4/3-S_k=1/(3 dot 4^k). $

这正好能回答前面的问题。任意有限的 $k$ 都留着一点差距，却可以把差距压到任意小。若要求差距小于 $1/100$，试算 $k=2$ 和 $k=3$，前一次还差 $1/48$，后一次只差 $1/192$。

#sec("29.3",[调和级数与收敛判别])

算 $1+1/2+1/3+dots$ 时，若只看下一项，越加越少。要让部分和再涨 $1/2$，可以一次多加几项。从 $1/3$ 开始加两项，每项至少是 $1/4$，够了。从 $1/5$ 开始呢？再翻一倍试试。

$ (1/2)+(1/3+1/4)+(1/5+1/6+1/7+1/8)+dots $

看最后写出来的那组。四项都不小于 $1/8$，合计至少 $1/2$。往后的每一组都有同样的下界。这样加上一百组，光括号里就至少有 50。这个*调和级数*发散，尽管每一项都在趋近零。

#sub[给分母添一个指数]

把第 $n$ 项换成 $1/n^sigma$，其中 $sigma$ 是大于 1 的实数。仍看第 5 项到第 8 项。为了给出上界，把四个分母都减小到 $4^sigma$。整组的和就不超过 $4/4^sigma$。

一般地，从 $2^j+1$ 到 $2^(j+1)$ 共 $2^j$ 项，组和不超过

$ 2^j/(2^j)^sigma=(2^(1-sigma))^j. $

这些上界从 $j=0$ 开始，正好组成一个公比小于 1 的等比级数。加上第一项 1，就给出了所有部分和的一个上界。这里用了一个关于实数的基本性质。每个有上界的非空实数集都有最小上界。设部分和的最小上界为 $S$。给定 $epsilon>0$，$S-epsilon$ 已经不能作上界，故有某个部分和超过它。此后部分和只增不减，都在 $(S-epsilon,S]$ 里。这就证明了收敛。

取 $sigma=2$ 试试。从第 5 项往后所有组加起来，至多 $1/4+1/8+1/16+dots=1/2$。若 $sigma<=1$，各项不小于调和级数对应项，故发散。

#fresh()
#metadata(none)<ix-29.3-1>
#sub[多除一个对数，够不够]

从 $n=2$ 起考察 $a_n=1/(n ln n)$。先作个猜想。$ln n$ 虽然长得慢，到底也会超过任何固定数。把调和级数的第 $n$ 项除以它，会让和收敛吗？

从 $n=3$ 起，$a_n<1/n$。这只给了一个会发散的上界，帮不了我们。试着和平方倒数比。因 $ln n<n$，有 $a_n>1/n^2$。这次找到了一个会收敛的下界。两次都估错了方向。

#sub[能否用等比级数估计余项]

上一节只处理过公比固定的数列。公比每次都变也有办法。若从第 $N$ 项起总有 $a_(n+1)/a_n<=r<1$，逐次相乘就有

$ a_(N+j)<=a_N r^j. $

这些上界的和只有 $a_N/(1-r)$。于是原级数收敛。反过来，若从某项起每次的比都大于 1，各项连趋于零都做不到。因为若部分和 $S_n$ 有极限，则 $a_n=S_n-S_(n-1)$ 必趋于零。

#result("比值判别法")[正项级数的相邻项之比若趋于 $L<1$，取 $r=(L+1)/2$，充分靠后便能用上面的估计。若趋于 $L>1$，充分靠后每项都比前项大，级数发散。]

这里的 $r$ 为什么取成平均数？已知比值趋于 $L$，不能保证它总小于 $L$。我们只要在 $L$ 与 1 之间留一点余地就行。取 $epsilon=(1-L)/2$，当比值与 $L$ 的距离小于 $epsilon$ 时，它就小于 $L+epsilon=r$。

#fresh()
#metadata(none)<ix-29.3-2>
#sub[比值明明小于 1，为什么还不行]

代进去，有

$ a_(n+1)/a_n=n/(n+1) dot (ln n)/(ln(n+1)). $

两因子都小于 1。可惜我们需要把所有后来的比值压在*同一个*小于 1 的数下面。右边第二个因子的倒数是

$ (ln(n+1))/(ln n)=1+(ln(1+1/n))/(ln n) -> 1. $

第一个因子也趋于 1。不妨试一下 $r=0.8$。图中横坐标是 $n$，每个绿点的高度是相邻项之比。找出第一个高于橙线的点，然后想一想，把橙线移到 $0.99$ 能否解决问题。

#sketch(268,98,((17,88,250,88,gray),(17,88,17,6,gray),(17,12,244,12,ink),(17,36,244,36,warm)),((31,81.5,sea),(52,60.7,sea),(73,49.3,sea),(94,42.2,sea),(115,37.3,sea),(136,33.7,sea),(157,31.1,sea),(178,28.9,sea),(199,27.2,sea),(220,25.9,sea)),((4,6,[$1$]),(4,30,[$r$]),(250,82,[$n$]),(28,90,[$2$]),(112,90,[$6$]),(133,90,[$7$]),(216,90,[$11$])))
#figcap("图 29-1")[图中第一个高于 $0.8$ 的点在 $n=7$。无论选哪个 $r<1$，由极限的定义，比值最终总会超过它。]

这个麻烦有多普遍？$1/n$ 与 $1/n^2$ 的相邻项之比分别是 $n/(n+1)$ 和它的平方，极限也都是 1。这两个级数一个发散，一个收敛。可见比值的极限为 1 时，单靠它不能判定级数的敛散性。

还知道什么？$a_n$ 为正，又随 $n$ 递减。若把横坐标从整数补成实数，曲线 $y=1/(x ln x)$ 一路向下。我们能不能拿曲线下的面积去夹这些项的和？

#fresh()
#metadata(none)<ix-29.3-3>
#sub[把同一个长方形左右各放一次]

设 $f$ 在 $[2,+infinity)$ 上连续、非负、递减。要比较一项 $f(4)$ 与曲线下的面积，可以把它画成宽 1、高 $f(4)$ 的长方形。请先找到两图中相同的深色点 $(4,f(4))$。浅色长方形从点的左边移到右边，顶边与橙色曲线的上下关系怎样变？

#align(center,block(width:290pt,height:119pt,{
 for j in (0,1){
  let d=149pt*j
  place(top+left,dx:d+(48+30*j)*1pt,dy:62pt,rect(width:30pt,height:32pt,fill:pale,stroke:0.8pt+sea))
  for e in ((10,94,124,94),(18,95,18,5)){
   place(top+left,dx:d,line(start:(e.at(0)*1pt,e.at(1)*1pt),end:(e.at(2)*1pt,e.at(3)*1pt),stroke:0.7pt+gray))
  }
  for k in range(102){
   let y=t=>(94-3200/(40+t))*1pt
   place(top+left,dx:d,line(start:((18+k)*1pt,y(k)),end:((19+k)*1pt,y(k+1)),stroke:1.25pt+warm))
  }
  for k in range(4){
   place(top+left,dx:d+(15+30*k)*1pt,dy:98pt,text(size:9.5pt,str(k+2)))
  }
  place(top+left,dx:d+75pt,dy:59pt,circle(radius:3pt,fill:ink))
  place(top+left,dx:d+80pt,dy:43pt,text(size:9.5pt,[$f(4)$]))
 }
}))
#figcap("图 29-2")[从 3 到 4，曲线下的面积至少为 $f(4)$。从 4 到 5，至多为 $f(4)$。]

把 $4$ 换成任意整数 $n>=3$。我们用 $integral_a^b f(x) dif x$ 记曲线在 $a$ 到 $b$ 之间与横轴围成的面积。于是

$ integral_n^(n+1) f(x) dif x<=f(n)<=integral_(n-1)^n f(x) dif x. $

从 $n=3$ 加到 $N$，小面积接成大面积。

$ integral_3^(N+1) f(x) dif x<=sum_(n=3)^N f(n)<=integral_2^N f(x) dif x. $

#result("积分判别法")[把右端点一直往右推，若从 2 算起的面积有上界，部分和就有上界。若面积无限增长，扣掉 2 到 3 的一小块仍无限增长，部分和也发散。首项 $f(2)$ 不影响结论。]

#fresh()
#sub[面积该怎么算]

要给 $1/(x ln x)$ 凑出一个容易算的面积，先认出其中的 $1/x$。从 2 到 $b$，曲线 $1/x$ 下的面积是 $ln b-ln 2$。所以横坐标若换成 $u=ln x$，原来宽度与 $1/x$ 的乘积，恰好能合在一起变成新的宽度。

如果没学过换元，我们把这句话证出来。附录 B.3 的 $ln t<=t-1$ 分别用在 $t=b/a$ 和 $a/b$ 上。对 $0<a<b$，有

$ (b-a)/b<=ln b-ln a<=(b-a)/a. $

左、右两边是小区间上 $1/x$ 的低、高长方形面积。把 $[2,b]$ 分细，每段宽至多 $h$，所有高低面积之差至多 $h(1/2-1/b)$，因为相邻端点的高度相消。让 $h$ 趋于零，夹在中间的对数差就等于面积。

再乘上正的连续递减函数 $g(ln x)$。在 $[a,c]$ 内，$g(ln c)<=g(ln x)<=g(ln a)$。三边同乘正数 $1/x$，分别算面积，

$ g(ln c) integral_a^c 1/x dif x
<=integral_a^c (g(ln x))/x dif x
<=g(ln a) integral_a^c 1/x dif x. $

两边的积分都等于 $ln c-ln a$。乘回各自的高度，正好是新坐标中 $g(u)$ 的低、高长方形面积。新宽度至多 $(c-a)/a<=h/2$，总差同样趋于零。故

$ integral_2^b (g(ln x))/x dif x=integral_(ln 2)^(ln b) g(u) dif u. $

现在把 $g(u)=1/u$ 放进去，右边正好又是一道对数题。

#fresh()
#metadata(none)<ix-29.3-5>
#sub[回到最初那一题，再把一个指数改掉]

对 $b>2$，上一页给出

$ integral_2^b 1/(x ln x) dif x=ln(ln b)-ln(ln 2). $

面积能有多大？先指定一个数 $M>0$，倒过来解 $ln(ln b)=M+ln(ln 2)$。两边先取一次指数，得到 $ln b=e^M ln 2$。再取一次指数，得到 $b=2^(e^M)$。这样的 $b$ 使面积正好等于 $M$。所以面积无界。由积分判别法，$sum_(n=2)^infinity 1/(n ln n)$ 发散。

#sub[现在由你选方法]

若分母换成 $n(ln n)^2$，比值判别还值得做一遍吗？相邻项之比只把前面第二个因子改成了平方，极限必定仍是 1。先试刚才的面积。

$ integral_2^b 1/(x(ln x)^2) dif x=integral_(ln 2)^(ln b) 1/u^2 dif u. $

这次有个巧合。对任意 $0<a<c$，

$ (c-a)/c^2<=1/a-1/c=(c-a)/(a c)<=(c-a)/a^2. $

中间的差夹在低、高长方形之间。逐段相加再把分割变细，就得右边的积分为 $1/(ln 2)-1/(ln b)$。它始终不超过 $1/(ln 2)$，所以这一次级数收敛。

#note[遇到阶乘，先看相邻两项相除能消掉什么。遇到 $1/n$ 乘以 $ln n$ 的幂，先想成面积，试用 $u=ln x$。这两条是选择起点的线索。下笔后仍得检查比值极限，或检查正性、连续性和单调性。]

如果不想换元，还能按 $2^j$ 分组吗？请把这个问题留给章末的独立证明。

// HISTORY 29
#fresh()
#metadata(29)<hist29>
#metadata(29)<p29>
#story([人物　·　第 29 章],[星期六下午去问伯努利],1)

欧拉最初的数学课，是父亲在家里给他上的。父亲是位牧师，年轻时在巴塞尔大学学神学，也去听过雅各布·伯努利的数学课。等到儿子进了同一所大学，站在数学讲台上的，恰好是雅各布的弟弟约翰。

欧拉后来在自述中记下了他们怎样上课。约翰很忙，没空单独给他讲课，便建议他自己去啃艰深的数学书。碰到想不通的地方，可以在星期六下午带到家里来问。过了几十年，欧拉还记得这种学法的好处。有时老师讲通了一个疑问，旁的十个疑问也就跟着解开了。

假如今天是星期五，你翻到了哥哥雅各布留下的一个问题。把石子排成三角形，第一排一颗，第二排两颗，依次往下排。总数是 $1,3,6,10,dots$。雅各布会把这些数的倒数一直加下去，求出准确的和。分母换成正方形里的石子数 $1,4,9,16,dots$，他却只得到了范围，还在文章里请读者帮忙。

先把两种图形都画四排。三角形里有十颗，正方形里有十六颗。把两份一样的三角形拼成一个长方形，第一串数的第 $n$ 项就是 $n(n+1)/2$。现在试着拆分，

$ 2/(n(n+1))=2/n-2/(n+1). $

一路相加，只剩 $2-2/(n+1)$，极限为 2。从第二项起，正方形的石子数更多，倒数更小。这些倒数全是正数，加起来也就有了一个有限的和。

明天下午若只能问一个问题，你打算把哪一步圈起来？当年写文章求助的雅各布去世时，欧拉还没出生。后来给出答案的，正是约翰家里这位星期六的客人。

#cap[#link("https://euler-2007.ch/doc/EulerLec.pdf#page=5")[高奇，欧拉自述与师承，第 4 至 5 页]　#link("https://www.ams.org/bull/2013-50-04/S0273-0979-2013-01423-X/S0273-0979-2013-01423-X.pdf#page=14")[拉加里亚斯，雅各布的求和问题，第 540 页]]

#fresh()
#metadata(29)<eu1>
#story([数学史　·　第 29 章],[欧拉少加了多少项],1)

巴塞尔问题问的是，所有正整数的平方倒数加起来，究竟等于多少？第 29.3 节的分组已经能保证有一个有限的答案。现在借你一张只容得下十行级数的纸，想把误差压到万分之一以内，够用吗？

把所求的和记作 $S$。先老老实实加到 $1/10^2$。余下的每一项都大于 $1/(n(n+1))=1/n-1/(n+1)$。从第十一项开始，一直加到第 $M$ 项，中间的数成对消去，只剩 $1/11-1/(M+1)$。让 $M$ 增大，单是没写下来的那一截，合起来就至少有 $1/11$。

欧拉在 1731 年写的一篇论文里换了一种加法。用今天的符号写，他得到下式。这里引用他的等式，请你负责检查它能节省多少工夫。

$ S=(ln 2)^2+sum_(n=1)^infinity 1/(2^(n-1)n^2). $

请照旧只写十行。第一行仍是 1，第二行只剩 $1/8$，第三行只剩 $1/36$。请留意 $2^(n-1)$ 这个新因子。从一行写到下一行，光是它就能使这一项缩到原来的一半，原先那个平方因子还能让它再小一点。从第十一行起，把每个 $n^2$ 都换成 121，尾巴就被放大成等比级数，和为

$ 1/(121 dot 2^10) dot 1/(1-1/2)=1/61952. $

只算级数这一笔，十行已经够用。若还要报出小数，另给 $ln 2$ 的近似留一点误差。再看原来的加法，同样估计尾巴的下界，哪怕写满九千行也还不够。算得这么快，能不能从小数中看出精确的和？试把所得的数乘以 6 再开平方。若手边有计算器，你会看到一个熟悉的开头。下一页再来看它为什么会出现。

#cap[#link("https://scholarlycommons.pacific.edu/euler-works/20/")[欧拉，论文 E20]　#link("https://www.ams.org/bull/2013-50-04/S0273-0979-2013-01423-X/S0273-0979-2013-01423-X.pdf#page=15")[拉加里亚斯，欧拉的求和工作，第 541 页]]

#fresh()
#metadata(29)<eu2>
#story([数学史　·　第 29 章],[正弦的零点与平方倒数有什么关系],1)

1735 年，欧拉给出了巴塞尔问题的答案。论文在 1740 年刊出。跟着其中一种办法走几步，你就能看出圆周率为什么会来。先请你做一道多项式题，只求下式中 $x^2$ 的系数。

$ (1-x^2)(1-x^2/4)(1-x^2/9). $

从两个括号各挑一个平方项，次数就太高了。所以只许从一个括号中挑平方项，别处全拿 1。答案恰是 $-(1+1/4+1/9)$。再添一个括号 $1-x^2/16$，系数就会多出我们要的下一项，连同前面的负号。

要是有个熟悉的函数，正好能把这些括号全装进去呢？每个括号的零点都是一对相反的整数。换成弧度看，$sin(pi x)$ 正好在整数处为零。它多了原点这个零点。除以 $pi x$，再把原点的值补成 1，欧拉的想法就可以写成

$ (sin(pi x))/(pi x)=(1-x^2)(1-x^2/4)(1-x^2/9) dots $

这里先借用正弦的展开式，开头是 $sin u=u-u^3/6+dots$。代入 $u=pi x$，再除以 $pi x$，得到左边开头两项是 $1-(pi^2/6)x^2$。若右边也准许像刚才一样读系数，就有 $S=pi^2/6$。

请在这个“若”字下面画线。给左边再乘始终为正的 $e^(x^2)$，所有零点都保留，原点的值仍为 1，二次项系数却增加了 1。因为指数函数在这里的展开以 $1+x^2$ 开头，新增的平方项还能和旧式的常数项相乘。单凭零点和原点的值，怎么能排除这个新函数？要把这个发现写成严格证明，还得证明正弦的无穷乘积公式，并说明怎样取出系数。

#cap[#link("https://scholarlycommons.pacific.edu/euler-works/41/")[欧拉，论文 E41]　#link("https://www.ams.org/bull/2013-50-04/S0273-0979-2013-01423-X/S0273-0979-2013-01423-X.pdf#page=15")[拉加里亚斯，巴塞尔问题的推导与缺口，第 541 至 542 页]]
// ENDHISTORY

#sec("29.4",[复数的模、共轭与除法])

平方倒数都是正数，和当然大于零。本章要研究一个问题。若保留每一项的大小，按照一定的规律改变它的方向，这些项能否恰好抵消？要一边相加，一边保留本章开头的乘法规则，得先学会在平面上乘两个数。

实轴上的数乘 $-1$，方向就转了半圈。如果希望乘某个数 $i$ 能逆时针转四分之一圈，那么连续乘两次 $i$，结果应当和乘 $-1$ 相同。我们就规定 $i^2=-1$。把 $x+i y$ 这样的数叫作*复数*，其中 $x,y$ 都是实数。横坐标 $x$ 是实部，纵坐标 $y$ 是虚部。例子 $2+i$ 的虚部是 1。加法按坐标分别相加，乘法用分配律展开，遇到 $i^2$ 就换成 $-1$。用箭头表示它，起点放在原点，终点就在 $(2,1)$，长度是 $sqrt(5)$。

先算 $(2+i)(2-i)$。把括号乘开，两个含 $i$ 的一次项相消，剩下 $4-i^2=5$。这和刚才的长度有什么关系？

对 $z=x+i y$，把箭头沿实轴翻到另一边，得到*共轭复数* $overline(z)=x-i y$。把箭头的长度叫作*模*，记成 $|z|$。勾股定理给出

$ z overline(z)=x^2+y^2=|z|^2. $

#sub[用乘法检查除法]
要找一个数，乘 $2+i$ 后得到 1。刚算过乘 $2-i$ 会得到 5，于是把它缩小到五分之一就行。

$ 1/(2+i)=(2-i)/5=2/5-i/5. $

一般地，若 $z!=0$，就有 $1/z=overline(z)/|z|^2$。这根新箭头有多长？翻过去时长度不变，再除以长度的平方，剩下原来长度的倒数。

#note[把 $y$ 取成 0 试一下。$|x|=sqrt(x^2)$，正好是学过的绝对值。相同的符号在实轴上仍给出熟悉的答案。]

#sec("29.5",[复数乘法与旋转])

用 $i$ 乘刚才的数 $2+i$，得到 $-1+2i$。图中横轴是实轴，纵轴是虚轴。先从原点沿绿色线段走到原来的点，再看橙色线段指向哪个象限。两条线段长度变了吗？它们的夹角是多少？

#sketch(253,103,((18,75,220,75,gray),(114,98,114,2,gray),(114,75,178,43),(114,75,82,11,warm)),((178,43,sea),(82,11)),((184,34,[$2+i$]),(32,7,[$-1+2i$]),(103,81,[$0$]),(223,71,[实]),(120,0,[虚])))
#figcap("图 29-3")[横、纵坐标从 $(2,1)$ 变成 $(-1,2)$。两根箭头长度相等，夹角是直角。]

一般地，$(x+i y)i=-y+i x$，正好把箭头逆时针转一个直角。可以先看两个坐标轴上的单位向量，$(1,0)$ 变成 $(0,1)$，$(0,1)$ 变成 $(-1,0)$。把它们的 $x$ 倍和 $y$ 倍相加，就得到上式。要转任意角，先写出单位圆上指向角 $a$ 的箭头 $u(a)=cos a+i sin a$。把两根单位箭头相乘。

$ u(a)u(b) &= cos a cos b - sin a sin b \
&quad +i(sin a cos b+cos a sin b) \
&=u(a+b). $

末行用了和角公式。乘法能把角度相加，这使我们想到指数。约定 $e^(i a)=u(a)$，角度用弧度计。譬如 $e^(i pi/2)=i$，再乘一次，$e^(i pi)=-1$。

任何非零箭头都可以写成 $r u(a)$，其中 $r>0$ 是长度。两根这样的箭头相乘，长度相乘，角度相加。写出角度时可以增减任意个整圈，因为 $u(a+2 pi)=u(a)$。

#sec("29.6",[复数次幂与黎曼 ζ 函数])

回到素数 2 那张纸。这次每向右走一格，就把箭头缩到四分之一，再顺时针转一个直角。这样写出的前四项是

$ 1, quad -i/4, quad -1/16, quad i/64. $

怎样给每个整数 $n$ 选一个转角 $theta(n)$，使两个整数相乘时转角相加？我们学过的对数恰有 $ln (a b)=ln a+ln b$。于是试取 $theta(n)=-t ln n$，实数 $t$ 可以调节转动的方向和快慢。

为了把长度和角度写进一个公式，取复数 $s=sigma+i t$，其中 $sigma,t$ 为实数。记 $"Re" s=sigma$，$"Im" s=t$。对实数 $a,b$ 约定 $e^(a+i b)=e^a e^(i b)$。借用 $n=e^(ln n)$，对每个正整数 $n$ 定义

$ n^(-s)=e^(-s ln n)=n^(-sigma)e^(-i t ln n). $

长度是 $n^(-sigma)$，转角是 $-t ln n$。要让底数每翻一倍就顺时针转直角，解 $-t ln 2=-pi/2$，得 $t=pi/(2 ln 2)$。再取 $sigma=2$，把 $n=1,2,4,8$ 依次代入，开头那四根箭头就都回来了。

现在把 $n$ 换成 $a b$，其中 $a,b$ 是正整数。因为 $ln(a b)=ln a+ln b$，转过的角恰好相加，长度又恰好相乘。所以

$ (a b)^(-s)=a^(-s)b^(-s). $

#note[在 $sigma>1$ 时，把所有正整数对应的箭头加起来，定义*黎曼 $zeta$ 函数*
$ zeta(s)=sum_(n=1)^infinity n^(-s). $
取 $s=2$ 就回到本章第一页的平方倒数和。]

接下来要证明，在这个范围内，级数的部分和确实有极限。

#sec("29.7",[绝对收敛与重排])

把上一节的箭头依次首尾相接。说这串箭头的和等于 $w$，意思是给定任意半径 $epsilon>0$，从某一项起，所有部分和的终点都落在以 $w$ 为圆心、以 $epsilon$ 为半径的开圆盘里。

#sub[越走越小的步子能保证有终点吗]

先沿实轴正方向走，步长依次为 $1,1/2,1/3,dots$。步长趋于零，调和级数却发散。若把偶数步掉转方向呢？把相邻的两步合起来，得到

$ (1-1/2)+(1/3-1/4)+(1/5-1/6)+dots. $

第 $k$ 对的和为 $1/((2k-1)2k)$，正且不超过 $1/(2k^2)$。由于平方倒数和收敛，偶数步的终点有极限。多走一步只相差 $1/(2k+1)$，奇数步也趋向同一极限。

两趟的总路程都没有上限，第二趟却有确定的终点。可见只凭总路程无穷，无法判定终点是否趋于一点。反过来，总路程有限时，能否连方向都不看，就断定有极限？

例如 $s=2+i$ 时，第 $n$ 步长 $1/n^2$。走完前十步，今后的路加起来也不超过

$ sum_(n=11)^infinity 1/(n(n-1))=1/10, $

因为每项可拆成 $1/(n-1)-1/n$。把 10 改成任意 $N$，剩下的路程就不超过 $1/N$。这个估计虽没说终点在哪里，却限制了以后任意两个终点之间的距离。

#fresh()
#metadata(none)<ix-29.7-1>

两根箭头怎样相加？把第二根的起点接在第一根的终点上。首尾直线距离不超过这两段路程之和，写成式子就是三角不等式 $|z+w|<=|z|+|w|$。

把前 $N$ 根箭头的和记作 $S_N$。如果把长度全部加起来得到一个有限数，就称级数*绝对收敛*。第 29.3 节给出，$sigma>1$ 时 $sum n^(-sigma)$ 收敛。记第 $N$ 项之后的长度总和为 $R_N$。对每个 $M>N$，

$ |S_M-S_N|<=sum_(n=N+1)^M n^(-sigma)<=R_N. $

$R_N$ 趋于零。也就是说，走得足够久以后，任意两个后来的终点都挨得很近。它们的横坐标、纵坐标各自也有这个性质。由实数的完备性，两列坐标各有极限，于是箭头的和有了确定的终点。

#sub[按素因子重新排列会改变和吗]
欧拉乘积要按素因子来列举整数。这样 8 很可能排在 5 前面。设把正整数重新排列，每个数恰好出现一次。只要原来前 $N$ 项都已经出现，其余接上的箭头无论有多少，总长度都不超过 $R_N$。所以新部分和离 $S_N$ 至多 $R_N$，原来的极限离 $S_N$ 也至多 $R_N$。两者相距至多 $2R_N$。

想把误差压在 $epsilon$ 内，先挑 $N$ 使 $R_N<epsilon/2$，再等那 $N$ 根都出现就行。如果只有原级数收敛，还不能照搬这个证明。关键一步用到了余项的模之和很小，单凭余项之和的模很小推不出这一点。

#sec("29.8",[从唯一分解到欧拉乘积])

以下设 $sigma>1$。先只用素数 2、3，各取前三项。把积展开后，有没有重复的项？看下表，左列列出 2 的幂，首行列出 3 的幂。相交的格子只填乘积 $n$，它代表一项 $n^(-s)$。先找出 $n=6$ 和 $n=36$ 的格子。

#align(center,table(columns:4,inset:(x:12pt,y:4pt),stroke:none,fill:(x,y)=>if y==0 or x==0 {pale},[$times$],[1],[3],[9],[1],[1],[3],[9],[2],[2],[6],[18],[4],[4],[12],[36]))

九个底数各不相同。若 $s=2$，中间的 6 给出 $1/36$，右下角的 36 给出 $1/1296$。

固定整数 $N>=2$，记 $A_N$ 为只含 $p<=N$ 这些素因子的正整数全体，1 也算在内。取 $N=3$，8 属于 $A_3$，5 却不属于。怎样把 8 补进上表？要再给 2 的括号加一项。

先让素数的个数保持不变。每个括号写到 $p^(-k s)$。由唯一分解，展开没有重复。$A_N$ 中漏掉的数必有一个素因子的指数至少为 $k+1$，故至少为 $2^(k+1)$，所漏各项的模之和至多 $R_(2^(k+1)-1)$。让 $k$ 增大，这个尾和趋于零。

公比 $q=p^(-s)$ 满足 $|q|=p^(-sigma)<1$，所以 $|q^(k+1)|$ 趋于零，29.2 节的等比求和公式仍成立。有限个括号的极限可以相乘，得到

$ E_N (s)=product_(p<=N) 1/(1-p^(-s))=sum_(n in A_N) n^(-s). $

现在才让 $N$ 增大。若 $n$ 不在 $A_N$ 中，它必有一个素因子大于 $N$，故 $n>N$。于是 $|zeta(s)-E_N (s)|<=R_N$。取极限就得到*欧拉乘积*，见文献 5。

$ zeta(s)=product_p (1-p^(-s))^(-1), quad "Re" s>1. $

#fresh()
#metadata(none)<ix-29.8-1>
#sub[可以把两次取极限并成一次吗]

刚才先把每张纸续写到底，再一张张添纸。这回，给你一条不同的规矩。第 $N$ 步把所有 $p<=N$ 的纸都铺开，每张只写到 $p^N$。这样做会不会漏掉一些数，最终得到另一个答案？

取 $N=3$，仍用 2 的幂标行，3 的幂标列，表内填乘积。左图每张写到平方，右图写到三次方。浅色格标出 1、2、3。请找出右图比左图多出的最小整数。右图是否已经包括从 1 到这个数的所有整数？

#align(center,grid(columns:(auto,auto),column-gutter:26pt,align:horizon,
table(columns:3,inset:6pt,stroke:0.5pt+gray,fill:(i,j)=>if i+j<=1 {pale},[1],[3],[9],[2],[6],[18],[4],[12],[36]),
table(columns:4,inset:6pt,stroke:0.5pt+gray,fill:(i,j)=>if i+j<=1 {pale},[1],[3],[9],[27],[2],[6],[18],[54],[4],[12],[36],[108],[8],[24],[72],[216])))
#figcap("图 29-4")[新增的最下一行和最右一列共 7 个数，最小的是 8，最大的是 216。]

两张表都没有 5，因为第 3 步根本没有素数 5 的纸。所以不能拿右下角那个数来估误差。

换个问法。每个 $n<=N$ 都算进去了吗？若 $p^a$ 整除 $n$ 且 $a>=1$，那么 $p<=N$，又有 $a<=2^a<=p^a<=N$。所以每个素因子都选到了，所需的指数也没有超过 $N$。

第 $N$ 步的有限和漏掉的项，长度合计至多 $R_N$。所以新办法也趋于 $zeta(s)$。对于绝对收敛的级数，每一步可以选取不同的有限项求和。只要前面任意指定的有限段从某一步起一直都在，就有相同的和。

#sec("29.9",[无穷乘积与非零性])

$zeta(s)$ 能不能等于零？有人看了一眼欧拉乘积，说每个因子都不等于零，这个问题就解决了。先试试把 $1/2$ 连乘 $N$ 次。每次相乘结果都大于零，让 $N$ 一直增大，极限却就是零。

我们需要一个正数，所有 $|E_N (s)|$ 都不低于它。倒过来想，给倒数找一个统一的上界也行。

固定 $sigma>1$。用三角不等式估计每个因子，$|1-p^(-s)|<=1+p^(-sigma)$。又因为 $(1+x)(1-x)=1-x^2<=1$，在 $0<=x<1$ 时有 $1+x<=1/(1-x)$。接下来只需逐项相乘。

$ 1/abs(E_N (s)) &=product_(p<=N) |1-p^(-s)| \
&<=product_(p<=N) (1+p^(-sigma)) \
&<=E_N (sigma)<=zeta(sigma). $

最后为何可以直接比较大小？这一次代入的是实数 $sigma$，展开以后的项都是正数。有限乘积少算了一些正项，因此不超过全体正项的和。

取倒数。每个 $|E_N (s)|$ 都至少是 $1/zeta(sigma)$，而 $E_N (s)$ 收敛到 $zeta(s)$。由三角不等式，两者的模之差的绝对值也趋于零。下界在取极限后依然成立。若极限比这个下界小，充分靠后的模就也会比它小，与估计矛盾。

#note[$ |zeta(sigma+i t)|>=1/zeta(sigma)>0 quad (sigma>1). $]

选定实部以后，这个下界对所有虚部都有效。若把 $sigma$ 降到 1，右边用来估大的级数已经发散。边界上究竟有没有零点，还要另外证明。

#sec("29.10",[综合练习　整条直线的估计])

固定 $sigma=2$，$t$ 随你选。请画出一个圆环，让所有 $zeta(2+i t)$ 都落在里面。

三角不等式给出外圈的半径 $zeta(2)$，上一节给出内圈的半径 $1/zeta(2)$。这两个数还可以用分数来估。对 $n>=2$，有

$ 1/n^2<1/((n-1)n)=1/(n-1)-1/n. $

从 2 加到 $N$，右边只剩 $1-1/N$。单是 $n=2$，左边已经比右边少 $1/4$，所以补上首项 1 并取极限，得到 $zeta(2)<=7/4$。因此

$ 4/7<=|zeta(2+i t)|<=7/4. $

在复平面上，以原点为圆心，按同一比例画出两个圆。请看浅色区域包括哪些点，能否再排除其中一部分？

#align(center,block(width:295pt,height:151pt,{
 place(top+left,dx:54pt,dy:5pt,circle(radius:70pt,stroke:0.9pt+sea,fill:pale))
 place(top+left,dx:(124pt-160pt/7),dy:(75pt-160pt/7),circle(radius:160pt/7,stroke:0.9pt+warm,fill:white))
 place(top+left,line(start:(35pt,75pt),end:(217pt,75pt),stroke:0.5pt+gray))
 place(top+left,line(start:(124pt,0pt),end:(124pt,151pt),stroke:0.5pt+gray))
 place(top+left,dx:121.5pt,dy:72.5pt,circle(radius:2.5pt,fill:ink))
 place(top+left,line(start:(124pt,75pt),end:(194pt,75pt),stroke:1pt+sea))
 place(top+left,line(start:(124pt,75pt),end:(124pt,75pt-160pt/7),stroke:1pt+warm))
 place(top+left,dx:157pt,dy:54pt,text(size:10pt,[$7/4$]))
 place(top+left,dx:128pt,dy:55pt,text(size:10pt,[$4/7$]))
 place(top+left,dx:110pt,dy:79pt,text(size:9pt,[$0$]))
 place(top+left,dx:208pt,dy:85pt,text(size:9pt,[实轴]))
 place(top+left,dx:211pt,dy:26pt,text(size:10pt,fill:sea,[浅色部分\ 含两条圆周]))
}))
#figcap("图 29-5")[所有取值都在浅色圆环内，含边界。反过来，圆环内的点未必都能取到。]

还有个更简单的问题。能不能让终点跑到虚轴左边？第一项 1 指向正右方，后面的箭头即使全向左拉，总长度也至多是 $7/4-1=3/4$。所以实部至少为 $1/4$。再把圆环左边的一大片划掉，剩下的范围就更小了。

#fresh()
#tag[第 29 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("引用","c29",[29.1 唯一分解])[整数的素因数分解存在且唯一。此处用来核对欧拉乘积中每一项的出现次数。]

#scope("书内证明","s29.2",[29.2–3 级数判别])[从部分和出发证明等比求和、比值判别及递减正函数的积分判别。比值极限为 1 时须另作判断。]

#scope("书内证明","s29.4",[29.4–7 复数与收敛])[由复数乘法计算模与转角，以绝对值的尾和控制换序。用到实数的完备性。]

#scope("书内证明","s29.8",[29.8–10 欧拉乘积])[在实部大于 1 时，由唯一分解和绝对收敛导出乘积公式，再由有限乘积估计证明非零性。不能直接取到边界。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(29,1,false)[从 $1$ 加到 $(-1/3)^k$，求前 $k+1$ 项的和。怎样选最小的 $k$，使它离极限不足 $1/100$？]
#drill(29,2,false)[求 $(3-i)/(1+2i)$，再用分子和分母的模检查答案。在图上把商乘以 $i$，新点在哪里？]
#drill(29,3,false)[取 $N=3$，两个素数括号各留到二次幂，求这九项在 $s=2$ 时的和。它与 $E_3 (2)$ 差多少？]
#drill(29,4,false)[取 $s=2+i pi/(2 ln 2)$。只加 $n=1,2,4,8,dots$ 对应的所有项，求结果的实部、虚部和模。]

#fresh()
#sub[概念辨析]
#drill(29,5,false)[由部分和收敛证明通项趋于零。反过来成立吗？用本章的一个级数说明。]
#drill(29,6,false)[知道 $0<a_n<=1/n$，能否断定级数 $sum_(n=1)^infinity a_n$ 收敛？再知道 $a_n>=1/n^2$ 呢？若要用比较法证明发散，应该寻找什么样的界？]
#drill(29,7,false)[设 $a_(n+1)<a_n$ 且 $a_n>0$。为什么不能立刻把后面的项压在一个收敛的等比级数下面？写出一个足够的附加条件。]
#drill(29,8,false)[有同学想用 $E_3 (s)$ 代替 $zeta(s)$ 的前三项。试在 $s=2$ 比较大小。换成复数时，哪一步推理失效？]

#sub[方法选择]
#drill(29,9,false)[考察 $sum_(n>=1) n^2/2^n$ 与 $sum_(n>=1) 2^n/n!$。分别挑一种判别法，说明为什么省事，并判定收敛性。]
#drill(29,10,false)[从 $n=2$ 起，判别 $sum 1/(n sqrt(ln n))$。先预判比值法能否给出答案，再实际选一种方法。]
#drill(29,11,false)[不管 $t$ 怎么选，把 $zeta(2+i t)$ 的级数截到第几项就能保证误差的模不超过 $1/500$？给出一个够用的项数，再说明把级数换成 $E_N$ 时相同的 $N$ 为何仍够用。]

#sub[独立证明]
#drill(29,12,false)[设 $sigma>1$，$N$ 为正整数。试着不分组，直接用积分判别给出 $sum_(n>N) n^(-sigma)$ 的上界和下界。可用 $integral_a^b x^(-sigma) dif x=(a^(1-sigma)-b^(1-sigma))/(sigma-1)$。]
#drill(29,13,false)[不用积分，重新判别第 29.3 节分母为 $n ln n$ 与 $n(ln n)^2$ 的两题。能否顺便解决 $n(ln n)^a$、$a>0$ 的一般情形？]
#drill(29,14,false)[在 $sigma>1$ 时，证明 $|zeta(sigma+i t)|>=zeta(2sigma)/zeta(sigma)$。先把 $1+x$ 写成两个差的商。新界比第 29.9 节强在哪里？]
#go(29)

#start(30,[解析延拓与临界带])

请把 $s=1/2$ 代进上一章定义 $zeta(s)$ 的级数。你会写出

$ 1+1/sqrt(2)+1/sqrt(3)+1/2+dots $

每一项都不小于调和级数的对应项，所以部分和趋于正无穷。可是，本章还要证明 $zeta(1/2)<0$。这里的负数是怎样算出来的？

先把这道题缩小一点。取函数 $f(z)=1/(1-z)$。在 $|z|<1$ 的圆内，上一章给了我们一条计算它的公式。

$ f(z)=1+z+z^2+z^3+dots $

请代入两次 $z$。代入 $1/2$ 时，左边的分式给出 2，右边的部分和也趋于 2。代入 2 时，左边的分式给出 $-1$。右边加到第 $k$ 次幂却有 $2^(k+1)-1$，没有有限极限。

我们希望算出 $z=-3/2$ 处的函数值。这个点在原圆盘的左边，能否把展开中心也往左移，让新级数的收敛范围包含这个点？先试旧中心和左端点的中点 $-1/2$。令 $w=z+1/2$，则

$ 1/(1-z)=1/(3/2-w)=2/3 dot 1/(1-2w/3). $

右端又能用等比级数了。只要 $|w|<3/2$ 就可以。不过，换了中心，半径也变了。要判断新级数是否适用，就得同时考察中心和半径。

#sec("30.2",[幂级数与解析延拓])

换中心能把 $-3/2$ 包含进来吗？先在实轴上找到它，再比较它到两个圆心的距离。橙圈以 0 为中心，半径为 1。绿圈以 $-1/2$ 为中心，半径为 $3/2$。横纵两轴的单位长度相同。

#align(center,block(width:302pt,height:225pt,{
 place(top+left,dx:36pt,dy:11pt,circle(radius:102pt,fill:pale,stroke:1.2pt+sea))
 place(top+left,dx:104pt,dy:45pt,circle(radius:68pt,fill:rgb("#ffefe3"),stroke:1.2pt+warm))
 place(top+left,line(start:(12pt,113pt),end:(290pt,113pt),stroke:0.7pt+ink))
 place(top+left,line(start:(172pt,0pt),end:(172pt,222pt),stroke:0.7pt+ink))
 for a in ((36,[$-2$]),(70,[$-3/2$]),(104,[$-1$]),(138,[$-1/2$]),(172,[$0$]),(240,[$1$])){
  let p=a.at(0)
  place(top+left,dx:p*1pt-2.7pt,dy:110.3pt,circle(radius:2.7pt,fill:if p==70 {sea} else {ink}))
  place(top+left,dx:p*1pt-15pt+(if p in (36,104,172) {-8pt} else if p==240 {8pt} else {0pt}),dy:121pt,box(width:30pt,align(center,text(size:9pt,a.at(1)))))
 }
 place(top+left,dx:52pt,dy:84pt,text(size:9pt,weight:"bold",fill:sea,[目标]))
 place(top+left,dx:110pt,dy:95pt,text(size:9pt,[新中心]))
 place(top+left,dx:177pt,dy:95pt,text(size:9pt,[旧中心]))
 place(top+left,dx:248pt,dy:90pt,text(size:9pt,[内切点]))
 place(top+left,dx:70pt,dy:40pt,text(size:9pt,fill:sea,[新盘]))
 place(top+left,dx:149pt,dy:157pt,text(size:9pt,fill:warm,[旧盘]))
 place(top+left,dx:276pt,dy:118pt,text(size:9pt,[实轴]))
 place(top+left,dx:177pt,dy:2pt,text(size:9pt,[虚轴]))
}))
#figcap("图 30-1")[橙色部分也属于新盘。两圆周在 1 处内切，圆周上的点不计入各自的开圆盘。]

先从 0 量，目标离它 $3/2$，超出半径 1。再从 $-1/2$ 量，只隔 1，确实落在半径 $3/2$ 的圆内。因此新级数在这里收敛。

为什么整个旧盘都在新盘里？对每个 $|z|<1$ 的点，三角不等式给出 $|z+1/2|<=|z|+1/2<3/2$。两中心相距 $1/2$，恰好等于半径之差。实轴上的 1 到两中心的距离都等于各自半径，正是共同的边界点。

#fresh()
#metadata(none)<ix-30.2-1>
#sub[换中心时，哪里看得出该向左移]

先选实数 $a$ 作中心，把 $z$ 写成 $a+w$。要在旧盘里动手，先要求 $-1<a<1$。把常数项提出，

$ 1/(1-z)=1/(1-a) dot 1/(1-w/(1-a)). $

新公比是 $w/(1-a)$，模小于 1 才能求和。新盘的半径恰好等于中心到分母的零点 1 的距离。实轴上能用的部分是

$ a-(1-a)<z<a+(1-a), quad "即" quad 2a-1<z<1. $

要使左端点小于 $-3/2$，需 $2a-1<-3/2$，即 $a<-1/4$。图中每行的粗线段表示一个收敛区间。沿竖线自上而下看，目标何时落入区间内部？

#sketch(274,92,((35,16,239,16,gray),(35,47,239,47,gray),(35,78,239,78,gray),(103,16,239,16,warm),(69,47,239,47,ink),(35,78,239,78,sea),(69,4,69,86,gray)),((171,16,warm),(154,47,ink),(137,78,sea)),((1,9,[$0$]),(1,40,[$-1/4$]),(1,71,[$-1/2$]),(249,9,[$1$]),(249,40,[$1$]),(249,71,[$1$]),(72,0,[$-3/2$])))
#figcap("图 30-2")[左栏和各行的圆点都表示中心。三段的右端点都是 1，两端均不取。]

中间一行在目标处恰好取到公比 $-1$，仍然发散。末行取 $a=-1/2$，得 $w=-1$，公比为 $-2/3$。于是

$ 2/3 (1-2/3+4/9-dots)=2/3 dot 1/(1+2/3)=2/5. $

直接代入分式也得到 $2/5$。两条级数在公共部分都等于同一个分式，新的那条还给出旧盘以外的值。

#fresh()
#metadata(none)<ix-30.2-2>
#sub[为什么不能把圆外的值随手补上]

假设在旧盘内照旧求和，盘外一律取 7。这也定义了一个函数。可是，在 $-1$ 附近，盘内的函数值趋于 $1/2$，盘外的函数值却是 7。这样的扩充连连续性也保持不了。我们要求每个新点附近都像原来一样，可以用一条收敛的级数计算。

复平面上的开集，指它的每一点都能作一个小圆盘的中心，整个小圆盘仍在集合里。如果在开集内任取一点 $a$，都能找到 $r>0$，使 $|z-a|<r$ 时有收敛的展开式

$ f(z)=c_0+c_1 (z-a)+c_2 (z-a)^2+dots, $

就称 $f$ 在这里*解析*。这样的级数叫作以 $a$ 为中心的幂级数。把解析函数扩展到更大的开集，保留原来的值，而且处处仍解析，叫作*解析延拓*。

#note[*唯一性定理*　在同一个连通开集上，两个解析函数只要在一小块开圆盘里相等，就处处相等。这里的连通，可以理解为任意两点都能在集合内用一条折线连起来。证明见本节末尾。]

因此只要延拓到了同一个连通区域，就不能随意指定新点的值。唯一性还没告诉我们，延拓究竟能走多远。

保留整个新盘，另在远处另画一个互不相连的盘。旧盘的资料能决定远处盘上的函数吗？在远处任选常数 7 或 8 都解析。这说明定理中的连通条件有它的用处。

#fresh()
#metadata(none)<ix-30.2-3>
#sub[为什么写成幂级数就能保证连续]

若 $f(a+h)=c_0+c_1 h+c_2 h^2+dots$ 在 $|h|<r$ 内成立，取 $h=0$ 得 $f(a)=c_0$。让 $h$ 趋于 0，后面每一项都趋于零。能断定它们加起来也趋于零吗？先试一个不带幂的例子。

把 $n$ 个 $1/n$ 加起来，后面补上无穷多个零。第 $j$ 个位置的数在 $n>=j$ 以后都是 $1/n$，确实趋于零。可是每一排数的和都等于 1。我们需要一条能管住整排数的估计。

取 $R=r/2$，先在 $h=R$ 处试算。因为这时级数收敛，各项 $c_j R^j$ 必须趋于零，故它们的模有同一个上界 $M>0$。分母留着这个 $R$，就能看出等比级数。记 $u=|h|/R$，当 $|h|<=R/2$ 时，

$ |c_j h^j|=|c_j R^j|u^j<=M u^j, $
$ |f(a+h)-f(a)|<=M(u+u^2+dots)=M u/(1-u)<=2M u. $

现在 $h$ 从任何方向靠近 0，右边都趋于零。解析函数在每个点都能这样展开，所以处处连续。

#note[第 30.9 节还要用到一个推论。在足够小的圆盘里，函数的模有一个共同上界。可以直接取 $|f(a)|+M$。只把这一页的 $u<=1/2$ 代进去，看看为什么。]
#fresh()
#metadata(none)<ix-30.2-4>
#sub[一个小圆盘怎样决定整个区域内的值]

要证明唯一性，设两个函数之差为 $F$。在一个小圆盘内 $F$ 处处为零。把这个圆盘逐渐扩大，未必能覆盖整个区域。譬如区域是一条很窄的长带，圆盘很快就会碰到边界。我们改用折线把圆盘里的点连到目标点。

先问局部的问题。若有不同于 $a$ 的零点不断趋近区域内的 $a$，$F$ 在 $a$ 附近能否有一个非零的幂级数系数？

假使有，选最先出现的那个 $c_k$，提出公因子，

$ F(a+h)=h^k (c_k+c_(k+1)h+c_(k+2)h^2+dots). $

括号里的级数在原来的小圆盘里收敛。由刚才的连续性证明，当 $h$ 足够小时，括号的值与 $c_k$ 的距离小于 $|c_k|/2$，故不为零。于是只要 $h$ 足够小又非零，$F(a+h)$ 就不能为零，矛盾。可见系数全为零，$F$ 在 $a$ 周围的一个小圆盘上恒为零。

现在沿折线的第一段前进。把起点到终点依次标为参数 0 到 1。设从 0 起整段都为零所能达到的参数的上确界是 $b$。因为起点周围已有一个小圆盘，所以 $b>0$。在 $b$ 之前有一列零点趋向 $b$ 对应的点。由刚证的结论，那里又有一个整盘的零点。若 $b<1$ 就还能往前走，与上确界矛盾。故 $b=1$，而且终点周围也有一整盘零点。

剩下各段依次照做，便知目标处 $F=0$。这就证明了唯一性定理。

#sec("30.3",[交错级数的恒等式])

现在回到 $zeta$。在 $s=1/2$ 处原级数发散，若能让相邻的两项一正一负，就有可能互相抵消。先在 $"Re" s>1$ 时试算。从 $zeta(s)$ 中挑出偶数项，得到 $2^(-s)(1+2^(-s)+3^(-s)+dots)$。从原和中减去它的两倍，每个偶数项就变了号。这里拆分的依据是绝对收敛。

$ eta(s)&=1-2^(-s)+3^(-s)-4^(-s)+dots \
&=(1-2^(1-s))zeta(s). $

新字母 $eta$ 代表第一行的交错级数。第二行尚不能用于临界带。只看第一行，取 $s=1/2$，把前四个部分和列在下面，保留四位小数。

#align(center,table(columns:5,inset:5pt,stroke:none,fill:(x,y)=>if y==0 {pale},[项数],[1],[2],[3],[4],[部分和],[1],[0.2929],[0.8702],[0.3702]))

先跌，再升，又跌下来。第 4 个数比第 2 个数大，第 3 个数比第 1 个数小。这种交替能一直持续吗？

对任意实数 $x>0$，记前 $k$ 项之和为 $S_k$。从偶数项再加两项，增加的是 $(2j+1)^(-x)-(2j+2)^(-x)>0$。从奇数项再加两项，增加的量却小于零。又有

$ S_(2j+1)-S_(2j)=(2j+1)^(-x) -> 0. $

偶数部分和递增，奇数部分和递减。前者始终小于相邻的后者，因而两列都有界，且差趋于零，所以极限相同。若 $s$ 有非零虚部，部分和是复数，不能再比较大小。怎样判断级数是否收敛？

#sec("30.4",[相邻两项的抵消估计])

固定 $s=sigma+i t$，$sigma>0$。把奇数项 $m^(-s)$ 与后面的一项配对。若把两个模相加，在 $sigma<=1$ 时所得级数仍发散。图中两条灰线表示两个复数。我们要估计的是橙色短线的长度，即两数之差的模。

#sketch(243,67,((12,58,205,28,gray),(12,58,153,11,gray),(153,11,205,28,warm)),((12,58),(153,11),(205,28)),((0,50,[$0$]),(93,0,[$(m+1)^(-s)$]),(208,23,[$m^(-s)$])))
#figcap("图 30-3")[两段越接近，差的模就越小。图中只示意相对位置。]

提出 $m^(-s)$，看另一项相对它缩短多少、转过多大角度。写 $L=ln((m+1)/m)$，$r=e^(-sigma L)$，$theta=t L$，于是

$ m^(-s)-(m+1)^(-s)=m^(-s)(1-r e^(-i theta)). $

附录 B.3 的 $ln x<=x-1$ 给出 $L<=1/m$。再把 $r$ 代进去，得到 $0<=1-r<=-ln r=sigma L$。再算实部和虚部的平方和，用到 $1-cos theta=2sin^(2)(theta/2)$。

$ |1-r e^(-i theta)|^2
&=(1-r cos theta)^2+(r sin theta)^2 \
&=(1-r)^2+4r sin^(2)(theta/2) \
&<=(sigma^2+t^2)L^2. $

最后用了 $r<=1$ 和 $|sin u|<=|u|$。小角时见附录 B.2，负角用对称性，$|u|>=pi/2$ 时直接用 $|sin u|<=1$。

开平方，再乘回 $m^(-sigma)$，便有

$ |m^(-s)-(m+1)^(-s)|<=|s|m^(-sigma-1). $

#sec("30.5",[局部一致收敛])

上一节估出了相邻两项抵消后还剩多少。只要把 $s$ 代进去，我们就能用这个上界估计余项。不过，若想研究函数在一点附近怎样变化，$s$ 就不能始终取同一个值。能不能先决定算到第几项，然后才让别人挑 $s$ 呢？

#sub[先看一个只用实数的例子]

在 $0<=x<1$ 上，$x^n$ 趋于零。要让它小于 $1/2$，若 $x=1/2$，取 $n=2$ 已经够了。若 $x=9/10$，取 $n=6$ 还有 $0.531441$，得等到第七次方。

试着找一个足够大的 $N$，保证对区间里所有的 $x$，只要 $n>=N$ 就都有 $x^n<1/2$。先试 1000。挑一个非常靠近 1 的数 $x=(3/4)^(1/1000)$，算到第一千次方竟然还有 $3/4$。

换成一百万次也不行。无论怎样先给定正整数 $N$，只要随后取 $x=(3/4)^(1/N)$，就有 $x^N=3/4$。这和开头的结论完全相容。开头先固定了 $x$，才让 $n$ 增长。

现在把右端往里收一点，只让 $x$ 在 $[0,9/10]$ 内变动。因为

$ 0<=x^n<=(9/10)^n, $

一个 $N=7$ 就能管住整个区间。换成任意正的误差要求，也能靠右边的等比数列来选 $N$。

回到复数。若只让 $s$ 在一个小圆盘内变动，上一节上界中的 $|s|$ 和 $sigma$ 各该怎样取，才能管住整个圆盘？

#fresh()
#metadata(none)<ix-30.5-1>

取 $s=1/2+i$。仅看每一项的长度，得到的仍是发散的平方根倒数和。可是配对后，第 $m$ 项与第 $m+1$ 项的差，长度至多为

$ sqrt(5)/2 dot 1/m^(3/2). $

第 29.3 节告诉我们，指数从 $1/2$ 增到 $3/2$ 后，级数就收敛了。一般地，只要 $sigma>0$，就有 $1+sigma>1$。所以配好对的级数绝对收敛。若最后单剩一项，其长度趋于零，奇数部分和便也趋于同一极限。

#sub[能否一次选定截断位置]

有了每一点的值，接下来要知道 $eta$ 是否解析。看看以 1 为中心、半径为 $1/2$ 的闭圆盘，连圆周也算进去。盘中每个 $s$ 都满足 $sigma>=1/2$ 且 $|s|<=3/2$。因此每对的长度都不超过 $(3/2)m^(-3/2)$。想把尾和估到某个精度，一次选好截断位置，圆盘里的每一点都够用。

#note[这种对整个圆盘都适用的逼近称为*一致收敛*。在区域内每个闭圆盘上都一致收敛，称为*局部一致收敛*。先选定误差，再选截断位置，最后才任取盘内的点。]

任取右半平面内的闭圆盘，总有 $sigma>=delta>0$ 和 $|s|<=M$。用 $M m^(-1-delta)$ 控制每一对，就得到了配对后级数的局部一致收敛。可是解析性还要求能写成幂级数。下面证明这一步。
#fresh()
#metadata(none)<ix-30.5-2>
#sub[怎样从圆上的函数值估计系数]

设 $g(h)=c_0+c_1 h+c_2 h^2+dots$ 在整个复平面收敛。已知在圆周 $|h|=r$ 上 $|g(h)|<=B$，要估计 $c_2$。只看 $h=r$ 没有用，因为各项可能抵消。

在圆上等距取四点 $r,i r,-r,-i r$。把相应函数值依次乘以 $1,-1,1,-1$ 再求平均，会留下哪些项？常数项互相抵消。一次项中相对的两点互相抵消。二次项原来正负交替，乘完符号后四项都成了 $c_2 r^2$。可惜六次项也留了下来。

$ (g(r)-g(i r)+g(-r)-g(-i r))/4
= c_2 r^2 + c_6 r^6 + c_10 r^10 + dots. $

剩下的项能否再往后推？取 $N>k$，令 $omega=e^(2pi i/N)$。用 $r omega^j$ 取样，乘 $omega^(-k j)$ 来保留第 $k$ 次项。由有限等比求和，

$ 1/N sum_(j=0)^(N-1) omega^((n-k)j)
= cases(1 & N "整除" n-k,0 & "其余情形"). $

所以平均后恰好留下 $c_k r^k,c_(k+N)r^(k+N),dots$ 的和。平均值的模不超过 $B$。令 $N$ 趋于无穷，后面的项被绝对收敛级数的尾和控制，故 $|c_k|r^k<=B$。这里的绝对收敛可照第 30.2 节的证明，在半径 $2r$ 处先估计各项。

#fresh()
#metadata(none)<ix-30.5-3>
#sub[从一对相邻项到整个和函数]

固定右半平面内的中心 $a$，写 $s=a+h$。我们使用复指数的幂级数展开，这条基础公式可由实指数、正弦和余弦的泰勒公式得到。

$ m^(-a-h)=m^(-a) sum_(k=0)^infinity ((-ln m)^k h^k)/(k!). $

因此相邻两项之差也有对一切 $h$ 收敛的展开，记为 $sum_(k>=0)c_(m,k) h^k$。若直接估计两组系数再相加，就会失去相减的好处。现在改用上页的圆周估计。

取 $r=("Re" a)/2$，则 $|h|<=r$ 时 $sigma>=r$，$|s|<=|a|+r$。第 30.4 节说明每一对的模都不超过

$ B_m=(|a|+r)m^(-1-r). $

所以 $|c_(m,k)|r^k<=B_m$。再把范围缩小一半，当 $|h|<=r/2$ 时，

$ sum_(m " 奇") sum_(k>=0) |c_(m,k) h^k|
<= sum_(m " 奇") B_m sum_(k>=0) 2^(-k)<infinity. $

由第 29.7 节，先对 $m$ 求和也得到同一个值。于是 $eta(a+h)$ 就是以 $sum_(m " 奇")c_(m,k)$ 为第 $k$ 个系数的幂级数。中心 $a$ 可以任取，所以 $eta$ 在整个右半平面解析。

#note[上面的论证对三项一组也适用。只要每组都能在整个复平面展开，而且在选定的圆周上各组的上界可以求和，就能按同一方法交换求和次序。]

#sec("30.6",[分母零点的处理])

在 $sigma>1$ 时，第 30.3 节的等式允许我们写成

$ zeta(s)=eta(s)/(1-2^(1-s)). $

在更大的右半平面里，分子已经有了。分母什么时候会等于零？把 $2^(1-s)$ 写成长度 $2^(1-sigma)$ 乘单位箭头 $e^(-i t ln 2)$。要使它等于 1，长度得是 1，转角还得是整圈。两件事一起做，得到

$ sigma=1, quad -t ln 2=2 k pi, quad k in ZZ. $

先在右半平面中除去这些点。余下区域仍连通，因为每条线段最多遇到有限个这样的点，逐一用短折线绕开即可。分母非零时，商仍解析。所以这个商给出了原函数的解析延拓。

#sub[先算本章开头那个符号]

若 $0<x<1$ 且 $x$ 为实数，$eta(x)$ 的第一对是 $1-2^(-x)>0$，往后的每一对都为正。分母 $1-2^(1-x)$ 却小于零。故

$ zeta(x)<0 quad (0<x<1). $

比如 $x=1/2$，用前四项之和作 $eta(1/2)$ 的下界，前三项之和作上界。再除以 $1-sqrt(2)$，记得交换上下界，就可以把 $zeta(1/2)$ 夹在 $-2.11$ 和 $-0.89$ 之间。

#note[负数来自延拓后的函数。原来的正项级数仍然发散。至于除去的点，分母为零时分子也可能为零，单看商式还不能判断那里是否有极点。]

#fresh()
#sub[能否换一个分母]

刚才挑出了偶数项，分母在一列等距的点上为零。若改挑 3 的倍数，能否使新分母与旧分母的零点错开？先在 $sigma>1$ 处计算

$ eta_3 (s)=(1-3^(1-s))zeta(s). $

原级数里的 3 的倍数项要减去三次，系数由 1 变成 $-2$。于是每组三项的系数都是 $1,1,-2$。分组以后的级数在右半平面上是否收敛？

令 $a=3j+1$，$u_n=n^(-s)$。把一组拆成两个相邻差，

$ u_a+u_(a+1)-2u_(a+2)
=(u_a-u_(a+1))+2(u_(a+1)-u_(a+2)). $

第 30.4 节的估计对偶数起点也成立。组和的模至多 $3|s|a^(-1-sigma)$，所以和第 30.5 节一样，分组求和给出了 $sigma>0$ 上的解析函数。

若两个分母都为零，就有 $sigma=1$，且 $t ln 2=2 pi k$，$t ln 3=2 pi j$。若 $t!=0$，两式相除再交叉相乘得 $|j| ln 2=|k| ln 3$，即 $2^abs(j)=3^abs(k)$，两边是不同素数的正整数次幂，矛盾。故只有 $s=1$ 还可能出问题。

在 $sigma>1$，有 $eta_3 (s)(1-2^(1-s))=eta(s)(1-3^(1-s))$。两边都在右半平面解析，唯一性定理把等号带到整个半平面。两分母都非零时商便相同，仅一个分母为零时，就用另一个商。

#note[现在已经能在 $1+i t$ 附近使用幂级数，前提是 $t!=0$。能展开还不能保证常数项非零。这是第 30.8、30.9 节的问题。]
#fresh()
#metadata(none)<ix-30.6-2>
#sub[两个分母都为零的点]

只剩 $s=1$。令 $h=s-1$，则 $1-2^(1-s)=1-e^(-h ln 2)$。把右边写成幂级数，常数项抵消，一次项系数为 $ln 2$。因此

$ 1-2^(1-s)=h v(h), quad v(0)=ln 2!=0, $

其中 $v$ 在 0 附近解析。于是 $h zeta(1+h)=eta(1+h)/v(h)$ 能解析地补到 $h=0$。补上的值是多少？既然连续，沿实轴从右边求极限就可以。

取实数 $h>0$，用第 29.3 节的矩形估计。函数 $x^(-1-h)$ 递减，积分夹在从第 2 项和从第 1 项开始的和之间，故

$ zeta(1+h)-1 <= integral_1^infinity x^(-1-h) dif x
=1/h <= zeta(1+h). $

整理得 $1<= h zeta(1+h)<=1+h$，所求的常数项为 1。把常数项单独写出，其余各项都含有 $h$。除以 $h$，就有

$ zeta(1+h)=1/h+g(h), $

其中 $g$ 在 0 附近解析。这个结论对附近所有非零的复数 $h$ 都成立，因为我们只在求常数项时限制了 $h$ 的方向。第 30.9 节将用到这条估计。

#note[这里用了解析函数的商在分母非零处仍解析。设分母为 $c+u(h)$，$c!=0$，$u(0)=0$。把倒数展开成公比为 $-u(h)/c$ 的等比级数。取半径足够小，使 $u$ 的幂级数各项的模之和小于 $|c|/2$，就能绝对收敛地展开并合并同次幂。]

#sec("30.7",[函数方程与临界带])

复平面上 $0<sigma<1$ 的竖带叫作*临界带*。假如带内有一个零点的实部小于 $1/2$，能否找出一个实部大于 $1/2$ 的零点？我们需要把两个位置的函数值联系起来。

#sub[引用经典定理　见文献 5]

上节已经证明了右半平面内的延拓。在 1 附近，$zeta(s)$ 等于 $1/(s-1)$ 加一个解析函数。分母中只出现一次 $s-1$，这叫作*一阶极点*。这里引用向左延拓的结论。$zeta$ 在整个复平面除 1 以外处处解析。

为写出对称的等式，还用到伽马函数 $Gamma$，下一页会说明它是什么。这里引用它的两个标准性质。它没有零点，只有在 $0,-1,-2,dots$ 处才不解析，这些点都是一阶极点。

黎曼的函数方程把下列两边联系起来，在有极点处按延拓理解。

$ Lambda(s)=pi^(-s/2) Gamma(s/2) zeta(s), $
$ Lambda(s)=Lambda(1-s). $

在临界带内，添上的两个因子都有限且非零。所以 $rho$ 是零点，$1-rho$ 就也是零点。再看 $overline(zeta(overline(s)))$。在 $sigma>1$ 时逐项取共轭，这个函数等于 $zeta(s)$。把展开的中心和系数同时取共轭，仍得到收敛的幂级数，由唯一性可把等式延伸过去。

于是 $rho=sigma+i t$ 先变成 $1-sigma-i t$，再变成 $1-sigma+i t$。第二次翻转才把高度恢复原样。

#fresh()
#sub[一个因子有极点，乘积一定也有吗]

在 $"Re" z>0$ 时，伽马函数可以用积分定义，

$ Gamma(z)=integral_0^infinity e^(-u) u^(z-1) dif u. $

在正整数处，它取值 $Gamma(n)=(n-1)!$。例如 $Gamma(1)$ 就是 $e^(-u)$ 从零到无穷的面积，等于 1。这里引用它的解析延拓和上一页列出的极点、非零性。我们要学会读出这些性质对乘积的影响。

试计算 $f(s)=(s-2)^2$ 与 $g(s)=1/(s-2)$ 的乘积。直接填 2，会遇到零乘一个没有定义的数。先在 $s!=2$ 处约掉一个公因子，剩下 $s-2$。这个乘积能解析地补到 2，补上的值为零。

一般地，在 $a$ 附近，把一个函数写成

$ (s-a)^j u(s), quad u(a)!=0, $

其中 $u$ 解析，$j$ 是整数。若 $j>0$，叫作 $j$ 阶零点。若 $j<0$，叫作 $-j$ 阶极点。若 $j=0$，函数在这里解析且非零。两式相乘，指数直接相加。因剩下的两个函数值都非零，无须再担心还有隐藏的因子。

#note[若 $Gamma(s/2)$ 在一点给出指数 $-1$，而乘积 $Lambda(s)$ 在那里指数为 0，那么 $zeta(s)$ 必须给出 $+1$。要使用这条推理，得先查清 $Lambda(s)$ 的确有限且非零。]

对于 $sigma<0$，另一端 $1-s$ 的实部大于 1，第 29.9 节已经够用。对于 $sigma=0$，另一端恰好落到实部为 1 的边界上，接下来先解决这一条线。

#sec("30.8",[三处函数值的比较])

假设某个 $t!=0$ 使 $zeta(1+i t)=0$。我们可以从右边逼近它，试着和熟悉的 $zeta(1+h)$ 比一比。这里只取 $h>0$，暂记 $sigma=1+h$。

第 29.9 节已经给出

$ zeta(sigma)|zeta(sigma+i t)|>=1. $

左边第一个因子约有 $1/h$ 那么大。第二个因子若有一阶零点，恰好会缩到 $h$ 的量级。两者相乘，完全有可能一直大于 1。因此还不能排除一阶零点。

我们希望给零点那一项多添几次方。譬如，有没有办法让

$ zeta(sigma)^a |zeta(sigma+i t)|^b>=1, quad b>a>0? $

这样缩小的次数就会比放大的次数多。怎样才能把每个素数的贡献分开看？先取模，再取自然对数。记

$ A(t)=ln|zeta(sigma+i t)|. $

因为 $sigma>1$，这里用到的函数值都非零。取有限欧拉乘积，得到

$ ln|E_N (sigma+i t)|
=sum_(p<=N) -ln|1-p^(-sigma)e^(-i t ln p)|. $

#sub[从一个因子找线索]

要在 $a A(0)+b A(t)$ 中控制每个素数，先要研究形如 $-ln|1-r e^(i u)|$ 的函数。直接估模会丢掉角度。不同高度的因子只在角度上有差别，怎样保留这个信息？

#fresh()
#sub[把角度留下来]

先把角 $u$ 固定，让长度由 0 长到 $r<1$。用 $x$ 表示中途的长度。令 $F(x)=-ln|1-x e^(i u)|$，那么

$ F(x)=-1/2 ln(1-2x cos u+x^2), quad F(0)=0. $

对数本身不容易拆，导数却是分式。这里用微积分的两条基本结论，$ln g$ 的导数为 $g'/g$（$g>0$），连续导数从 0 到 $r$ 的积分等于原函数两端的差。于是

$ F'(x)=(cos u-x)/(1-2x cos u+x^2). $

这分母正好是模的平方。试给 $e^(i u)/(1-x e^(i u))$ 扩分，分子分母同乘 $1-x e^(-i u)$，新分子是 $e^(i u)-x$。取实部就得到 $F'(x)$。这样费事的好处是，分母又能用等比级数。

$ e^(i u)/(1-x e^(i u))
=sum_(k=1)^K x^(k-1)e^(i k u)+(x^K e^(i (K+1)u))/(1-x e^(i u)). $

最后一项的模在 $0<=x<=r$ 上至多是 $r^K/(1-r)$。取实部再求积分，误差至多 $r^(K+1)/(1-r)$，趋向零。有限和里每项用 $integral_0^r x^(k-1) dif x=r^k/k$，得到

#note[$ -ln|1-r e^(i u)|=sum_(k=1)^infinity r^k/k cos(k u). $]

原来取对数后，同一角度的 1 倍、2 倍、3 倍都会出现，前面的系数全是正数。接着就看怎样把这些余弦合起来。

#fresh()
#sub[为什么多看一倍的高度]

代入 $r=p^(-sigma)$，$u=-t ln p$。余弦是偶函数，负号可以去掉。对每个素数，把刚得出的各项取绝对值后相加，至多是

$ sum_(k=1)^infinity p^(-k sigma)
=p^(-sigma)/(1-p^(-sigma))<=p^(-sigma)/(1-2^(-sigma)). $

再对素数求和，依第 29.3 节仍然有限。让有限欧拉乘积取极限，对数在正数处连续，得

$ A(t)=sum_p sum_(k=1)^infinity cos(k t ln p)/(k p^(k sigma)). $

现在试让 $a A(0)+b A(t)$ 的每一项都非负。把 $k t ln p$ 简写成 $u$，要对任意角保证 $a+b cos u>=0$。偏偏当 $u=pi$ 时，这就要求 $a>=b$。开头想要的却是 $b>a$。

#sub[让最坏的那个角也出一份力]

当 $u=pi$，$cos(2u)=1$。加上它试试。设 $x=cos u$，用 $cos(2u)=2x^2-1$，得到

$ a+b cos u+cos(2u)=2x^2+b x+(a-1). $

怎样选 $a,b$？让这个二次式在 $x=-1$ 处恰好贴住横轴，写成 $2(x+1)^2$。比对系数得 $b=4,a=3$。满足 $4>3$。回到高度，$2u$ 正好由 $A(2t)$ 提供。

#note[$ 3+4cos u+cos(2u)=2(1+cos u)^2>=0. $]

#sec("30.9",[边界上的非零性])

现在可以合并三个绝对收敛的和了。高度 $0,t,2t$ 分别配上系数 3、4、1。固定一对 $p,k$，令 $u=k t ln p$。这一对的贡献恰好是那个完全平方除以正数 $k p^(k sigma)$。于是 $3A(0)+4A(t)+A(2t)>=0$。取指数，得到

$ zeta(sigma)^3 |zeta(sigma+i t)|^4 |zeta(sigma+2i t)|>=1. $

假设固定的 $t!=0$ 使 $zeta(1+i t)=0$。取 $sigma=1+h$，让正数 $h$ 越来越小。三个高度会怎样？

在高度 0 处，函数值是 $1/h$ 加一个有界量，所以最终不会超过 $2/h$。在高度 $t$ 处，零点附近的幂级数没有常数项，能提出一个 $h$，剩下的解析函数在附近有界。因此模至多是 $C h$。这也包括二阶或更高阶的零点。在高度 $2t$ 处，没碰到极点，模至多为某个常数 $D$。

于是刚才至少为 1 的乘积至多为

$ (2/h)^3 (C h)^4 D=8 C^4 D h ->0. $

常数 $C,D$ 可以依赖 $t$，但都不随 $h$ 改变。这就矛盾了。三个指数为什么有用，现在可以看得很清楚。四个 $h$ 抵掉分母里的三个，还多出一个。

#note[边界 $sigma=1$ 上，点 1 是极点，其余各点都没有零点。证明只在右侧用过欧拉乘积，一步也没有把它套到边界上。]

#fresh()
#metadata(none)<ix-30.9-1>
#sub[同一个 $h$ 怎样同时满足三处要求]

刚才一口气用了三个不同的局部估计。它们会不会各自要求一个不同的 $h$，没法同时满足？

把三个中心标为 $a_0=1$、$a_1=1+i t$、$a_2=1+2i t$。假如 $a_1$ 是零点，按第 30.7 节的展开，存在三个解析函数 $g_j$，使足够小的 $h>0$ 满足

$ zeta(a_0+h)&=1/h+g_0 (h), \
zeta(a_1+h)&=h g_1 (h), \
zeta(a_2+h)&=g_2 (h). $

最后一个函数可能也有零点，只要有界就够了。每个 $g_j$ 在 0 连续，故可找到 $r_j>0$，当 $0<h<r_j$ 时有 $|g_j (h)-g_j (0)|<1$。取 $C_j=1+|g_j (0)|$，便有 $|g_j (h)|<=C_j$。

现在把可用范围列在同一行，挑

$ 0<h<min(r_0,r_1,r_2,1/C_0,1/(8C_1^4 C_2)). $

前三项保证能够同时估计。第四项保证 $1/h+C_0<2/h$。末项保证 $8C_1^4 C_2 h<1$，与下界冲突。因为只取了有限多个正数的最小值，确实留有选 $h$ 的余地。

为什么开始要说 $t!=0$？若 $t=0$，三个中心全是 1，后两行关于解析函数的断言都不成立。我们已经用第 30.7 节单独处理了这个点。

#sec("30.10",[零点的对称性与黎曼猜想])

取 $sigma<=0$，$s!=0$。若 $sigma<0$，第 29.9 节排除 $1-s$ 为零点。若 $sigma=0$，第 30.9 节才排除了这种可能。两种情形下 $1-s!=1$，伽马因子也有限且非零。因此 $Lambda(1-s)$ 有限且非零，$Lambda(s)$ 也一样。

在 $s=-2,-4,-6,dots$ 处，$Gamma(s/2)$ 有一阶极点，正好要靠 $zeta$ 的一阶零点抵消。在其余这些点上，$Gamma(s/2)$ 有限且非零，$zeta$ 也不能为零。单看 $s=0$，右端 $Lambda(1-s)$ 的一阶极点恰好与左端 $Gamma(s/2)$ 的一阶极点相配，故 $zeta(0)!=0$。

负偶数处的零点称为*平凡零点*。剩下的零点都在临界带内。带的正中央叫作*临界线*。

#note[*黎曼猜想*　若 $zeta(rho)=0$ 且 $0<"Re" rho<1$，则 $"Re" rho=1/2$。]

第 30.7 节只给出了对称性。下图的两条绿线是临界带的边界，橙线是临界线。假定左上方的 $rho$ 是零点，依次找出它的共轭点以及这两点关于橙线的对称点。

#sketch(258,88,((9,44,250,44,gray),(47,0,47,83,sea),(129,0,129,83,warm),(211,0,211,83,sea),(88,15,170,15,gray),(88,73,170,73,gray),(88,15,88,73,gray),(170,15,170,73,gray)),((88,15),(170,15),(88,73),(170,73)),((36,47,[$0$]),(134,47,[$1/2$]),(215,47,[$1$]),(73,1,[$rho$]),(174,1,[$1-overline(rho)$]),(64,69,[$overline(rho)$]),(174,69,[$1-rho$])))
#figcap("图 30-4")[四点表示一个假想的反例，图中纵坐标只示意正负。]

第 30.6 节已经排除带内的实零点。若有反例，经过左右、上下翻转，总能在右上方找到一个。因此只需研究 $1/2<sigma<1$ 且 $t>0$ 的区域。

// HISTORY 30
#fresh()
#metadata(30)<hist30>
#metadata(30)<p30>
#story([人物　·　第 30 章],[黎曼把借来的书还给校长],2)

黎曼在吕讷堡上中学时，施马尔富斯校长常把自己的数学书借给他。戴德金在给黎曼写的传记里说，有时才过了几天，学生就抱着书回来了。两个人谈起书里的内容，校长发现他已经把里面的道理仔细想过了。

校长后来在信里还记下了另一面。要黎曼一口气把自己的想法流畅地讲出来，相当费劲。一句话若没把该照顾的情形全照顾到，他就很难满意。毕业考试时，校长拿勒让德《数论》里的内容考他。那些远远超出中学课程、连出题人自己都费了好一番工夫准备的内容，黎曼却很熟悉。

现在暂时把书合上，试着给同桌讲一讲刚学过的零点对称性。我们自己出一道口试题。有人说，假如 $rho$ 是零点，那么 $1-rho$ 也一定是零点。这句话够周全吗？

先别翻书，试试最容易写出的那个零点 $-2$。它的搭档应该是 3。可是 $zeta(3)=1+1/8+1/27+dots$，第一项已经是 1，怎么会等于零？

现在可以把书翻回第 30.7 节了。等式两边写的是 $Lambda$，里面还乘着伽马函数。在 $-2$ 处，恰有一个极点抵消了零点。给刚才那句话添上“在开临界带内”，再讲一遍，看看这回能不能经得起追问。

到了 1859 年，黎曼写下那篇著名论文。在猜测零点的位置时，他还特意交代了自己没有完成的证明。论文还要回答另一个问题。给定一个正数，比它小的素数有多少个？

#cap[#link("https://www.e-rara.ch/zut/content/titleinfo/19825441")[戴德金，黎曼生平，第 5 页]　#link("https://mathe.web.leuphana.de/geschichte/riemann/riemann-praes/bernhard-riemann-2006.pdf#page=30")[哈夫滕多恩，校长来信]　#link("https://www.claymath.org/wp-content/uploads/2023/04/Wilkins-translation.pdf#page=5")[黎曼，1859 年论文，第 4 页]]

#fresh()
#metadata(30)<prime>
#story([数学史　·　第 30 章],[小于十的素数，怎么会多出一又三分之一],2)

1859 年 11 月，黎曼在柏林科学院的月报上发表了一篇讨论给定界限以下有多少个素数的论文。他从欧拉乘积出发。给你一张素数表，请数出小于 10 的素数。手指停在 2、3、5、7，答案是四个。为什么沿着论文里的算法走，路上却会碰到一个分数？

第 30.8 节把乘积拆成了和。先让虚部为零，取实数 $sigma>1$。每个素数 $p$ 的那个括号取自然对数以后，给出

$ 1/p^sigma+1/(2(p^2)^sigma)+1/(3(p^3)^sigma)+dots $

看清每项分母里的两样东西。第二项的底数变成了 $p^2$，前面另有一个 2。第三项把底数升到 $p^3$，前面另有一个 3。若想照着这些项做一张计数表，遇到 $p^k$ 就应该添 $1/k$。这个分数原来是展开对数时带来的。

只圈出底数小于 10 的项。四个素数各添 1。还有 4 和 9，各添一半。最后别漏掉 8，它是 2 的立方。为什么 6 没有份？写成 $2 times 3$，两个素因子不同。你逐一查看每个括号的对数，就会发现它们各自只用一种素数，哪里都找不到 6。这样得到的数就是

$ 4+1/2+1/2+1/3=16/3. $

把界限从 10 退到 9，最后一步该减多少？黎曼在跳跃点取左右两边的平均。9 这一步本来跳半格，落在正中间就只减去四分之一。请试着把界限再往左挪一点，看看这时会不会再减去四分之一。回到界限 10，从表上读出 $16/3$ 后，扣掉平方和立方带来的分数，便找回了最初的整数 4。

#cap[#link("https://www.claymath.org/wp-content/uploads/2023/04/Wilkins-translation.pdf#page=5")[黎曼，1859 年论文，威尔金斯英译，第 4 至 5 页]　#link("https://www.claymath.org/collections/riemanns-1859-manuscript/")[克雷数学研究所，手稿导读]]

#fresh()
#metadata(30)<variable>
#story([数学史　·　第 30 章],[让虚部动起来，能多读出什么],2)

上一页有一步是你替公式做的。你用铅笔圈出了界限内的项。现在纸上只剩一个已经加好的总数，底数究竟有哪些，连一个也看不到。怎样才能从总数里把几项分出来？

先把困难缩小。假设只有两个底数 2 和 4。固定实部，已经把它们各自的实数权重算进了 $a,b$。按照第 29.6 节的公式，让虚部 $t$ 变动，得到

$ G(t)=a e^(-i t ln 2)+b e^(-i t ln 4). $

只看 $G(0)=7$，许多组答案都说得通。想再做一次测量，最好让一支箭头掉头，另一支原地不动。第一支转半圈需要 $t ln 2=pi$。恰好 $ln 4=2 ln 2$，这时第二支转了整整一圈。若第二次读到 3，就得到

$ a+b=7, quad -a+b=3. $

于是 $a=2,b=5$。这就是第一卷用两张收据找回单价的办法。虚部给了我们改变两项相对方向的机会。要是第一支转了整圈，第二支就转了两圈，得到的仍是第一条方程。多测一次也可能什么都没有学到。

黎曼在论文中把 $s$ 的实部固定在大于 1 的地方，让变量 $s$ 沿整条竖线变化，借助傅里叶反演，从 $zeta(s)$ 的对数除以 $s$ 所得的函数取回加权计数。这里的对数按上一页各素数的展开来取。上面的两次测量是我们自制的小例子。无穷多项的反演还要处理积分的极限。黎曼接着把零点带进计数公式，并把零点位置的判断留作猜想。第 31 章会算出一对零点怎样带来波动。

#cap[#link("https://www.claymath.org/wp-content/uploads/2023/04/Wilkins-translation.pdf#page=6")[黎曼，1859 年论文，威尔金斯英译，第 5 至 6 页]　#link("https://www.claymath.org/collections/riemanns-1859-manuscript/")[克雷数学研究所，手稿导读]]
// ENDHISTORY

#sec("30.11",[综合练习　对称的反例])

有位同学说，零点关于临界线对称，就该落在临界线上。怎么检查这句话？

请你把一个长方形的四个顶点放在 $1/3+i$、$1/3-i$、$2/3+i$、$2/3-i$。想造一个多项式，恰以这些点为根。先把左边两个根配成一对。

$ (s-1/3-i)(s-1/3+i)=(s-1/3)^2+1. $

右边同样处理，得到

$ f(s)=((s-1/3)^2+1)((s-2/3)^2+1). $

用 $1-s$ 代入，两个因子对调。取共轭，实系数全都不动。这个函数的零点有刚才所说的两种对称性，却全都避开了中线。用这个例子能驳倒那位同学的推理。要研究 $zeta$ 本身，我们还得用到它与素数的联系。

#sub[能不能反过来用对称性找多项式]

若一上来想不到那四个括号，把原点移到中线试试。设 $w=s-1/2$。换 $s$ 为 $1-s$，恰好把 $w$ 变成 $-w$。所以任选一个只含 $w$ 的偶次幂的实系数多项式，就同时有两种对称性。

试 $w^2+1$。根是 $i,-i$，实部为零，移回去正好都在中线上。试 $w^2-1$，两根又都跑到了实轴上。要让根同时有非零的实部和虚部，就让 $w^2$ 本身取非实数。最简单的是

$ w^4+1=0, quad w^2=i " 或 " -i. $

它的根的实部绝对值为 $1/sqrt(2)$，跑出了带。把常数项缩成 $1/16$，根就都缩到一半，实部绝对值为 $1/(2sqrt(2))<1/2$。再移回 $s$，四个根就都在带内、避开中线。这样又造出了一个反例。

#fresh()
#tag[第 30 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","s30.2",[30.2 解析延拓的唯一性])[先证明幂级数在中心连续，再沿折线将局部相等推广到整个连通开集。]

#scope("书内证明","s30.3",[30.3–6 右半平面的延拓])[用圆周取样估计系数，证明配对和解析。交替使用两种分组，并由积分估计求出 1 处的主部。使用复指数展开。]

#scope("引用","s30.7",[30.7 函数方程])[全平面的延拓、函数方程和伽马函数性质参见文献 [5] 开篇。推导通常还需积分变换与求和公式。]

#scope("书内证明","s30.8",[30.8–10 边界非零性])[由三个高度的欧拉乘积推出实部为 1 时无零点。结合函数方程确定左半平面的零点。]

#scope("书内证明","s30.11",[30.11 对称性的限度])[构造有两种对称性且零点都偏离中线的多项式。这只排除一种推理。]

#scope("猜想原题","s30.10",[30.10 黎曼猜想])[经典问题用历史名称。第 32 章史话所引 Lean 社群声明针对 Alpöge 的证明。文献 [4] 的论证须另行核对，不能用前者代替。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(30,1,false)[把 $1/(1-z)$ 改写成以 $-1$ 为中心的幂级数。它能用来算 $z=-2$ 时的值吗？$z=-3$ 呢？]
#drill(30,2,false)[把 $1/(1-z)$ 改在 $a=i/2$ 处展开。半径是多少？新盘是否包含 $-1$？]
#drill(30,3,false)[取 $s=1+i$。用第 30.4 节估计 $|101^(-s)-102^(-s)|$。如果先取模再把两个模相加，会得到多大的上界？]
#drill(30,4,false)[若 $rho=2/5-7i$ 是一个假设的非平凡零点，写出同组另外三个点，圈出下一章要考虑的那个点。]

#fresh()
#sub[概念辨析]
#drill(30,5,false)[从 $1+z+z^2+dots$ 在 $|z|<1$ 的值出发，能说“这串数在 $z=2$ 的和为 $-1$”吗？写出可以成立的说法。]
#drill(30,6,false)[若两个解析函数只在一个点相等，能否由唯一性定理断定处处相等？若在一个开圆盘内相等，但定义域由两个分离的圆盘组成呢？]
#drill(30,7,false)[每个 $s$ 都能为尾和找到截断位置。能否就此断定一个闭盘上同一位置也够用？请写出两句话的量词次序。]
#drill(30,8,false)[若 $f$ 有二阶零点，$g$ 在同一点有一阶极点，判断 $f g$ 和 $g/f$ 在该点的情形。能否用相同方法解释 $s=0$ 处 $zeta$ 的阶数？]

#sub[方法选择]
#drill(30,9,false)[取 $x=1/2$，只保留 $eta(x)$ 的前两项。由交错次序证明 $zeta(1/2)<-1/sqrt(2)$。再求一个能保证把 $zeta(1/2)$ 的误差压到 $0.1$ 以下的偶数项数。]
#drill(30,10,false)[设 $a=1+4 pi i/(ln 2)$。先算 $1-2^(1-a)$，再判断 $eta(a)$ 与 $zeta(a)$ 各自是否为零。你用到了哪一节的边界结论？]
#drill(30,11,false)[想把 $1/(1-z)$ 的级数从旧盘延到 $-5/2$。只换一次实中心 $a$，要求新中心仍在旧盘内。列出全部可行的 $a$。]
#drill(30,12,false)[取闭盘 $|s-(2+i)|<=1$。把 $eta(s)$ 级数的相邻两项配成一对，给出同时管住盘中所有 $s$ 的尾和上界。只留原级数前 100 项，即前 50 对时，误差的模是否小于 $0.04$？]

#sub[独立证明]
#drill(30,13,false)[照第 30.6 节的办法改变分组。用 4 代替 3，能补上用 2 留下的非实缺口吗？换成 5 呢？给出分组收敛的理由。]
#drill(30,14,false)[固定 $b>0$。求使 $a+b cos u+cos(2u)>=0$ 对所有实数 $u$ 成立的最小 $a$。哪些 $b$ 能让 $a<b$？]
#drill(30,15,false)[假定只知道 $zeta(sigma)|zeta(sigma+i t)|>=1$。证明它足以排除 $1+i t$ 处的二阶及更高阶零点。为什么还要第 30.9 节？]
#go(30)

#start(31,[零点与素数幂的波动])

从 1 开始逐个加入整数，计算目前这些数的最小公倍数。先比较表中的 8 和 10 两列。它们都是合数，为什么加入它们时，最小公倍数的变化不同？

#align(center,table(columns:6,inset:(x:7pt,y:4pt),stroke:none,fill:(x,y)=>if y==0 or y==3 {pale},[新数],[1],[2],[3],[4],[5],[公倍数],[1],[2],[6],[12],[60],[倍数],[—],[2],[3],[2],[5],[新数],[6],[7],[8],[9],[10],[公倍数],[60],[420],[840],[2520],[2520],[倍数],[1],[7],[2],[3],[1]))

前七个数所含的 2 的最高次幂是 4，要使公倍数能被 8 整除，还得补一个因子 2。而 10 所需的 2 和 5 已经都有了。

一般地，走到 $p^k$，素数 $p$ 的指数恰好需要增加 1。若新数含有两个不同素因子，每个素数所需的幂都比新数小，早已出现过。于是最小公倍数只在素数幂处增加。

取自然对数，乘法就变成加法。对 $x>=1$ 定义

$ psi(x)=sum_(p^k<=x) ln p, quad p " 为素数，" k>=1. $

例如 $psi(10)=ln 2520$。这一章要问，假如临界带内有个零点 $rho=beta+i gamma$，其中 $beta>1/2$，这张只记录整数的表会受到什么影响？

#sec("31.2",[对数导数与素数幂])

看第 29 章欧拉乘积中对应于 2 的因子。我们想给 $2,4,8,dots$ 对应的项都添上 $ln 2$。把 2 换成任意素数 $p$，要找的和就是

$ (ln p)(p^(-s)+p^(-2s)+dots)=(ln p)/(p^s-1). $

若想把乘积中的素数逐个拆出来，可以试一试对数和导数。这里的自变量 $s$ 可以朝复平面的任何方向移动，求导的规则还管用吗？

按第 30.2 节，若 $f$ 在 $a$ 附近解析，就有

$ f(a+h)=c_0+c_1 h+c_2 h^2+dots $

取 $h!=0$，先减去 $f(a)=c_0$，再除以 $h$，得 $c_1+c_2 h+dots$。它仍是收敛的幂级数，由第 30.2 节的连续性，它在 $h$ 从任意方向趋于零时都趋于 $c_1$。这个差商的极限叫*复导数*，记作 $f'(a)$。

第 30.2 节里的等比级数估计还保证在较小圆盘中绝对收敛，所以乘积可以按次数整理。若 $g$ 的系数是 $d_0,d_1,dots$，把两个展开式相乘，一次项的系数为 $c_1 d_0+c_0 d_1$。这就有了乘积法则。把 $f$ 和它的倒数相乘，结果恒为 1，因而在 $f(a)!=0$ 处，

$ f'(a) dot 1/f(a)+f(a) dot (1/f)'(a)=0. $

#note[沿用第 30.5 节的展开式 $e^h=1+h+h^2/2!+dots$。于是 $e^(a+h)=e^a e^h$ 的一次项系数是 $e^a$。再把 $h$ 换成 $b h$，一次项就多了一个因子 $b$。]

#fresh()
#metadata(none)<ix-31.2-1>
#sub[为什么把导数除以原函数]

对正整数 $k$，写 $p^(-k s)=e^((-k ln p)s)$。由刚才的算法，求导要乘上 $-k ln p$。这里仍取 $"Re" s>1$。要去掉多余的 $k$，想想第 30.8 节，对数展开恰有 $1/k$。于是试一试*对数导数* $f'/f$。撇号表示对 $s$ 求导，乘积法则给出

$ ((f g)')/(f g)=(f'g+f g')/(f g)=f'/f+g'/g. $

取 $f(s)=(1-p^(-s))^(-1)$。内层导数为 $(ln p)p^(-s)$，对倒数求导会多一个负号。

$ -f'/f=((ln p)p^(-s))/(1-p^(-s)). $

这就是我们要找的量。把乘积法则用在 $E_N$ 上，就能把 $p<=N$ 的贡献全部加起来。这样得到有限乘积的公式。下一步要证明，令 $N$ 趋于无穷就得到

$ -(zeta'(s))/(zeta(s))=sum_p sum_(k>=1)(ln p)p^(-k s). $

#note[仅知道函数值收敛还不够。例如实函数 $f_(N)(x)=sin(N x)/N$ 在整条实轴上都趋于零，导数在 0 处却总为 1。下面直接估计我们要用的导数。]

#fresh()
#metadata(none)<ix-31.2-2>
#sub[有限乘积的导数能否取极限]

固定 $s$，记 $sigma="Re" s>1$。第 29.8 节把有限乘积 $E_N$ 写成了一个级数，求和范围是只含不超过 $N$ 的素因子的正整数。它与 $zeta$ 的差恰好由没选中的整数给出。我们想证明，这两串数能逐项求导，并且漏掉的导数之和趋于零。

每一项 $n^(-s-h)$ 在 $h=0$ 附近按第 30.5 节展开。若 $|h|<=r=(sigma-1)/2$，则所有项展开后的绝对值之和满足

$ sum_(n>=1) n^(-sigma) sum_(k>=0) ((|h|ln n)^k)/(k!)
&=sum_(n>=1)n^(-sigma+|h|) \
&<=sum_(n>=1)n^(-1-r)<infinity. $

因此可以先按 $h$ 的次数合并。只取其中一部分 $n$，同一个估计仍然成立。两条级数的导数都是各自的一次项系数之和。由第 29.8 节，没选中的整数都大于 $N$，所以

$ |zeta'(s)-E_N'(s)|<=sum_(n>N) (ln n)n^(-sigma). $

右端趋于零，因为它是上面绝对收敛级数里取 $|h|=r$、$k=1$ 那部分的尾和再除以 $r$。又由第 29.9 节，$E_(N)(s)$ 趋于非零的 $zeta(s)$。这就证明了上一页的对数导数公式。

#sec("31.3",[显式公式中零点的贡献])

上一节把素数幂写进了 $-zeta'(s)/zeta(s)$。要从中读出零点的消息，先看一个困难。假如分母在某一点等于零，分子也碰巧等于零，还能看出那里曾有一个零点吗？

取 $f(s)=(s-3)^(2)(s+1)$。在 3 处，$f$ 和 $f'$ 都等于零。直接代入分式看不出结果，先在 $s!=3,-1$ 时拆开算。

$ f'(s)&=2(s-3)(s+1)+(s-3)^2, \
 -f'(s)/f(s)&=-2/(s-3)-1/(s+1). $

原来即便约掉了一个 $s-3$，分母里仍有一个。另一个分式在 3 附近有界。要单独读出前一项的系数，只需乘回 $s-3$，再让 $s$ 趋近 3。

$ lim_(s -> 3) (s-3)(-f'(s)/f(s))=-2. $

如果换用 $s+1$，再令 $s$ 趋近 $-1$，会得到 $-1$。看这两个答案的绝对值，恰好是原来两个因子的次数。

#sub[再乘上一个函数会怎样]

例如把刚才的分式乘上 $s^2$。在 3 附近重复同一个计算，极限只多乘了 $3^2$，结果变成 $-18$。只要新乘的函数在这里连续，便可以直接乘上它在 3 处的值。

下页会出现因子 $x^s/s$，其中 $x>1$。在每个满足 $rho!=0$ 的零点 $rho$ 处，这个因子连续，可以照样计算。至于为什么把各处算出的数加在一起就能数素数幂，还需要另外的积分定理。

#fresh()
#metadata(none)<ix-31.3-1>

取 $f(s)=(s-3)^2$。算一算，$-f'/f=-2/(s-3)$。原来的零点 3 出现在分母里，分子还记住了它是二重根。一般地，若 $f(s)=(s-rho)^r g(s)$，其中 $g$ 在 $rho$ 附近解析且不为零，则

$ -f'/f=-r/(s-rho)-g'/g. $

上一节的按素数幂求和的公式只能在 $sigma>1$ 那一侧使用。要让带里的零点也出现在计数中，我们引用*黎曼–冯·曼戈尔特显式公式*，见文献 8 定理 13.1。

把 $psi$ 在每个跳跃处的值改为跳前、跳后两数的平均，记为 $psi_0$。例如 $psi_0 (9)=ln 840+1/2 ln 3$。对 $x>1$ 有

$ psi_0 (x)=x-sum_rho x^rho/rho-ln(2 pi)-1/2 ln(1-x^(-2)). $

逐个计入非平凡零点，重根按重数计。求和时先收进 $|"Im" rho|<=T$ 的项，再让 $T$ 趋向无穷，不要任意换序。

#sub[主项为什么恰好是 $x$]

在证明中，复积分把计数问题转化为求下式在各极点附近展开时 $1/(s-a)$ 项的系数。这个系数叫*留数*。这里只核算系数，所用的积分公式与极限仍引自文献。

$ (-(zeta'(s))/(zeta(s))) x^s/s. $

例如 $s=1$ 是 $zeta$ 的一阶极点，相当于把本节开头的 $r$ 换成 $-1$。于是第一个括号在这里贡献的系数是 $+1$。另一因子在那里取值 $x^1/1=x$，所以主项恰好是 $x$。

#fresh()
#metadata(none)<ix-31.3-2>
#sub[负号、分母和另外两项]

若 $a!=0$ 是一个 $r$ 重零点，第一个括号贡献 $-r$。把 $s=a$ 代入第二个因子，就有 $-r x^a/a$。这说明为什么每个非平凡零点都带着负号和一个分母，又为什么要按重数累加。

第 30.10 节还找到了 $-2,-4,-6,dots$ 处的一阶零点。把 $a=-2j$ 代进去，两个负号相消。所有这些贡献合在一起就是

$ sum_(j>=1) x^(-2j)/(2j)=-1/2 ln(1-x^(-2)). $

最后一步可以用第 30.8 节的余弦展开，把角度取成 0，半径取为 $x^(-2)<1$。还漏了哪里？

在 0 处，$zeta$ 解析且非零，第二个因子却有分母 $s$。这里的留数是 $-zeta'(0)/zeta(0)=-ln(2pi)$，最后这个等式沿用文献的计算。

#cap[#link("https://math-sites.uncg.edu/number-theory/wp-content/uploads/sites/6/2018/01/rie.pdf#page=13")[Kudryavtseva、Saidak 与 Zvengrowski，显式公式，第 13 页]]

#sub[把两个非实数合成一个实数]

取一对共轭零点，写 $rho=|rho|e^(i phi)$。有 $x^rho/rho=x^beta e^(i(gamma ln x-phi))/|rho|$。另一项是它的共轭，两项之和等于前者实部的两倍。加上公式里的负号便得到

$ -(2x^beta)/abs(rho) cos(gamma ln x-phi). $

若 $beta=0.6$，振幅里 $x^beta$ 比 $sqrt(x)$ 多出因子 $x^0.1$。但即使这对零点恰好给出正的最大值，别的项还可能抵消它。要保证素数真的偏多，另需证明。

#fresh()
#sub[怎样找到一整段正的贡献]

仍取 $gamma>0$。令 $v=ln x$，把这对零点的贡献除以正数 $2x^beta/abs(rho)$，剩下 $-cos(gamma v-phi)$。图中横坐标是相位 $gamma v-phi$。观察曲线高于虚线的部分，它们各自从什么角度开始，到什么角度结束？

#align(center,block(width:292pt,height:119pt,{
 for j in (0,1){
  place(top+left,dx:(57+j*120)*1pt,dy:10pt,rect(width:40pt,height:46pt,fill:pale))
 }
 place(top+left,line(start:(10pt,56pt),end:(278pt,56pt),stroke:0.7pt+gray))
  place(top+left,line(start:(10pt,36pt),end:(267pt,36pt),stroke:(paint:warm,thickness:0.8pt,dash:"dashed")))
  place(top+left,dx:270pt,dy:28pt,text(size:9pt,fill:warm,[$1/2$]))
 for j in range(240){
  let y=x=>(56+40*calc.cos(x*3deg))*1pt
  place(top+left,line(start:((17+j)*1pt,y(j)),end:((18+j)*1pt,y(j+1)),stroke:1pt+sea))
 }
 for j in range(5){
  place(top+left,dx:(5+j*60)*1pt,dy:101pt,box(width:24pt,align(center,text(size:9pt,($0$,$pi$,$2pi$,$3pi$,$4pi$).at(j)))))
 }
 place(top+left,dx:264pt,dy:61pt,text(size:9pt,[相位]))
}))
#figcap("图 31-1")[相位从 $2pi/3$ 增到 $4pi/3$ 时，曲线不低于 $1/2$。每隔 $2pi$ 重复一次。]

这些区间都以 $(2k+1)pi$ 为中心，左右各长 $pi/3$。因为相位的变化量是 $gamma$ 乘 $v$ 的变化量，所以相应的 $v$ 区间长 $2pi/(3gamma)$。再由 $v=ln x$，可知 $x$ 区间的右端点与左端点之比为 $exp(2pi/(3gamma))$。这就解释了为什么下面要用两端对数之差来量区间。

#sub[这个办法还缺什么]

两条同频率、振幅相同、相位差 $pi$ 的假想曲线相加就恒为零。因此单独一对零点的贡献不能决定总和的符号。还得从素数幂的累积和转到区间内只计素数的和。解决这两个问题需要第 31.6 节引用的结果。

#sec("31.4",[选择计数窗口])

先用一个区间规定计数范围，称为*窗口*。取 $X=10$，在数轴上标出 $E=[1,2]$，并在每个 $p/10$ 处标点，其中 $p$ 遍历素数。落在窗口里的点来自 11、13、17、19。若把各点到原点的距离都翻倍，窗口里便只剩 5 和 7 对应的点。

从这一节起，$s$ 改作正实数，表示上面用的伸缩倍数。文献 4 第 2 节在有理数情形使用下面的素数加权和。每个合格的素数只算一次，高次幂不参加。

$ S(X,s;E)=sum_(p " 为素数，" s p/X in E) (p-1)/p^2 ln p. $

把 $s=1$ 代进去，我们能算出

$ S(10,1;E)&=10/121 ln 11+12/169 ln 13 \
&quad +16/289 ln 17+18/361 ln 19 \
&approx 0.684. $

#sub[用什么数来比较]

取 $0<a<b$，把区间 $[a,b]$ 的*对数长度*定义成 $ln(b/a)$。几段区间若只有端点可能相交，就把各段的对数长度相加，记作 $abs(E)_"log"$。例如 $[1,2]$ 和 $[10,20]$ 的对数长度都是 $ln 2 approx 0.693$。

缩放整个区间，两个端点同乘一个数，对数长度就保持不变。这样一来，窗口的大小有了固定的量法。可为什么偏偏要拿素数的和与它比较？

#fresh()
#metadata(none)<ix-31.4-1>
#sub[固定素数后，哪些伸缩倍数会选中它]

仍取 $X=10$，$E=[1,2]$。素数 7 入选的条件是 $1<=7s/10<=2$，即 $10/7<=s<=20/7$。下图每行的绿线段表示一个素数入选时 $s$ 的范围。横坐标为 $ln s$，橙线分别对应 $s=1$ 和 $s=2$。先看哪条竖线穿过了 7 这一行的绿线段。

#sketch(298,123,((33,18,291,18,gray),(33,44,291,44,gray),(33,70,291,70,gray),(33,96,291,96,gray),(207,18,287,18,sea),(168,44,248,44,sea),(116,70,196,70,sea),(97,96,177,96,sea),(127,5,127,107,warm),(207,5,207,107,warm)),((207,18,sea),(287,18,sea),(168,44,sea),(248,44,sea),(116,70,sea),(196,70,sea),(97,96,sea),(177,96,sea)),((6,11,[$5$]),(6,37,[$7$]),(6,63,[$11$]),(6,89,[$13$]),(112,109,[$s=1$]),(193,109,[$s=2$])))
#figcap("图 31-2")[图中只列出四个素数。左边的竖线选中 11、13，右边的选中 5、7。]

换成 13，所对应的线段比 5 的更靠左。各段在图上却一样长，因为

$ ln(20/p)-ln(10/p)=ln 2. $

把竖线穿过的各段的权重相加，就得到图中这些素数的贡献。若要一整段伸缩范围上的贡献都大，只检查其中一条竖线就不够了。

实际计算也有了办法。在固定的正闭区间 $[a,b]$ 上，可能入选的素数都在 $[10/b,20/a]$ 内，只有有限个。把它们各自的入口和出口排好序，相邻两点之间权重和不变。检查每个间隙里一点，再查端点，就能处理无限多个 $s$。

#sec("31.5",[素数和的对数权重])

先把权重拆成 $(ln p)/p-(ln p)/p^2$。在 $X<p<=2X$ 内，若 $X$ 是正整数，第二部分的和至多是 $(X ln(2X))/X^2$，趋于零。先来研究第一部分。

记 $theta(x)=sum_(p<=x) ln p$。这个函数只在素数处跳。这里引用素数定理的一种写法，$theta(x)/x ->1$，参见文献 4 第 1、2 节的素数区间估计。

先在 $(2,6]$ 中练一遍，只有 3 和 5 两个素数。把 $1/3$ 写成 $1/6+integral_3^6 1/t^2 dif t$。对 $1/5$ 也照做。第一式乘 $ln 3$，第二式乘 $ln 5$，再相加。两个积分的起点不同，怎样合起来？

在 $2<=t<3$ 时，权重是零。到 $3<=t<5$ 时，权重是 $ln 3$。到 $5<=t<=6$ 时，权重是 $ln 3+ln 5$。恰好就是 $theta(t)-theta(2)$。换成 $(X,2X]$，写 $1/p=1/(2X)+integral_p^(2X) 1/t^2 dif t$。与 $p$ 对应的积分从 $p$ 才开始，故走到 $t$ 时，权重是 $theta(t)-theta(X)$。项数有限，逐段合并便得到

$ sum_(X<p<=2X) (ln p)/p
&=(theta(2X)-theta(X))/(2X) \
&quad +integral_X^(2X) (theta(t)-theta(X))/t^2 dif t. $

#fresh()
#metadata(none)<ix-31.5-1>
#sub[下端点的贡献藏在两个地方]

上页末式中的 $theta(X)$ 有两份。一份已经除以 $2X$。另一份在积分里，它与 $t$ 无关，所以可以提出去。两份合在一起是

$ -theta(X)/(2X)-theta(X) (1/X-1/(2X))=-theta(X)/X. $

请用 $X=2$ 核对，这一次上端点是 4。只有素数 3 入选，常数项给出 $(ln 3)/4$，积分给出 $(ln 3)(1/3-1/4)$，两部分恰好拼出 $(ln 3)/3$。

整理后，一般公式就成了

$ sum_(X<p<=2X) (ln p)/p
&=theta(2X)/(2X)-theta(X)/X \
&quad +integral_X^(2X) theta(t)/t^2 dif t. $

前两项之差趋于零。取任意小的 $epsilon>0$，在 $X$ 足够大时，整段上 $theta(t)/t$ 都在 $1-epsilon$ 和 $1+epsilon$ 之间。因此积分与 $integral_X^(2X) 1/t dif t=ln 2$ 的差至多为 $epsilon ln 2$。

#note[这说明固定窗口 $(1,2]$、固定 $s=1$ 时，素数加权和趋向 $ln 2$。它从哪一边靠近、能比基准多多少、窗口跟着 $X$ 变又怎样，这些都还没有回答。]

#fresh()
#sub[窗口挪动时，哪一步还能照搬]

把区间换成 $(Y,q Y]$，其中 $q>1$ 暂时只是一个固定的实数。上一页的分拆只要把 $2X$ 换成 $q Y$，$X$ 换成 $Y$。令

$ R(t)=theta(t)/t-1. $

原式右端的两个分式之差就是 $R(q Y)-R(Y)$。积分部分拆开，第一项为 $ln q$，余下 $integral_Y^(q Y) R(t)/t dif t$。只要 $Y$ 大到足以让后面所有 $|R(t)|<=epsilon$，便有

$ abs(sum_(Y<p<=q Y) (ln p)/p-ln q)
<=(2+ln q)epsilon. $

若 $Y$ 不是整数，仍可把区间内的整数个数估为 $(q-1)Y+1$。所以去掉的那部分权重不超过

$ ((q-1)Y+1) (ln(q Y))/Y^2 ->0. $

改变一个端点是否收进来，至多添减一个素数的贡献，大小也趋于零。对一个固定窗口 $[a,b]$，取 $Y=a X/s$、$q=b/a$ 就可以了。

#sub[拿这个误差去证明素数过量，行吗]

即使保证误差的绝对值小于 $0.001$，它仍可能是负的。再把窗口切成许多小段，每段有两个端点。逐段用绝对值估计，每段都要加上 $2epsilon$。当段数随尺度增长时，固定一个 $epsilon$ 便不能保证总误差足够小。

因此，要证明素数加权和比对数长度大，还得研究偏差的符号。

#sec("31.6",[窗口的平移与检验])

还用第 31.4 节的四个点。若允许看完结果才画窗口，围着 $1.1,1.3,1.7,1.9$ 各画一小段。把每段缩得再短，只要中心还在，收进来的素数一个也没少。对数长度却能任意小。这样造出来的“过量”说明不了什么。

现在要求同一个窗口在一整段伸缩范围内都有效。文献 4 定理 3.1 给出了下面的结论。这里只引用其中一个方向，限于有理数域。

#sub[引用　一个区间上的素数过量]

假如临界带内有零点偏离中线，给定 $b>0$，就能选定 $0<delta<10^(-3)$ 和 $ell>0$。令 $xi=delta/1000$。在一串趋向无穷的尺度 $X$ 上，取 $m$ 与 $X^(1/2-delta)$ 同数量级，能找到可测集合 $E$ 和区间 $I$，二者都在 $[m^(-xi),m^xi]$ 内，满足

$ abs(E)_"log"<=b, quad abs(I)_"log"=ell, $
$ S(X,s;E)>=b+m^(-1+xi) quad "对每个 " s in I. $

同数量级指两者的比值一直夹在两个固定正数之间。可测集合的对数长度用 $integral_E 1/t dif t$ 定义。下一步只需看有限个区间的并。

每次换尺度都能重选 $E,I$。但选好后，区间 $I$ 里每个 $s$ 必须共用同一个 $E$。原文第 3 节用平滑权重处理其他零点的干扰，再选择区间。第 31.3 节的一条余弦曲线只能提示思路。

#sec("31.7",[代表元与窗口的构造])

同一个窗口要适用于所有 $s$，还要限制对数长度。能否移动窗口的一部分，让长度保持不变？从下面这列数开始。

$ dots, 4/9, 4/3, 4, 12, 36, dots $

相邻两数的比都是 3。给定任意正数 $v$，把 $3^j v$ 全部写出来，$j$ 跑遍所有整数。这样的一串数叫作 $v$ 在乘以 3 的操作下的轨道。

每条轨道中恰有一个数落在 $[1,3)$。为什么？取对数，序列成了公差为 $ln 3$ 的等差数列。一个左闭右开的区间，只要长度恰好是公差，便恰好装得下其中一项。 具体地，要使 $1<=3^j v<3$，取 $j=-floor((ln v)/(ln 3))$。这个唯一选中的数叫作这条轨道的*代表元*。

#sub[代表能换吗]

把 $[1,3)$ 切成 $[1,2)$ 和 $[2,3)$。把后一段整体乘 3，得到新窗口

$ L=[1,2) union [6,9). $

看开头的轨道。它仍选 $4/3$。再看从 $5/2$ 出发的轨道。它现在选 $15/2$。一个代表移走，换上的正好是同一轨道里的下一个数。因此每条轨道仍只选一个。新窗口的对数长度为

$ ln 2+ln(9/6)=ln 3. $

把 3 换成任意素数 $q$，同样可以逐段换代表。研究稿采用闭区间，容许在端点重复，并在真正计数前削去边缘。这里的 $q$ 以后还要用作记数的底。记住，$q$ 先选定，窗口里收取的素数 $p$ 则随尺度变动。

#fresh()
#metadata(none)<ix-31.7-1>
#sub[换代表为什么还可能有好处]

用 $u=ln v$ 作横坐标，同一轨道上两点的距离是 $ln q$ 的整数倍。下图取 $q=3$，绿段保持不动，橙段从上排移到下排。比较两段橙线的长度，再看两端标的数各变成了原来的几倍。

#sketch(298,102,((15,25,279,25,gray),(15,68,279,68,gray),(15,12,15,78,gray),(147,12,147,78,gray),(279,12,279,78,gray),(98,12,98,78,gray),(230,12,230,78,gray),(15,25,98,25,sea),(98,25,147,25,warm),(15,68,98,68,sea),(230,68,279,68,warm),(122,30,254,63,warm),(246,56,254,63,warm),(244,64,254,63,warm)),((15,25,sea),(98,25,warm),(15,68,sea),(230,68,warm)),((9,82,[$1$]),(93,82,[$2$]),(142,82,[$3$]),(225,82,[$6$]),(274,82,[$9$]),(28,4,[原窗口]),(29,47,[新窗口])))
#figcap("图 31-3")[图上的距离按对数计算，刻度标出原数。橙段右移 $ln 3$，长度不变。]

表示素数的点仍留在原处。取 $X=2,s=1$。原窗口 $[1,3)$ 收进的素数是 2、3、5。新窗口 $[1,2) union [6,9)$ 收进 2、3、13、17。失去一个 5，换来两个数。权重也一定增加了吗？

实际比较，$(4 ln 5)/25 approx 0.258$，而 $(12 ln 13)/169+(16 ln 17)/289 approx 0.339$。在这个位置的确增加了。可是换一个 $s$，这个选择未必仍然占优。

这次移动增加了素数加权和，同时保持了对数长度。困难在于，对许多不同的 $s$，我们必须作同一次移动。

#sec("31.8",[规整数据与素数过量条件])

先辨认下一条引理中哪些量可以改变。譬如我们希望下面这件事成立。选定一扇窗口，无论把它放大到指定范围内的哪一个倍数，素数的加权和都超过规定的界限。要是每次知道了倍数，再另挑一扇有利的窗口，得到的结论就弱多了。

#sub[同一扇窗口要用多少次]

先把伸缩倍数缩减为两个，叫作 $s_1,s_2$。假设有两扇候选窗口，表里填的是加权和减去规定下界的差。看每一列有没有合格的窗口，再横着看有没有一行两个数都非负。

#align(center,table(columns:3,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[试选的窗口],[$s_1$],[$s_2$],[甲],[$0.02$],[$-0.01$],[乙],[$-0.03$],[$0.04$]))
#figcap("表 31-1")[两种倍数下分别都能达标，但没有一扇窗口同时达标。这里的数只为说明条件的先后。]

原来的问题要把两列换成一整片允许的倍数。除此以外，还有一层变化。做完这一轮，要把研究的数的范围移向更大的 $X$。

选好 $q$ 和 $delta$ 后，它们就保持不变。每增加一次整数 $u$，$m=q^u$ 便乘上 $q$。取 $X=m^(1/a)$ 时，$X$ 也随之增大。每到一个新尺度，可以重新安排窗口与伸缩范围。安排好以后，该尺度上的不等式就得对允许的每个倍数同时成立。

下页还会说两个正量“同数量级”。意思是它们的比值夹在两个固定的正数之间，尺度再大也不必更换这两个界。

#fresh()
#metadata(none)<ix-31.8-1>

怎样一边移窗口，一边避免把它切得过碎？按文献 4 定义 3.2，固定素数 $q$ 和 $0<delta<10^(-3)$。记 $a=1/2-delta$，$xi=delta/1000$。尺度满足 $m=q^u$ 与 $X^a$ 同数量级，$u$ 为正整数。下文只需 $X=q^(u/a)$ 这串尺度，此时 $m=X^a$。

*窗口 $L$*　它为乘 $q$ 的轨道选代表，允许端点重复，故 $abs(L)_"log"=ln q$。

*保留部分 $L^∘$*　上标表示削去边缘后留下的部分，并非拓扑中的内部。它包含在 $L$ 内。削去的对数长度至多 $m^(-3)$。保留部分到 $L$ 外面的普通距离至少为 $m^(-B)$，其中 $B>0$ 是固定常数。

*伸缩范围 $cal(H)$*　组成它的区间个数与 $ln m$ 同数量级。各段的对数长度和相邻空隙的对数长度都夹在固定的两个正数之间。

三者都在 $[m^(-xi),m^xi]$ 内，各由至多 $m^B$ 个闭区间组成。相接的段合并后，每段及每个间隙的普通长度至少是 $m^(-B)$。这些条件从充分大时起成立，文中的常数均与尺度无关。

#note[*引用　文献 4 引理 3.3*　若经典黎曼猜想失败，可选好 $delta$，再取任意大的固定素数 $q$，按上述尺度得到规整数据。对充分大的 $X$，
$ S(X,s;L^∘)>=ln q+m^(-1+xi) $
对所有 $s in cal(H)$ 同时成立。]

这是原稿另行证明的加强结果。只把第 31.6 节的 $b$ 换成 $ln q$，无法保证窗口为每条轨道选出代表，也无法保证削去边缘后仍有过量。

#fresh()
#metadata(none)<ix-31.8-2>
#sub[亲手造一组规整数据]

先只练几何条件。取 $q=3$，$m=3^u$，$X=m^(1/a)$。最简单的 $L$ 是 $[1,3]$。它在每条轨道上恰好取一个代表，只有 1 那条轨道两端都取。要削掉边缘，先用对数坐标。设 $d=m^(-4)$，取

$ L^∘=[e^d,3e^(-d)]. $

损失的对数长度是 $2d<=m^(-3)$。左端到 1 的距离是 $e^d-1>=d$。右端到 3 的距离是 $3(1-e^(-d))>=3d/(1+d)>=d$，因为 $e^d>=1+d$。所以普通距离也够大。

还要造出一批有间隙的伸缩区间。先在对数轴上每取一格就空一格，再换回原数。令 $J=floor((xi ln m)/2)$，取

$ cal(H)=union_(j=0)^(J-1) [e^(2j),e^(2j+1)]. $

每段和中间空隙的对数长度都为 1，普通长度都大于 1。段数 $J$ 与 $ln m$ 同数量级，因为 $xi$ 已固定为正数。最大端点不超过 $e^(2J)<=m^xi$。最小端点是 1，当然大于 $m^(-xi)$。

充分大时，$m^xi>3$，三个集合都装得进要求的范围，数量、长度、间隙和边距也都可以共用 $B=4$。

#note[这里只验证了规整数据的几何条件，没有计算任何素数加权和。下一章的几何下界只用规整条件，算术上界还需要素数过量。]

#fresh()
#sub[怎样在检验中认出第 31.8 节的素数]

下一章要用到两个不同的正数。一个是伸缩倍数 $s$，另一个是窗口里的位置 $l$。想让某个素数 $p$ 被选中，就得让它们满足

$ l=s p/X in L^∘. $

给定 $X,s$ 和合格的 $p$，它的 $l$ 就定了。倒过来，若 $s$ 和 $l$ 已定，符合等式的数只有一个 $p=X l/s$，它可能连整数都不是。

为什么下一章宁肯把要检查的素数范围开得很大？因为现在还不知道哪一批素数会给出过量。好在 $s,l$ 都在 $[m^(-xi),m^xi]$ 内，故所有入选的素数都有

$ X/m^(2xi)<=p<=X m^(2xi). $

当 $m>1$，这批数都在 $p>=X/m^(5xi)$ 的检验范围内。这个推理只用了窗口的端点范围，并不依靠素数过量。

#sub[区分伸缩倍数与位置的横坐标]

第 32 章给平面上的位置 $P=(s,r)$ 取横坐标 $s(P)=s$。它是重数检验中的自由坐标。上面用来选择素数的伸缩倍数若怕混淆，可以另写成 $s_0$，令 $l=s_0 p/X$。这并不要求 $s(P)=s_0$。

例如 $X=10$，$s_0=2$，$p=7$ 给出 $l=7/5$。若检验时某位置的横坐标是 $1/4$，后面要算的乘积就是 $l s(P)=7/20$。一个用来挑素数，一个用来查信号。

#sec("31.9",[综合练习　累积的增量])

当 $m$ 增大时，$m^(-1+xi)$ 趋于零。要是在计数中能把每个素数的贡献重复 $m$ 次，把第 31.8 节引用的引理 3.3 中的素数过量不等式乘以 $m$，就得到

$ m S(X,s;L^∘)>=m ln q+m^xi. $

右边第一项正好是 $ln(q^m)$。第二项有多大？取 $m>1$，令 $t=xi ln m$。附录 B.3 给出 $ln(1+t/2)<=t/2$。因此 $e^(t/2)>=1+t/2$，两边平方得 $e^t>=t^2/4$。于是

$ m^xi/(ln m)=xi e^t/t>=xi t/4 ->infinity. $

所以第二项最终比任何固定倍数的 $ln m$ 都大。我们还欠一个解释。想把素数贡献放大 $m$ 倍，怎样才能避免连另一头的费用也扩大 $m$ 倍？下一章将回到张量。

#sub[在两个要求之间插进一档]

设想每个输出还允许有一点位置调整，代价至多 $ln m$。刚才的 $m^xi$ 已经能抵掉它。可是下一章还希望有一个越来越大的数 $A$，让我们能多放 $A$ 位数字，又不占掉整个 $ln m$。

每多放一位，取值数乘 $q$，取对数后只加 $ln q$。于是要求

$ A -> infinity, quad (A ln q)/(ln m) ->0. $

最先想到 $A=floor(ln m)$。第一个条件没问题，第二个比值却趋向 $ln q$。换成 $A=1$，又失去了增长。把两者之间的几何平均数取整试试，$A=floor(sqrt(ln m))$ 两条都符合。

#note[现在有了三个不同的大小。新增数字带来的 $A ln q$ 在增长，仍比 $ln m$ 小得多，而 $ln m$ 又远小于 $m^xi$。这个次序依靠的是先固定 $q$ 和正数 $xi$，再让 $m$ 增长。]

#fresh()
#tag[第 31 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","c31",[31.1–2 素数幂的权重])[从最小公倍数找出权重，再控制幂级数的绝对值之和，推出欧拉乘积的对数导数公式。]

#scope("引用","s31.3",[31.3 显式公式])[引用文献 [8] 定理 13.1。书内计算各类极点的贡献，积分路径的移动及误差估计需读原证。]

#scope("引用","s31.5",[31.5 素数定理])[采用按素数的自然对数加权的形式。见文献 [4] 第 1、2 节的背景说明。]

#scope("书内证明","s31.4",[31.4–5、31.7–9 窗口])[在素数定理前提下证明固定区间的极限，并构造满足几何条件的窗口。不能由极限判断偏差正负。]

#scope("前沿待核","s31.6",[31.6、31.8 素数过量])[文献 [4] 定理 3.1、引理 3.3。多个零点的干扰和修剪窗口后的一致估计须查第 3 节。]

#v(12pt)
#sub[自己动笔　·　基础计算]
#drill(31,1,false)[从 $psi(10)$ 接着算到 $psi(16)$。哪些整数让它跳了？求 $psi(16)-psi(10)$ 和 $psi_0 (16)-psi(10)$。]
#drill(31,2,false)[从 $1$ 到 $30$，哪些数会使 $psi$ 跳跃，却不使 $theta$ 跳跃？求 $psi(30)-theta(30)$。]
#drill(31,3,false)[已知 $f(s)=(s-2)^3/(s+1)$。不把分子展开，写出 $-f'/f$。从答案里怎样辨认零点与极点？]
#drill(31,4,false)[取 $X=10,E=[1,2]$。先算 $s=2$ 的素数加权和，再求让 5 和 7 同时被选中的全部 $s$。这个范围内还有别的素数会被选中吗？]

#fresh()
#sub[概念辨析]
#drill(31,5,false)[在显式公式中，一对零点的实部若是 $0.6$，能不能断言所有充分大的 $x$ 都满足 $psi_0 (x)-x>sqrt(x)$？指出推理中的两个障碍。]
#drill(31,6,false)[窗口 $[1,3]$ 与 $[1,3)$ 的对数长度是否相等？它们对 $S(2,1;E)$ 的影响一样吗？若把右端改为 $5/2$ 呢？]
#drill(31,7,false)[把“每个 $s$ 都能找到一个窗口”与“有一个窗口适用于每个 $s$”写成量词。给一个只有两个伸缩倍数、两种候选窗口的例子，说明两者的差别。]

#sub[方法选择]
#drill(31,8,false)[取 $q=3$。把 $[1,3)$ 中的 $[1,3/2)$ 除以 3，其余部分乘以 3。写出新窗口，求它的对数长度，并找出 $4$ 和 $5$ 各自轨道的新代表。]
#drill(31,9,false)[设 $gamma=2$、$phi=0$，只研究 $-cos(gamma ln x-phi)$。找出包含 $e^(pi/2)$ 的最长区间，使它在整段上至少为 $1/2$。]
#drill(31,10,false)[给定 $0<a<b$。怎样在数轴上找出 $s in [a,b]$ 时 $S(10,s;[1,2])$ 的最小值？两个不同素数所给的原区间能否恰好首尾相接？取 $[a,b]=[4,5]$，看裁剪以后还剩什么。最后只把窗口改为 $[1,3/2]$，比较素数 2 和 3 在 $s=5$ 时的贡献。]

#sub[独立证明]
#drill(31,11,false)[设 $q>1$ 固定。只用第 31.5 节的结果证明 $sum_(X<p<=q X) (p-1)/(p^2) ln p -> ln q$。若让 $q$ 随 $X$ 增长，证明中的哪项要重新估计？]
#drill(31,12,false)[取 $q=2$。给 $[1,2]$ 两端分别削去普通长度 $m^(-4)$，证明削去的对数长度不超过 $m^(-3)$，并构造一个配套的 $cal(H)$ 使数据规整。]
#drill(31,13,false)[设 $xi>0$ 固定。证明对每个固定正整数 $k$，$m^xi/(ln m)^k -> infinity$。只用 $e^t>=1+t$，不引用幂级数。]
#go(31)

#start(32,[张量估计与黎曼猜想])

桌上有五张牌，写着 0、1、2、3、4。每取两张，就拿大数减去小数。一共十个差，把它们全乘起来。

$ N=1^4 dot 2^3 dot 3^2 dot 4=288=2^5 dot 3^2. $

把牌翻到背面。我只告诉你，牌上的数互不相同，都是 0 到 $B$ 之间的整数。你还能保证乘积中有几个 2，几个 3 吗？ 这里的 $N$ 仍指全部正差的乘积。

按奇偶分成两堆。同堆的牌两两相减，差一定是偶数。表中第二行数同堆的牌对，例如 4 张牌能组成 $4 times 3/2=6$ 对。哪种分法给出的保证最弱？

#align(center,table(columns:4,inset:6pt,stroke:none,fill:(x,y)=>if y==0 {pale},[两堆张数],[5 与 0],[4 与 1],[3 与 2],[同堆对数],[10],[6],[4]))

最少也有四个因子 2。按除以 3 的余数分堆，分成 2、2、1 张时，同堆对数最少，仍有两对。于是

$ 2^4 dot 3^2<=|N|<=B^10. $

右端只用了每个差不超过 $B$。左端两次分堆可以不同，因为两个整除结论都落在同一个非零整数上。翻开刚才的牌看一眼，漏掉的那个 2 来自差 4，它贡献了两个因子 2。

#note[第十章用整除性和大小夹住同一个行列式。这一次，我们要看文献 4 怎样把许多素数给出的信息合起来。先弄清这个小例子为什么还不够用。]

#sec("32.2",[按余数分组的计数下界])

把牌增加到 $M+1$ 张，仍只用 0 到 $B$ 之间的不同整数。固定一个素数 $p$，按余数分成 $p$ 堆，空堆也算。

若两堆分别有 $a,b$ 张，且 $a>=b+2$，从大堆挪一张到小堆。大堆少了 $a-1$ 对，小堆多了 $b$ 对，总数减少。一直挪到各堆相差至多一张，便得到最小值。这一步只在比较各种堆的大小，并未改变任何整数的余数。

怎样数清最均匀的分法？轮流发牌。发第 $j+1$ 张时，已经发完 $floor(j/p)$ 轮，接收这一张的堆恰好有这么多张旧牌。每张旧牌都和新牌组成一对。于是同堆对数至少为

$ sum_(j=1)^M floor(j/p). $

记全部正差的乘积为 $N$，牌对总数为 $d=M(M+1)/2$。每一对同余的牌都给出一个因子 $p$。不同素数的幂互素，所以能相乘。两端取对数、除以 $d$，得到

$ sum_(p<=M) (ln p)/d sum_(j=1)^M floor(j/p)
<= (ln N)/d <=ln B. $

#sub[每个素数对下界的贡献]

因为 $0<=j/p-floor(j/p)<1$，将各项换成 $j/p$，总共多算不到 $M$。又 $1+2+dots+M=d$，故这个下界中每个素数的贡献至多为 $(ln p)/p$，误差至多为 $M ln p/d=(2 ln p)/(M+1)$。它与第 31.5 节去掉 $1/p^2$ 那一项后的权重相同。

#sec("32.3",[整数差的乘积与规模限制])

固定素数 $q$，取 $M>=q X$，只关心 $X<p<=q X$ 的素数。上节下界中它们的贡献之和至多是 $sum (ln p)/p$。把第 31.5 节的 2 换成 $q$，就知道这个和趋向 $ln q$。

若牌上允许写 $m$ 位 $q$ 进制数，可取 $B=q^m$。右边是 $m ln q$。左边想追上它，还缺一个倍数 $m$。把 $N$ 换成 $N^m$ 行吗？每个因子确实都数了 $m$ 次，可上界也变成 $B^(m d)$。一取平均，还是同一道不等式。

#sub[换个问题，数能分清的牌]

取 $q=3,m=2$。从 0 到 26，一共有 27 个三位以内的数。每个数 $j$ 对应一行，整行只有第 $j$ 列为 1。你认出了这张表吗？它是 $I_(27)$，秩为 27。

现在把列号改成 $j$ 除以 9 的余数。比如 1、10、19 这三行都把 1 放在同一列。只剩 9 种不同的行，每一种都是不同的坐标向量，秩变成 9。恢复最高位使秩的自然对数增加了 $ln 27-ln 9=ln 3$。

一般地，从 0 到 $q^(m+A)-1$，只保留低 $m$ 位会把秩从 $q^(m+A)$ 降到 $q^m$。恢复全部位数能多出 $A ln q$。下一步要把牌分放到不同地点，看看这份增加还能留下多少。

#fresh()
#sub[多出的一位怎样才能不被猜中]

翻开高位，秩就一定会增加吗？要看翻开以前已经知道什么。取 $q=3$，低位部分记为 $u$，高位数字记为 $v$，整个数写成 $y=u+3^m v$。另取一个独立数字 $b$，只公开

$ c=(v-b) mod 3. $

先固定 $u$。每行选一个 $v$，每列选一个 $b$，填入公开的 $c$。先把 $c=2$ 的格子找出来，看看它们集中在同一行还是散在不同行。

#align(center,table(columns:4,inset:(x:13pt,y:5pt),stroke:none,fill:(i,j)=>if i==0 or j==0 {pale},[$v$ 与 $b$],[0],[1],[2],[0],[0],[2],[1],[1],[1],[0],[2],[2],[2],[1],[0]))

若只看见 $c=2$，沿表查找有三格，分别在三行。三个高位全有可能。若连 $b=1$ 一起给出，就只能选第一行了。可见要给最后一份抄件留下增量，得留心中途暴露了哪些数字。

把完整牌 $(u,v,b)$ 放在一边，另一边先读 $(u,c)$，再追加 $y$。若 $0<=u<3^m$，列名先有 $3^(m+1)$ 种，后来有 $3^(m+2)$ 种。每行只有一个 1，实际出现的各列支撑互不相交，所以秩的对数增加 $ln 3$。若事先把 $b$ 也给了，增量就成了零。

#note[这道题来自文献 4 第 2 节的构造思路。把高位留到最后，还必须同时保证每个检验素数处都够用。本章后面会看清这两个要求为什么容易冲突。]

#sec("32.4",[数值、编号与复制])

在原点 $O$ 放一张完整的牌 $j$。一个地点只读个位，另一个地点只读奇偶。每次固定 $j$，其余地点的牌就都确定了。这正是第二章那种逐项写表的办法。

设完整的牌取遍有限非空集合 $E$，其余地点分别读到 $f_1 (j),dots,f_r (j)$。文献 4 定义 4.1 称

$ T=sum_(j in E)e_j tensor e_(f_1 (j)) tensor dots tensor e_(f_r (j)) $

为*中心标签张量*。$j$ 的任意函数都叫作信号。只看某点的牌名就能算出一个信号，便说该点掌握它。一个凸多边形掌握信号，要求每个顶点单独都能算出。点和线段也允许。

#sub[两种取余会得到同一张表吗]

完整牌只有 0、1 两种。把输出 $5j$ 抄到另一个地点，就得到

$ e_0 tensor e_0+e_1 tensor e_5. $

让表里的系数都除以 5 取余。两个 1 仍是 1。两行的 1 分别落在名叫 0 和 5 的两列，秩还是 2。用余数作系数，并没有更改列名。

再把输出也改成除以 5 的余数。两行这才合用同一列，表变成

$ (e_0+e_1) tensor e_0. $

秩只剩 1。后面每增加一条腿，都要问清楚，它拿到的究竟是完整牌名，还是已经取过余数的牌名。

#fresh()
#metadata(none)<ix-32.4-1>
#sub[怎样检查某地掌握一个信号]

原点有完整的 $j$。另一个地点 $A$ 只能读到 $j$ 除以 4 的余数。现取 $j$ 从 0 到 7，问 $A$ 能不能知道 $j$ 的奇偶性？能不能知道 $j$ 除以 3 的余数？ 在表的每一列里，比较那两种可能的 $j$ 给出的答案是否相同。

#align(center,table(columns:5,inset:5pt,stroke:none,fill:(x,y)=>if y==0 or x==0 {pale},[$A$ 看到的数],[0],[1],[2],[3],[可能的 $j$],[0，4],[1，5],[2，6],[3，7],[奇偶],[偶],[奇],[偶],[奇],[除以 3 的余数],[0，1],[1，2],[2，0],[0，1]))

第一问每列只剩一个答案。第二问光看首列，0 和 4 已经给出两个答案。即使这两行的系数恰好相等，也没有办法凭牌名区分它们。

把同一地点所有牌名合成一个元组，记作 $F_A (j)$。给定信号 $z$，$A$ 能读出它，当且仅当对任意两张完整的牌都有

$ F_A (j)=F_A (j') quad => quad z(j)=z(j'). $

必要性是相同输入只能给出相同输出。充分性是每列随便选一张完整牌，把它对应的 $z$ 填在列底，条件保证答案不依赖怎么选。若此地没牌，元组只有一种，只能读出常数。

#sub[这里的“掌握”能做什么]

已知 $z=g(F_A)$，要再抄一份到原地，在基向量上规定 $e_f mapsto e_f tensor e_(g(f))$，线性延拓即可。反向把新增因子的每个基向量都送到 1，就能删掉副本。两个方向都是局部操作。这也说明往别处抄时，为什么从那些早已掌握它的顶点量起。

#sec("32.5",[辅助信号的费用])

在平面上取 $O=(0,0)$，$D=(1,0)$。从 $T$ 出发做两轮抄写，所有信号都是原点完整牌名的整数值函数。

第一轮，对每个辅助信号 $x_i$，要求有一个包含 $O$ 的凸多边形 $K_i$ 掌握它。把 $x_i$ 除以 $q$ 的余数抄到正横轴上的 $V_i=v_i D$，其中 $v_i>0$。得到的表记作 $U$。

第二轮，把 $n>=1$ 个输出 $y_1,dots,y_n$ 的完整值都抄到 $D/100$，得到 $T^+$。这里按输出位置数，两个位置即使总写着同一个数，仍算两次。

#sub[第一轮能多花多少]

沿用第五章的量法，$W(S)$ 表示凸包半周长。一个独立的 $q$ 值号码添一个地点，按自然对数记的费用增加量是半周长之差乘 $ln q$。于是给第一轮准备

$ B_0=(ln q)sum_i (W(K_i union {V_i})-W(K_i)). $

比如 $K_i$ 是 $O$ 到 $D$ 的线段。$V_i=D/2$ 不会拉长线段，费用为零。$V_i=3D$ 把长度从 1 增到 3，预算就是 $2 ln q$。

#note[*引用文献 4 引理 6.1*　信号彼此有关系时，把一个已知的 $q$ 值信号抄到新地点，增加的几何泛函值仍不超过上面对应的那笔预算。所以可以逐次用这条上界，再把各笔相加。]

#fresh()
#metadata(none)<ix-32.5-1>
#sub[为什么用半周长的差]

设绿色三角形是原有的 $K$，另加一点 $V$。沿水平方向向右投影，比较两图中 $V$ 与原来最右顶点的横坐标。对一般的单位方向 $P$，最大投影原为 $h_K (P)=max_(x in K) x dot P$，现在是 $max(h_K (P),V dot P)$。

#sketch(286,96,((17,77,107,77),(17,77,17,15),(17,15,107,77),(17,77,53,62,warm),(53,62,17,15,warm),(166,77,249,77),(166,77,166,15),(166,15,249,77),(166,15,259,21,warm),(259,21,249,77,warm)),((17,77),(107,77),(17,15),(53,62,warm),(166,77),(249,77),(166,15),(259,21,warm)),((57,55,[$V$]),(268,12,[$V$]),(2,80,[$O$]),(151,80,[$O$]),(24,52,[$K$]),(186,65,[$K$])))
#figcap("图 32-1")[左图中 $V$ 在三角形内。右图中 $V$ 在外，向右投影时最大值增加。]

记 $u_+=max(0,u)$。把单位圆上的弧长除以 2，得到积分用的 $dif mu$。把每个方向多出的投影合在一起，

$ W(K union {V})-W(K)
=integral (V dot P-h_K (P))_+ dif mu(P). $

例如 $K$ 为从 $O$ 到 $(0,3)$ 的线段，$V=(4,0)$。左边用半周长算为 $(3+4+5)/2-3=3$，所以右边的方向积分等于 3。

#sub[为什么多条信号可以一条条加]

复制一个信号后，原来的牌都还在，第二个信号仍能从指定顶点读出。对每一步应用文献 4 引理 6.1，相加时中间各项相消，总增量就不超过 $B_0$。下面解释这个引理怎样处理信号之间的依赖。
#fresh()
#sub[证明思路　怎样省去原来已经共享的部分]

把原张量记为 $A$，增添抄件后记为 $A'$。假设一个有 $d$ 种取值的信号能在集合 $S$ 的每个点读出，要把它交给更大的集合 $T$ 中的所有点。这里 $T$ 临时表示点集。若另给 $T$ 一个独立的共享号码，先在 $S$ 的一点把它限制成所需的信号，其他各点便都能收到副本。这样得到的是 $W(T) ln d$，怎样减去 $W(S) ln d$？

我们希望送出信号以后，$S$ 还能留有一个独立的共享号码。先试两个读得出信号的点和一个新点。旧信号叫 $x$，临时提供的共享号码叫 $y$，要留下的独立号码叫 $u$。设法让

$ y=u+lambda x. $

老地点知道 $x$，算 $y-lambda x$ 就得到 $u$。新地点不知 $x$，但可算 $y/lambda=x+u/lambda$。若把 $1/lambda$ 当作变量，代入 0，剩下的就是 $x$。

这里有两个困难。号码来自有限集合，$u+lambda x$ 可能根本就不在其中。在有限域里也不能说让 $lambda$ 越来越大。原文用插值处理第一个问题，用多项式在零点的取值处理第二个问题。下面给出代数计算，涉及泛函在退化下的单调性时将明确引用原文。

#fresh()
#sub[怎样在有限张表里代入任意的数]

先把 $n$ 个副本的信号合为一个，它有至多 $D=d^n$ 个值。选定 $S$ 中一点 $o$，再取 $M=(1+|T|)D$。在一个有足够多元素的域中，让 $x,u$ 取自同一组 $D$ 个不同元素，让独立的共享号码 $y$ 取自一组 $M$ 个不同元素。

对每个 $y$，构造一个在它那里取 1、在其余 $M-1$ 个点取 0 的多项式。每个别的点 $z$ 给出一个因子 $t-z$，最后归一化，就得到

$ ell_(y)(t)=product_(z!=y) (t-z)/(y-z). $

若多项式 $f$ 的次数小于 $M$，则 $f(t)=sum_y ell_(y)(t) f(y)$。两边在 $M$ 个点相等，差的次数又小于 $M$，所以差恒为零。

现在用向量 $v(t)=(1,t,dots,t^(D-1))$ 表示号码。点 $o$ 以系数 $ell_(y)(u+lambda x)$ 把号码 $y$ 变为 $u$。其余老点把 $y$ 变为 $v(y-lambda x)$，新点把 $y$ 变为 $v(y/lambda)$，其中 $lambda!=0$。指定各个基向量的像即可定义这些局部线性映射。

固定所有输出坐标，除 $o$ 以外各点的坐标相乘，得到关于 $y$ 的多项式，次数至多 $(|T|-1)(D-1)<M$。对共享号码 $y$ 求和，正好按插值公式代入了 $u+lambda x$。因此其余老点得到 $v(u)$，新点得到 $v(x+u/lambda)$。

#fresh()
#sub[从插值计算得到半周长之差]

令 $z=1/lambda$。刚才的结果已经是 $z$ 的多项式。取 $z=0$，新点就得到 $v(x)$。在指定的 $D$ 个不同数上，向量 $v(t)$ 能用同一个可逆线性映射改回各自的坐标向量。事实上，把上一页的插值多项式改用这 $D$ 个点构造，每个多项式的系数排成一行，与 $v(t)$ 相乘便能认出对应号码。

老点留下了独立的 $u$，新点得到了所需的 $x$。为什么可以把这个结论用于原来的域？这里引用文献 4 引理 6.1 证明开头用到的两个结果。可以扩到代数闭包而保持原张量的谱值。若对所有非零参数，局部变换的结果都满足同一个谱上界，而且结果各坐标为参数的多项式，那么在零点也满足这个上界。后者依赖谱值下水平集的代数闭性，见文献 2 引理 2.1、2.3。只凭普通实数极限不能得到有限域上的结论。

记泛函为 $R$。比较变换前后，利用张量积的可加性，得

$ n R(A')+W(S) ln D<=n R(A)+W(T) ln M. $

由 $ln M=ln(1+|T|)+n ln d$，两边整理再除以 $n$ 得

$ R(A')-R(A) <= (W(T)-W(S))ln d
+ W(T)/n ln(1+|T|). $

点集固定时，末项趋于零。这说明为何肯用比 $D$ 更大的共享号码。只要多出的倍数固定，平均到每份的附加费用就趋于零。

#sec("32.6",[两个损失与净增量])

上一节抄的是信号的余数。现在还要把张量表里每一格的系数也拿去取余。这两件事有什么区别？

例如两张牌上写着 1 和 4。像上一节那样把模 3 的余数抄到新地点，那里两次都收到 1。原来的牌还在，整张表里仍能区分这两项。假设另外做一步，把原牌也换成余数，并且其余位置都相同，合并时就得把两项的系数相加。若系数分别是 1 和 2，按整数加法结果是 3。若连系数都按模 3 计算，结果就是零，合并的那一项消失了。

#sub[“特征”说的是怎样的加法]

从 0 开始，一次加一个 1。在有理数里，这样做多少次也回不到 0。我们称有理数域的*特征为零*。在模 3 的余数里，依次得到 1、2、0，第一次回到零要加三次，就说这个域的*特征为 3*。一般地，若有正整数次能回到零，特征取这样的次数中最小的一个。

改变系数的算法，连矩阵的秩都可能变化。例如

$ A=mat(1,1; 1,4). $

第二行减去第一行，得到 $(0,3)$。在有理数里还能找到两个主元。在模 3 的余数域里，第二行变成全零，秩只剩 1。于是，同一张整数表换了系数域，就得重新估计能从中得到多少信息。

下页所用的两个量分别在这两种算法下计算。例子只说明为什么要分开计算。两者在一般张量上满足怎样的不等式，还要用到所引论文的比较定理。

#fresh()
#metadata(none)<ix-32.6-1>

文献 4 定理 4.2 和引理 4.3 给出配套的两个几何泛函。选定其中一对，以下始终用这一对。$H$ 量特征零下的张量，$J$ 量系数除以 $q$ 取余后的张量，两者都用自然对数。对我们这里的整数表，所引比较给出 $J(T)<=H(T)$。

先看一组假设的读数。取 $H(T)=10$，$J(T)=9$，$B_0=5$，$J(U)=12$，$J(T^+)=18$。第二轮使 $J$ 增加了 6。可是原表换到余数域，已经少了 1。第一轮只增加 3，给它准备的 5 还有 2 没用上。扣掉这两笔，真正多出的只有 3。

按文献 4 第 5.1 节，把净增量平均到每个输出上，记为

$ e(T)=(J(T^+)-H(T)-B_0)/n. $

若有两个输出，刚才的读数给出 $e(T)=3/2$。这些数字只用来检查算式。计算任意一张表时，用加减同一项的方法就能看清各项的来由。

$ n e(T)&=J(T^+)-J(U) \
&quad -(H(T)-J(T)) \
&quad -(B_0-(J(U)-J(T))). $

最后两行括号里的量都非负。第一个靠本页的比较，第二个靠第 32.5 节的抄写上界。所以若只知道第二轮的增量很大，仍不能保证 $e(T)$ 很大。还得知道会被扣掉多少。

#fresh()
#metadata(none)<ix-32.6-2>
#sub[两个几何泛函需要满足哪些条件]

一张表的系数取余前后分别用 $H,J$ 衡量。即使两者各自满足几何泛函的所有规则，也不能直接推出取余前后的不等式。先说明共有的规则，再说明文献 4 第 4 节怎样把两者联系起来。

*几何泛函* $R$ 给每个非零的带位置张量赋实数，给零张量赋 $-infinity$。位于同一地点的因子（也叫腿）合并，允许重排、改基和增删平凡腿。张量积的值相加，局部线性映射不增值，地点全乘 $a>0$ 时值也乘 $a$。

在同一非空有限地点集 $S$ 上作直和，设各项的值为 $b_j$，$w=W(S)$。若 $w>0$，结果是

$ w ln(sum_j exp(b_j/w)). $

若 $w=0$，取各项最大值。规定 $exp(-infinity)=0$，$ln 0=-infinity$。从单位张量的值为 0 就能推出共享 $q$ 值号码的值为 $w ln q$。

固定非零张量 $T$，同时改变各地点的位置。所谓*联合凸性*，是指对两组位置 $x,y$ 以及 $0≤t≤1$，
$ R(T;(1-t)x+t y)≤(1-t)R(T;x)+t R(T;y). $
例如把每一点移到新旧位置的中点，所得的值至多等于原来两个值的平均。若各下标的维数为 $r_i$，移动还满足

$ |R(T;x)-R(T;y)|<=sum_i norm(x_i-y_i) ln r_i. $

这个界可用两点间的线把每条腿送过去，再反向做一次得到。文献 4 还从其他规则证明了联合凸性。

#fresh()
#metadata(none)<ix-32.6-3>
#sub[整体泛函与局部泛函]

沿用第十七章的地方与权重。有限处 $v$ 的局部泛函 $italic("P")_v$ 保留上一页的张量积、直和、位置凸性与移动界。局部线性映射的矩阵在 $v$ 处为整时才要求不增值，这里不要求缩放地点的法则。对非零标量 $c$，改用

$ italic("P")_v (c T)=italic("P")_v (T)+lambda ln |c|_v, quad lambda>0. $

令 $c$ 遍历 $T$ 的各个系数。有限处取 $F_v (T)=max_c |c|_v$，无穷处取该嵌入下的欧氏范数。比如有理数表中只有一格为 5，其余为零，则 $F_5 (T)=1/5$，$F_3 (T)=1$，$F_infinity (T)=5$。在 $v$ 处为整，恰好说明 $F_v (T)<=1$。

#sub[文献 4 定理 4.2 的条件与结论]

可先在有理数的代数闭包 $overline(QQ)$ 上选一个几何泛函 $H$。这里的代数闭包指所有代数数，即满足某个有理系数非零多项式的复数。对每个数域 $F subset.eq overline(QQ)$、每个 $lambda>0$ 及每个有限处 $v$，都有局部泛函 $italic("P")_v$，使每个 $F$ 上的非零张量满足

$ italic("P")_v (T)<=H(T)+lambda ln F_v (T). $

固定 $F,lambda$，在满足此不等式的所有局部泛函中，取 $italic("P")_v (T)$ 的上确界 $B_v (T)$。有限处的和收敛，并且

$ sum_(v " 有限") n_v (B_v (T)-H(T))
+lambda sum_(v mid infinity) n_v ln F_v (T)>=0. $

这里 $n_v$ 是对应完备化的局部次数除以 $[F:QQ]$。即使最后只问有理数上的结论，所选 $H$ 仍须在各数域同时可用。原文证明上界时会添加代数数，同一张表不能因此更换泛函。

#fresh()
#sub[从局部泛函到余数域上的泛函]

现在取 $F=QQ$，在素数 $q$ 处固定上页允许的一个 $P_q$。可把 $lambda$ 固定成 1。引理 4.3 从它得到模 $q$ 的余数域上的几何泛函 $J$，使一切在 $q$ 处为整的表都有

$ J(overline(T))<=P_q (T)<=H(T). $

上划线表示只对系数取余。第二个不等号由 $F_q (T)<=1$ 得到。第一个不等号怎样想到？若 $overline(T)=0$，左端为 $-infinity$。以下只考察余数表非零的情形。把各点位置乘 $a$，局部谱值记为 $P_(q,a) (T)$。

#sub[把所有地点收拢到原点]

先取 $a=0$。因为表在 $q$ 处为整，又至少有一个系数 $c$ 取余后非零，故 $|c|_q=1$，$F_q (T)=1$。所有腿合并在一点，张量只剩一支非零向量。它和单格 1 能用普通线性映射互相变换，故此时整体谱值 $H$ 为零。上一页的比较就给出

$ P_(q,0) (T)<=0+lambda ln 1=0. $

反向看，只读出 $c$ 的坐标投影用到的系数只有 0、1，在 $q$ 处为整，故不会增大局部谱值。单格 1 的局部谱值为零，因为和自己做张量积不变，读数却要相加。因此

$ P_(q,0) (T)>=P_q (c)=lambda ln|c|_q=0. $

两边合起来，$P_(q,0) (T)=0$。若所有系数都能被 $q$ 整除，上面的下界就失去了关键的单位系数。

#fresh()
#sub[原点的值为什么不能省略]

有人说，一个凸函数 $f$ 总满足 $f(a)<=a f(1)$，其中 $0<a<1$。试试常函数 $f=1$。取 $a=1/2$ 就要求 $1<=1/2$，这个不等式不成立。凸性比较的是曲线与两端点连成的线段。两个端点都要算。

在这里，原来的一组位置乘 $a$，相当于按比例在原点与原位置之间插值。于是

$ P_(q,a) (T)&<=(1-a)P_(q,0) (T)+a P_(q,1) (T) \
&=a P_(q,1) (T). $

这才可以两边同除以 $a$，考察最初的增长率。引理 4.3 取

$ J(overline(T))=lim_(a arrow.b 0) (P_(q,a) (T))/a<=P_q (T). $

极限存在也能看出来。若 $0<a<b$，在 0 与 $b$ 间按 $a/b$ 插值，同理得 $P_(q,a)(T)/a<=P_(q,b)(T)/b$。这个商单调，又由移动界与原点值可知其绝对值不超过 $sum_i norm(x_i) ln r_i$。故右极限有限。它只由余数表决定并满足几何泛函的规则，这两点仍引用引理 4.3。

若 $F=QQ$ 且 $T$ 为非零整数表，所有权重都是 1。定理 4.2 还可改写成

$ 0<=sum_(p " 为素数")(H(T)-B_p (T))
<=lambda ln F_infinity (T). $

每项非负。正如本章开头不同素数都整除同一整数，这里不同素数的估计之和也只需用一次无穷处的范数来控制。

#note[以下在 $J$ 中省略上划线。$J$ 一经选定，就和 $H$ 一起固定下来。后面检验用的素数 $p$ 可以变，给张量定价的余数域仍是模 $q$ 的那一个。]

#sec("32.7",[几何尺度与高度约束])

让每张完整的牌随便带一大串新数字，再一次性把它交到 $D/100$，第二轮当然可能十分昂贵。若想用素数给它设限，就得问清楚，能交付的数究竟有多大？第一轮为了准备它用了多少个信号，送到了哪里？

从现在起沿第 31.8 节的一族规整数据工作。固定 $q,delta$，令 $xi=delta/1000$，$m=q^u$ 与 $X^(1/2-delta)$ 同数量级，沿族令 $X$ 趋于无穷。每个尺度各有一张表。按文献 4 第 5.2 节逐项检查。

#sub[先查输出的高度]

允许输出个数 $n=n(X)>=1$ 任意增长。要求存在同一个实数函数 $b(X)$，使 $b(X)/(ln m) ->0$，并对这个尺度的每个输出、每个完整牌名都有

$ ln|y|<=m ln q+b(X). $

约定 $ln 0=-infinity$。这里 $y$ 是整数，故正负同样处理。例如每个输出值都满足 $|y|<=7 q^m$，统一取 $b(X)=ln 7$ 就行。如果有一个能达到 $m q^m$，超出的量就是 $ln m$。哪怕每个尺度只有这样一张牌，也过不了这一关。

为什么高度上界中出现 $m ln q$？第 31.9 节把素数加权和乘上 $m$，第一项恰好就是这个数。超过它的部分才有可能用来估计新增的数字。

#note[“统一”管的是一个尺度内同时出现的全部牌名、全部信号和全部输出。不能先固定一个输出编号，等它合格了，再让有问题的编号跟着尺度往后跑。]

#fresh()
#metadata(none)<ix-32.7-1>
#sub[再查第一轮的规模]

辅助信号取整数值。给每个 $x_i$ 选一个非负的高度界 $h_i$，让每张牌上都有 $ln|x_i|<=h_i$。它在 $T$ 的凸多边形 $K_i$ 上可读，$O in K_i$，另有复制点 $V_i=v_i D$，$v_i>0$。

给 $x_i$ 配一块正数集合 $S_i$，称作*频带*。它由有限个有正长度的闭区间组成，远离零，满足

$ union_(a in ZZ) q^a S_i=RR_(>0), quad abs(S_i)_"log"=ln q. $

也就是第 31.7 节的选代表条件，容许端点重复。另取 $0<s_i<=min S_i$。例如要使 $l$ 跟着第 31.8 节的 $L$ 移动时，$l/m$ 仍在相应的频带内，可把整个窗口缩小 $m$ 倍，取 $S_i=L/m$。稍后就用这个选择。

#sub[怎样限制“太多”和“太远”]

要求下面各数至多是 $exp((ln m)^C)$，其中 $C$ 为固定常数，充分大的尺度共用。这叫作*准多项式上界*。

- 辅助信号个数除以 $n$。
- 各 $h_i$，各 $K_i$ 的顶点数和顶点到原点的最大距离。
- 各 $S_i$ 的区间数、最大元素。
- 各 $s_i,v_i$ 以及它们的倒数。

例如 $m^8$ 可以，因为 $8 ln m<=(ln m)^2$ 最终成立。$e^m$ 却不行，因为 $m$ 终究超过每个固定的 $(ln m)^C$。可用第 31 章最后一题验证。

#fresh()
#sub[同样远的点，哪些方向需要花钱]

为什么已算了复制费用，还要检查方向？下图两行都以 $K=[O,D]$ 为原线段，上行标出 $V=3D/4$，下行把它到原点的距离加倍。看两点中哪一个越过了 $D$。

#sketch(290,78,((24,15,166,15,ink),(24,56,166,56,ink),(166,56,237,56,gray),(130.5,15,237,56,warm),(229,49,237,56,warm),(227,57,237,56,warm)),((24,15,ink),(166,15,ink),(130.5,15,warm),(24,56,ink),(166,56,ink),(237,56,warm)),((6,7,[$O$]),(171,7,[$D$]),(115,20,[$V$]),(6,49,[$O$]),(161,60,[$D$]),(243,48,[$2V$])))
#figcap("图 32-2")[$V$ 仍在线段内，复制增量为零。$2V$ 已在线段外，向右投影时超过 $D$。]

对单位圆上的 $P=(s,r)$，记 $s(P)=s$。$h_(K_i) (P)$ 是支撑函数，给出最前投影。把满足

$ s(P)>0, quad 2V_i dot P>=h_(K_i) (P) $

的方向放进 $C_i$。文献 4 第 5.2 节还要求

$ sum_i (1+h_i)/s_i integral_(C_i) s(P) dif mu(P)
<=n m^(2+50xi). $

仍用一半弧长作 $dif mu$。例如图中每个 $s>0$ 的方向都入选，积分恰好为 1。因为它就是 $[O,D]$ 的支撑函数在单位圆上的积分，等于线段长度。若改取 $V=D/3$，则 $2V$ 还没走到 $D$，正向投影总落后，积分为零。

这里的 $h_i$ 是高度，带集合下标的 $h_(K_i)$ 是支撑函数。即使 $s_i$ 很小或 $h_i$ 很大，只要入选方向够少，仍有可能满足预算。

#sec("32.8",[乘法中的重数条件])

为什么抄牌时还要规定一块频带？回看五张牌的乘积。若一个差能被 $p^2$ 整除，我们希望把它算成两份。怎样从各因子已知的整除性，推出乘积的某个系数也能算两份？

取素数 $p>=3$，令 $F(z)=1+p z+z^2$。想让 $F(z)^2$ 的二次项系数含有两个 $p$。先看一次项乘一次项，确实得到 $p^2$。可还有别的乘法。

$ [z^2] F(z)^2=1 dot 1+p dot p+1 dot 1=2+p^2. $

方括号表示取指定幂的系数。两头的 1 一加，连一个 $p$ 都保不住。要逐项给出保证，必须查遍指数的全部拆法。

#sub[能不能单独留下中间那条路线]

这三项的 $z$ 次数都等于 2。为了分辨第一因子贡献了几次，可以把其中的 $z$ 换成 $z w$，第二因子不变。

$ [z^2] F(z w)F(z)=1+p^2 w+w^2. $

现在取 $z^2 w$ 的系数，只剩 $p^2$。第一因子的指数可记作 $(j,j)$，第二因子的指数是 $(k,0)$，两者的和为 $(j+k,j)$。图中沿横坐标为 2 的竖线观察三个点，纵坐标正好等于第一因子贡献的次数。

#sketch(280,94,((18,80,127,80,gray),(18,80,18,3,gray),(18,80,88,10,sea),(18,80,88,80,warm),(18,80,88,45,ink),(88,10,88,80,gray)),((88,10,sea),(88,45,ink),(88,80,warm)),((95,3,[$(2,2)$　全由第一因子给出]),(95,38,[$(2,1)$　两边各给一次]),(95,73,[$(2,0)$　全由第二因子给出])))
#figcap("图 32-3")[横坐标相同，纵坐标把三条乘法路线分开了。]

#fresh()
#metadata(none)<ix-32.8-1>
#sub[位置为什么不能只用普通平面上的点]

文献 4 第 5.3 节把刚才的指数对换成更一般的位置 $P=(s,r)$，原文称为动量。它与地点 $z$ 配合，给出 $z dot P$。地点告诉我们牌放在哪里，动量告诉我们怎样计算投影。这里不用把 $P$ 限在单位圆上。

相加时出现一个困难。固定 $P=(1,0)$，就能拆成 $P_1=(1/2,t)$ 与 $P_2=(1/2,-t)$，让 $t$ 越来越大。若只保留平面点，这批拆法到了极限就无处可放。若只给两个坐标添上正负无穷，又会有什么损失？

考察 $(t,t+2)$ 与 $(t,t+5)$。两列都走向 $(+infinity,+infinity)$，可用 $r-s$ 衡量时，前一列始终给出 2，后一列始终给出 5。若检验恰好要用到这个方向，两个极限就不能合并。

#sub[把所有线性读数都留下]

让 $lambda$ 遍历实平面上的线性函数 $lambda(s,r)=a s+b r$。把普通点 $P$ 换成整张读数表 $(lambda(P))_lambda$。每项都允许取扩充实数 $[-infinity,+infinity]$ 中的值。在这些表组成的乘积空间中，取所有普通读数表的闭包，记为 $cal(M)$。

#note[怎么检验一张表属于闭包？任挑有限多个读数，分别规定任意小的误差，都能找到同一个普通点把这些要求同时满足。对 $+infinity$，要求超过任给的大数，对 $-infinity$ 则相反。这就是这里所用的乘积拓扑。]

#fresh()
#metadata(none)<ix-32.8-2>
#sub[一个加号，怎么会容许不止一个答案]

普通点的加法图由三元组 $(P_1,P_2,P_1+P_2)$ 组成。在 $cal(M)^3$ 中取它的闭包。约定当 $(P_1,P_2,P)$ 属于这个闭包时，写 $P=P_1+P_2$。也就是说，能用两个普通点和它们的和，同时逼近指定的三张表。

例如 $(0,t)$ 与 $(0,c-t)$ 在 $t$ 趋向正无穷时，头一个极限与 $c$ 无关，第二个也与 $c$ 无关。每个读数不过是 $b t$ 或 $b(c-t)$，看 $b$ 的符号即可。可是两点的和为 $(0,c)$，$c$ 可以任选。

所以这里的等号描述一种允许的拆法。遇到正负无穷相消，不能自作主张把结果写成零。若某个读数两边都有限，它的加法仍是普通加法。若两边都不可能为正无穷，也不会碰到无穷减无穷。

#sub[在这些位置还能作切割吗]

每个地点 $z$ 给出一个线性读数 $z dot P$，所以凸多边形的支撑函数只需在有限个顶点的读数中取最大值。它在 $cal(M)$ 上仍有意义。即使 $s=1$、$r=+infinity$，对于线段 $[O,D]$，仍有

$ h_([O,D]) (P)=max(0,s)=1. $

取非常数仿射函数 $f(P)=lambda(P)+c$，切成 $C_(-)={P:f(P)<=0}$ 和 $C_(+)={P:f(P)>=0}$ 两闭侧。两边都收边界。后面要用这种切割，把一个信号分成两部分。

#fresh()
#metadata(none)<ix-32.8-3>
#sub[要记住每个信号在哪一级失败]

检验中，“至少通过两级”与“恰好通过两级”有什么区别？取 $m=4$。若某信号在位置 $P$ 恰好通过两级，前两级记通过，第三、四级记失败。只知道至少通过两级，后两格还不能填。为了逐级核对，定义中记录每一级上所有失败的位置。

固定检验素数 $p$，令 $k$ 为模 $p$ 的余数域。完整牌名集合为 $E$。把所有函数 $E -> k$ 放在一起，逐张牌相加、相乘，记作 $k^E$。常数函数 1 是乘法单位。

文献 4 定义 5.1 允许在另一个空间 $cal(A)$ 中记这张表。$cal(A)$ 是一个带单位的交换 $k$ 代数。也就是说，它是 $k$ 上的向量空间，另有满足结合律、交换律的乘法，分别对两边线性，且有乘法单位。允许只有零元素。还要给定一个保单位的 $k$ 代数同态 $k^E -> cal(A)$，即保持线性、乘法和单位的映射，未要求一一对应。

#sub[虚拟谱代数的第一组规则]

对每个 $x in cal(A)$，给出 $cal(M)$ 的闭子集

$ F_1 (x) subset.eq F_2 (x) subset.eq dots subset.eq F_m (x). $

这里 $F_j$ 是原文的第 $j$ 级谱。$P$ 不属于 $F_j (x)$ 才叫作 $x$ 在 $P$ 通过第 $j$ 级。记 $tau(x,P)$ 为通过的最高级，一级也没过就记 0。由于集合嵌套，通过第 $j$ 级也通过前面各级。

#note[例如 $P$ 在 $F_3$ 内却在 $F_2$ 外，就有 $tau=2$。记失败集的好处是，乘法只需从末级失败集里挑选可能的拆法。]

#fresh()
#metadata(none)<ix-32.8-4>
#sub[零、加法和乘法分别给出什么保证]

继续定义 5.1 的第一组规则。末级失败集 $F_m (x)$ 为空当且仅当 $x=0$，且 $F_m (1) subset.eq {0}$，这里右边的 0 是原点。对每一级和每个非零标量 $c in k$，要求

$ F_j (x+y) subset.eq F_j (x) union F_j (y), $
$ F_j (c x)=F_j (x). $

所以两项各通过第 $j$ 级，它们的和就通过。若两项恰好互为相反数，和甚至处处通过全部等级。集合包含写成等号就太强了。

#sub[第二组规则　把所有乘法路线列全]

给定 $x,y$ 与位置 $P$。只考察满足以下条件的拆法，

$ P=P_1+P_2, quad P_1 in F_m (x), quad P_2 in F_m (y). $

对每种拆法，写下一个数 $b(P_1,P_2)$。一般把 $tau(x,P_1)$ 和 $tau(y,P_2)$ 相加。只有在 $P_1=P_2=0$ 时改取两数的较大值。要求

$ tau(x y,P)>=min(m,min_((P_1,P_2)) b(P_1,P_2)). $

没有符合条件的拆法时，里面的最小值按正无穷算，于是全部通过。若 $m=4$，两种拆法分别给出 $3+2$ 和 $1+2$，且都不遇到双零例外，只能保证通过第 3 级。实际可以更高。

#note[取最小值的道理和本节开头相同。只检查最喜欢的那一项会漏掉别的拆法。双零时改取较大值是定义的一部分，文献 4 第 9 节的局部估计在这里给出的保证较弱。]

#fresh()
#metadata(none)<ix-32.8-5>
#sub[第三组规则　切开一个信号]

设 $f$ 把位置分成两侧 $C_(-),C_(+)$。要能找到两个 $k$ 线性映射 $pi_(-),pi_(+)$，都从 $cal(A)$ 到自身，使任意 $x$、任意一级 $j$ 都有

$ pi_(-) x+pi_(+) x=x, $
$ F_j (pi_(-) x) subset.eq F_j (x) inter C_(-), $
$ F_j (pi_(+) x) subset.eq F_j (x) inter C_(+). $

每作一次切割，可以另选映射。切割固定后，同一对映射必须对所有元素、所有级别都管用。这项要求让我们能把落在不同区域的困难分开处理。到此，带有指定同态、失败集和三组规则的代数才叫作*虚拟谱代数*。

#sub[造一个能逐条检查的例子]

取 $cal(A)=k^E$，同态就用恒等映射。给每个非零函数的每一级都配上集合 ${0}$，零函数的各级全为空。单点集闭，因为任一别的表至少有一项读数与它不同。

加法满足包含关系，非零倍数不改失败集。乘法中，若有一个因子为零，乘积全过。两个都非零时，只可能在原点有拆法，那里只要求至少过零级。即使乘积为零也符合要求。

最后作任意切割。选包含原点的一侧，让这一侧的映射取恒等，另一侧取零映射。若原点在边界，两边任选其一即可。这样三条式子都成立。

#note[这只验证了一个代数的规则。下一节的检验要对所有满足起始条件的代数成立，验证这个例子还不够。]

#fresh()
#sub[怎样让每个因子都至少通过一级]

取 $m=4$。想让四个因子在横坐标合计为 1 时各出一级。若只知道它们都在 $s=1/4$ 通过第 1 级，还可能碰到 $1=1+0+0+0$。怎么禁止这种拆法？

若每个因子的末级失败集都限制在 $s<=0.26$，四个横坐标要凑成 1，每个就都至少是 $1-3 times 0.26=0.22$。所以只要每个因子在 $[0.22,0.26]$ 都过一级，就有希望。要证明它，必须按两因子的规则一步步来。 下面的归纳命题同时记录两个范围。前一个限制可能的拆法，后一个说明在这些拆法里能保证多少级。

#sub[文献 4 例 5.2 的归纳证明]

取 $m>=2$，$1/m<=beta<1/(m-1)$。设每个因子末级失败集都在 $s<=beta$，且在 $1-(m-1)beta<=s<=beta$ 都过一级。证明前 $j$ 个因子的乘积满足两件事。

- 末级失败集在 $s<=j beta$ 内。
- 在 $s>=1-(m-j)beta$ 处通过第 $j$ 级。

当 $j=1$ 时，所需的区间正好从 $1-(m-1)beta$ 起，超出 $beta$ 已全过。

归纳时拆出第 $j$ 个因子。任一允许的拆法都满足 $s(P_1)<=(j-1)beta$ 和 $s(P_2)<=beta$。两坐标都不会是正无穷，故没有无穷相减的问题，横坐标能相加，得 $s<=j beta$。更靠右就没有拆法，第一件事得证。

若 $s>=1-(m-j)beta$，任一坐标若为负无穷，总和也会是负无穷，矛盾。因此只要有拆法，两坐标就都是有限实数，可以移项，

$ s(P_1)>=1-(m-j+1)beta>0, $
$ s(P_2)>=1-(m-1)beta>0. $

前一项由归纳假设过 $j-1$ 级，后一项过 1 级。两位置都非零，能用加法。任一拆法都给出 $j$ 级，归纳完成。取 $j=m$，就覆盖了 $s=1$ 的整条线。

#sec("32.9",[合格族的检验])

按文献 4 定义 5.3，沿第 31.8 节的规整数据，先定好某一尺度的原表 $T$、辅助信号及所有配套数据和输出。接着做下面这项检验。这里限于有理数域，所以原文的域自同构只有恒等映射，每个素数都能检验。

任选一个素数 $p>=X/m^(5xi)$，再任选一个 $l in L^∘$。取 $k$ 为模 $p$ 的余数域。整数信号先逐值对 $p$ 取余，得到 $k^E$ 的元素，再通过给定同态送进 $cal(A)$。

考虑满足下列两个起始条件的*所有*虚拟谱代数。$P$ 跑遍第 32.8 节的 $cal(M)$，$s(P)$ 是它的横坐标。

*原表给的保证*　若 $k$ 值函数 $z$ 在原表 $T$ 的凸多边形 $K$ 上可读，则在 $h_K (P)>3/4$ 的每一处，$z$ 都通过第 $m$ 级。这个条件适用于一切这样的 $z,K$。

*辅助信号给的保证*　对每个 $x_i$，当 $l s(P)$ 落在 $S_i$ 的内部，并且 $V_i dot P>3/4$ 时，$x_i$ 通过第 1 级。各信号共用同一个 $l$。两个支撑条件中的大于号都是严格的。

#result("重数检验")[无论怎样选 $p,l$ 以及满足两个起始条件的代数，每个输出 $y$ 都要在 $s(P)=1$ 的每一处通过第 $m$ 级。纵坐标没有限制。]

一族表若符合第 32.4、32.5 节的放置与掌握条件、第 32.7 节的规模、高度、频带与方向预算，并在所有充分大的尺度通过本页检验，就称为*合格族*。

#fresh()
#metadata(none)<ix-32.9-1>
#sub[先找一个最容易合格的族]

怎样让一个输出在横坐标为 1 的所有位置都过第 $m$ 级？先想原表能做的事。把输出本身就在 $D$ 抄一份，可不可以？

取 $E={0,1,dots,q-1}$，原点和 $D$ 各拿一张完整牌 $j$。不安排辅助信号，唯一输出是 $y=j$。对每个尺度都照做。各输出小于 $q$，高度合格。没有辅助信号，预算就是零。

取任意允许的 $p,l$ 和代数。模 $p$ 后的 $y$ 在 $[O,D]$ 上可读。只要 $s(P)=1$，就有

$ h_([O,D]) (P)=max(0,s(P))=1>3/4. $

因此第一项起始条件直接给出第 $m$ 级。纵坐标是有限数还是无穷都没关系。这族确实合格。 合格以后还要算净增量。下图只比较最左与最右两点，新副本有没有改变它们的距离？

#sketch(285,54,((29,20,260,20,sea),),((29,20,sea),(46,20,warm),(260,20,sea)),((15,29,[$O$]),(42,0,[$D/100$]),(256,29,[$D$]),(94,27,[凸包没有变长])))
#figcap("图 32-4")[为区分左端两点，图中放大了它们的间距。实际 $D/100$ 到原点的距离是全长的百分之一。]

再算净增量，原表是两地共享一个 $q$ 值号码，$H(T)=ln q$。最终抄件在 $D/100$，三个点的凸包仍是原来的线段，故 $J(T^+)=ln q$。结果是 $e(T)=0$。

为了便于验证重数条件，我们预先把输出交给了远处的地点。这使最后一次复制的增量为零。如果只提供若干因子的信息，结果会怎样？

#fresh()
#sub[倒推一次，怎样让乘法规则真的派上用场]

试着取 $m$ 个相同的因子 $x$，输出定为 $y=x^m$。拿第 32.8 节的归纳证明，最省事的是选 $beta=1/m$。需要安排两件事。

一是把 $x$ 的末级失败集压在 $s<=1/m$ 内。若它在 $K=[O,u D]$ 上可读，则 $s>0$ 时 $h_K (P)=u s$。想让每个 $s>1/m$ 都有 $u s>3/4$，最小的选择就是 $u=3m/4$。

二是在 $s=1/m$ 恰好这条线上给 $x$ 一级。沿用原表只能得到等号 $u s=3/4$，还差一点。于是启用辅助信号，选 $V=m D$，使 $V dot P=1$。再选 $S=L/m$，让所有 $l in L^∘$ 都满足 $l/m$ 落在 $S$ 内部。这里用到了削去边缘所留下的正距离。图中两行的竖线标出相同的临界位置。看哪条线段的右端严格超过它。

#sketch(298,95,((17,26,267,26,gray),(17,68,267,68,gray),(17,26,197,26,ink),(17,68,257,68,sea),(197,18,197,77,gray)),((17,26),(17,68),(197,26),(257,68)),((12,3,[$O$]),(153,1,[$(3m/4)D$]),(223,45,[$m D$]),(28,30,[原表的投影恰好等于临界值]),(29,75,[辅助点的投影超过临界值])))
#figcap("图 32-5")[同一横坐标 $1/m$，两次投影分别为 $3/4$ 和 1。]

取 $E={0,1,dots,q-1}$，以 $x(j)=j$ 作为唯一的辅助信号。原表只在 $O$ 与 $(3m/4)D$ 放完整牌。这样构造，检验确实用到了两种起始条件和乘法。还得查规模和预算。

#fresh()
#metadata(none)<ix-32.9-3>
#sub[把这一族从头核算到底]

只有一个输出 $y=j^m$，非零时 $ln|y|=m ln j<=m ln q$。辅助信号高度可取 $h=ln q$。频带 $S=L/m$ 的对数长度仍为 $ln q$，各条乘 $q$ 的轨道仍被覆盖。取 $s_1=m^(-1-xi)$，由 $L$ 的范围知 $s_1<=min S$。

频带段数至多 $m^B$，最大值至多 $m^(xi-1)$。顶点数、最远距离、复制点横坐标 $m$，连同规定要检查的倒数，都有多项式上界。方向积分等于 1，故左边总开销为

$ (1+ln q)m^(1+xi)<=m^(2+50xi) $

对充分大的 $m$ 成立。任取检验素数、窗口位置和允许的代数，上一页给出的两条保证都成立。因为同态保持乘法，输出在代数中仍是 $x^m$。第 32.8 节的归纳证明就给出所有目标位置上的第 $m$ 级。于是它是合格族。

#sub[这次能有净增量吗]

原表的值是 $(3m/4)ln q$，辅助预算是 $(m/4)ln q$。模 $q$ 抄下的 $j$ 仍有 $q$ 种。最后 $j^m$ 的完整值也恰有 $q$ 种，因为非负整数的 $m$ 次幂严格递增。于是每一地都能把自己的牌可逆地改名为 $j$，最终凸包长度为 $m$，$J(T^+)=m ln q$。净增量仍为零。

#note[这里检验无须挑选有利的代数。只需在任意一个允许的代数里，从两项起始保证走到结论。做出正增量还得设法让最后的牌含有先前没有完整交出的信息。]

#sec("32.10",[参数的增长速度])

取 $A=floor(sqrt(ln m))$，把 $m$ 位的数扩大到 $m+A$ 位。对 $0<y<q^(m+A)$，有

$ ln y<(m+A)ln q=m ln q+A ln q. $

因为 $q$ 固定，$A ln q$ 除以 $ln m$ 至多是 $(ln q)/sqrt(ln m)$，趋于零。于是多放的 $A$ 位仍在第 32.7 节容许的高度内。另一方面，第 31.9 节算过，重复 $m$ 次的素数过量至少是 $m^xi$，它最终比 $A ln q$ 大。

#sub[为什么 $m$ 要略小于平方根]

回到方向开销。假如每个输出动用 $m$ 个辅助信号，频率下界都是 $1/m$，高度有界，方向积分都在两个正常数之间，那每个输出的开销就与 $m^2$ 同数量级。预算允许 $m^(2+50xi)$，留有余地。可这笔预算还要比 $X$ 小得多。代入 $m=X^(1/2-delta)$ 和 $xi=delta/1000$，算得

$ (2+50xi)(1/2-delta) \
=1-1.975delta-0.05delta^2<1. $

于是 $m^2/m^(2+50xi)$ 和 $m^(2+50xi)/X$ 都趋于零。若取 $m=sqrt(X)$，第二个比值反会趋于无穷。

这些比较解释了数字的选择。要让多出的位真的有用，还得造出满足所有条件的表，并在扣除第 32.6 节那两笔损失以后，保住一部分增量。

#fresh()
#sub[为什么偏要选 $q$ 的幂]

上一个合格族只需要 $m$ 是大整数。第 31.8 节还要求 $m=q^u$，这是为了在乘出 $m$ 个因子时保住一个余数。对整数 $b$，费马小定理给出 $b^q equiv b$（模 $q$）。再取 $q$ 次幂，重复 $u$ 轮，就有

$ b^m equiv b quad ("模 " q). $

也可以直接证明第一步。二项式系数 $binom(q,j)$ 在 $1<=j<=q-1$ 时被素数 $q$ 整除，因为分子 $q!$ 含 $q$，分母不含。故 $(b+1)^q equiv b^q+1$。从零归纳到 $q-1$ 就已检查全部余数。

#sub[把第 32.3 节的高位再写一次]

令 $y=u_0+q^m v$，其中 $0<=u_0<q^m$，$v,b$ 都是一位数字。想在乘法规则中用到 $m$ 个因子 $b$，就把

$ y=(y-q^m b)+q^m b $

改成 $y=w+z$，其中 $z=q^m b^m$，$w=y-z$。两种减法的结果相差 $q^(m)(b^m-b)$，必为 $q^(m+1)$ 的倍数。所以只看低 $m+1$ 位，仍读出 $u_0$ 和 $(v-b) mod q$。

但对检验中的大素数 $p!=q$，$q^m$ 取余后不为零，$z$ 不能丢。要用加法规则推出 $y$ 通过，就要分别处理 $w,z$。若直接把 $b$ 和 $w$ 的低位一起公开，又能算出 $v$。这就是几何构造要同时跨过的两道难关。

#sec("32.11",[同一族上的算术与几何估计])

有了两个净增量为零的例子，能否让净增量一直增长？下面两条研究结果都用第 31.8 节的规整数据和第 32.6 节的同一对 $H,J$，都取有理数域。

先回忆第 8.5 节。上极限不超过零，就是说任意画一条高于零的水平线，走得足够远，后面所有读数就都在这条线下。

#note[*引用文献 4 定理 5.5　算术上界*　若规整数据还满足第 31.8 节的素数过量条件，那么每个合格族都满足
$ limsup_(X->infinity) e(T)<=0. $]

这一步由原文第 9 至 12 节证明。它把重数检验转成各个素数处的估计，再借助整体比较合并。

#note[*引用文献 4 定理 5.6　几何下界*　对充分大的固定素数 $q$，有了规整数据，就存在一个合格族，使
$ e(T)>=(c ln q)/100 A-o(A), $
$ c=1/2 integral_2^3 1/(1+t^2)^(3/2) dif t. $]

原文第 13 至 20 节只用窗口的几何条件，不用素数过量。$q$ 的门槛可以在选窗口以前确定。区间 $[2,3]$ 上 $1+t^2<=10$，故 $c>=1/(2 dot 10^(3/2))>0$。

请在纸上把“每个”和“存在一个”分别圈起来。如果没有合格族，上一条上界仍然可以成立。下界恰好给出了一个具体要接受上界检查的族。

#fresh()
#sub[把两个估计都写成整批输出的不等式]

把算术上界还原成整批的写法。文献 4 的不等式是

$ J(T^+)<=H(T)+B_0+o(n). $

这里 $n$ 可以随尺度任意增长，也可以恒等于 1。记误差为 $r(X)$，真正需要的是 $r(X)/n(X) ->0$。减去 $H(T)+B_0$ 再除以 $n$，得到 $e(T)<=r(X)/n(X)$，所以对任意 $epsilon>0$，充分靠后都有 $e(T)<epsilon$。这正是上极限不超过零。

反过来，若已知上极限不超过零，取 $r(X)=n max(e(T),0)$，就有 $r(X)/n ->0$。因此两种写法确实等价。请留心，这并不要求 $e(T)$ 自身趋于零，例如恒为 $-1$ 也满足上界。

几何下界则可以写成

$ J(T^+)>=H(T)+B_0+n(k A-r_1 (X)), $
$ k=(c ln q)/100>0, quad r_1 (X)/A ->0. $

代入第 32.6 节的恒等式，这条下界要求第二轮增量扣掉两笔损失后，每个输出仍至少留下 $k A-r_1 (X)$。第 32.9 节中两个合格族都没有留下这一部分。

#note[几何构造保证的是合格性和这条下界同时成立。单独找到一个通过检验的族，再另找一个增长很快的族，拼不出第 32.12 节的矛盾。]

#fresh()
#metadata(none)<ix-32.11-2>
#sub[读到哪一步算是证明了哪件事]

回想第 32.8 节。我们已经能从两个起始条件推出某些乘积能通过指定的级别。能否因此认定 $J(T^+)$ 已受控制？还不行。标记说的是模 $p$ 的函数在哪些位置通过检验，$J$ 衡量的却是模 $q$ 的整张表。

#sub[算术上界还做了哪些工作]

文献 4 第 9、10 节处理每个检验素数处的重数不等式，并把对所有虚拟谱代数成立的条件转成有限的检验。第 11、12 节把这些局部结果和高度、方向开销以及素数和联系起来。第 32.6 节的整体比较说明了为什么希望这样合并。然而从“通过第 $m$ 级”到“能用上 $m$ 倍的素数贡献”的论证，仍用到了这些外引结果。

#sub[几何下界还做了哪些工作]

第 32.10 节试着把一个数字写成 $b^m$。原文第 13、14 节把许多个数字的构造合起来。它要保证重数，还要处理进位，保证已知高位以后，原有读数没有损失太多。后续章节负责建立构造单个数字所需的估计。

例如原文第 14 节在组装时把方向开销估到 $n m^(2+12xi)$，从而满足第 32.7 节的要求。这一项即使算对了，也还要检查最终增量。只有把所有损失合起来压在每个输出 $o(A)$ 的范围内，上一页的正主项才能保住。

#note[下面可以独立核对从引理 3.3、定理 4.2、引理 4.3、定理 5.5 和 5.6 到经典黎曼猜想的逻辑推导。以上五项作为引用前提，它们各自的证明仍需查阅文献 4。]

#sec("32.12",[反证的最后一步])

假定经典黎曼猜想失败。第 30 章让我们只考虑临界线右侧的带内零点。调用文献 4 引理 3.3，固定 $delta$，挑一个够大的素数 $q$，使它越过几何下界的门槛。沿第 31.8 节的尺度，得到一套满足素数过量不等式的规整数据。

选定配套的 $H,J$，从此不换。对这组数据应用几何下界，得一个合格族。记 $k=(c ln q)/100$，这个数固定且为正。因为 $A$ 趋向无穷，第八章的小写 $o$ 告诉我们，充分靠后时余项的绝对值小于 $k A/2$。因此对这个族有

$ e(T)>=k A/2 ->+infinity. $

先记下一个尺度，过了它以后，净增量总是大于 1。

再看同一组数据。它满足素数过量条件，所以算术上界适用于刚才的族。它的上极限至多是零。于是还有一个尺度，过了它以后，净增量总是小于 1。

#sub[两条估计何时同时成立]

取一个超过上述两个界限的尺度，就要求同一个数既大于 1 又小于 1。矛盾来自最初关于带内零点偏离中线的假设。接受上述引理和定理，就推出每个带内零点的实部均为 $1/2$。

#note[本节给出文献 4 第 5 节最后的归约。书内没有独立证明引理 3.3、比较泛函的存在性和两条主估计。逐项核查这些前提仍需研读原文。]

#fresh()
#metadata(none)<ix-32.12-1>
#sub[把这段反证按依赖次序重新走一遍]

试想把纸横着分作两栏。左栏只写为选定对象而用的条件，右栏只写用这些对象得到了什么。遇到一个选择，就问一次，后面还能不能改它？

#align(center,table(columns:(1fr,1fr),inset:(x:7pt,y:6pt),stroke:none,fill:(i,j)=>if calc.rem(j,2)==0 {pale},
[已经知道的条件],[从这里得到的对象或结论],
[有偏离中线的带内零点],[引理 3.3 允许先定 $delta$，并任取够大的合格素数 $q$。],
[几何定理允许先定 $q$ 的门槛],[越过门槛，选同一个 $q$。取一族有素数过量的规整数据。],
[这个 $q$ 已固定],[定理 4.2 和引理 4.3 给出一对能配套使用的 $H,J$。],
[有规整数据，$q$ 够大],[定理 5.6 选定一个合格族，此族的 $e(T)$ 趋向正无穷。],
[同一数据还有素数过量],[定理 5.5 适用于每个合格族，当然包括上一行的那个族。]))

如果先按几何条件选出一套窗口，再凭假设另找一套使素数过量的窗口，两边得到的结论可能落在不同的数据上。第 31.8 节造的简单例子正好提醒我们，规整本身没有把素数过量写进去。

反证真正需要同时成立的是，存在一族数据既满足几何定理的条件，又满足算术定理的额外条件。选取次序让这件事有了保障。以后的极限只让尺度 $X$ 增大，$q$ 和两个泛函都固定。

// HISTORY 32
#fresh()
#metadata(32)<hist32>
#metadata(32)<middle>
#story([数学史　·　第 32 章],[把“有无穷多个”改成“每一个”],2)

每十个正整数涂红一个，其余涂黑。黑点有无穷多个，所占比例也有十分之九。能断言所有点都是黑的吗？

把黑点看作落在中线上的零点。下面几个历史结论分别说明了什么？

*右边界上还有零点吗？*　1896 年，阿达马和德拉瓦莱·普桑各自证明了素数定理。其中一个关键正是第 30 章研究的 $"Re" s=1$ 上的非零性。它仍未排除实部在 $1/2$ 与 1 之间的零点。

*中线上有多少个零点？*　1914 年，哈代证明中线上有无穷多个零点。1942 年，塞尔伯格证明它们至少占一个固定的正比例。下图第二行只有平方数涂黑，第三行则把黑红两色互换。比较两行黑点所占的比例。

#sketch(310,68,(),(..range(1,26).map(j=>(68+9.6*(j - 1),10,if calc.rem(j,10)==0 {warm} else {ink})),..range(1,26).map(j=>(68+9.6*(j - 1),32,if (1,4,9,16,25).contains(j) {ink} else {warm})),..range(1,26).map(j=>(68+9.6*(j - 1),54,if (1,4,9,16,25).contains(j) {warm} else {ink}))),((0,4,[逢十涂红]),(0,26,[平方涂黑]),(0,48,[平方涂红])))
#figcap("图 32-6")[每行只画前 25 个整数。第二行前 $N$ 个点中只有 $floor(sqrt(N))$ 个黑点，比例趋于零。]


*能不能逐个查过去？*　普拉特和特鲁吉安用区间算术严格验证了 $0<"Im" s<=3 dot 10^12$ 的全部零点都在中线上。这个大数给的是高度上限。超过这条水平线，计算的保证就用完了。

#cap[#link("https://www.claymath.org/collections/riemanns-1859-manuscript/")[黎曼手稿]　#link("https://mathworld.wolfram.com/PrimeNumberTheorem.html")[素数定理史]　#link("https://mathworld.wolfram.com/RiemannHypothesis.html")[中线零点史]　#link("https://arxiv.org/abs/2004.09765")[普拉特、特鲁吉安原文]]

#fresh()
#metadata(32)<histai>
#metadata(32)<ratio>
#story([数学史　·　第 32 章],[Claude 的研究结果在数什么],5)

“超过三分之二”指的是哪些零点？Anthropic 邀请当时尚未公开的 Claude 研究版本尝试黎曼猜想。要读懂 2026 年 8 月论文给出的比例，得先看分子和分母分别怎样计数。

画两条水平线，高度分别为 $T$ 和 $2T$。只看虚部大于 $T$ 且不超过 $2T$ 的带内零点。分母 $N$ 按重数计，一个二重零点记两次。分子 $S$ 只数落在中线上的单零点，碰上二重零点，即使在中线上，也不计入 $S$。对照下表的第二行数据，看看两个计数差在哪儿。

#align(center,table(columns:(1.4fr,1fr,1fr),inset:5pt,stroke:0.4pt+gray,fill:(i,j)=>if j==0 {pale},[练习用的假设数据],[计入 $N$],[计入 $S$],[中线上的 8 个单零点],[8],[8],[中线上的 1 个二重零点],[2],[0],[线外的 2 个单零点],[2],[0]))
#figcap("表 32-1")[这是练习计数的虚构清单。$S/N=8/12$，落在中线上的重数却占 $10/12$。]

论文定理 A 给出的一个下界是 $0.67250 dots$。确切地说，当 $T$ 增大时，$S/N$ 的下极限至少为这个常数。用第 8 章的话说，把门槛放低到 $0.672$，过了某个起点，各段中相应的比例都超过这个值。它没有指定你手上这段是否已经足够高。

回到上页的图。画到一万个点时，三行的黑点各有 9000 个、100 个、9900 个。最后一行只有平方数涂红。黑点的比例趋于 1，红点仍有无穷多个。因此即使把比例的下界提高到 1，也不能由此推出所有零点都在中线上。

#cap[#link("https://www.anthropic.com/research/riemann-zeta")[Anthropic 的研究说明]　#link("https://assets.claude.com/95c246936988e43127bc6b2ceb7077c1dad2d68e.pdf")[8 月 11 日稿，定理 A]]

#fresh()
#metadata(32)<leanstory>
#story([数学史　·　第 32 章],[学生时代打算花几十年做的题],5)

数学家 Levent Alpöge 在一份四页的自述里回忆，他读书时有个没对别人说的打算。几十年后，他想试试黎曼猜想。从学生时代起，凡是将来可能有用的工具，他都想认识一下。

2026 年 11 月 20 日，他公布了和 Claude 合作得到的黎曼猜想证明及其形式化文件。他讲到一个细节。在一个简化的情形里，他看出两种很不相同的办法也许能配合，接着把问题引到了相应的一般情形。到最后一段，Claude 的进展快得让他自己吃惊。他写道，虽然形式化已经完成，自己接下来仍要理解这段很长的论证，设法把它简化，写出来，讲给人听。

*已经有了证明文件，为什么还要查题目？*　请你判断下面这行命题。

$ 0<"Re" s<1, quad zeta(s)=0, quad "Re" s<=1/2
  quad ==> quad "Re" s<=1/2. $

这里故意把结论列为最后一个条件。所得命题总成立，却不能用来回答黎曼猜想。检查形式化证明时，除了推理规则，还得检查所证明的命题与原题是否相符。

Lean 是一个可以让计算机逐步检查形式证明的系统。11 月的联合核验声明里，Lean 和 Mathlib 社群分别介绍了如何编译 Alpöge 的证明，再把代码所证的命题与独立列出的标准陈述对照。这次核验针对他的证明，不能代替对文献 [4] 的核验。12 月 4 日，克雷数学研究所又谈到人们充分理解证明还要付出的努力。

#cap[#link("https://alpo.ge/remark.pdf")[Alpöge 自述，第 1 页]　#link("https://leanprover-community.github.io/blog/posts/riemann-hypothesis/")[联合核验声明]　#link("https://www.claymath.org/news/millennium-prize-problems-update/")[克雷数学研究所说明]]

#fresh()
#metadata(32)<histchat>
#metadata(32)<ryu>
#story([数学史　·　第 32 章],[孩子睡着以后，再试一种办法],5)

2023 年，加州大学洛杉矶分校的 Ernest Ryu 拿跨时区排会议的题试过 ChatGPT。它有时还知道尽量避开与会者睡觉的时段，算出的时间却未必对。两年后，他又试了 OpenAI 的 GPT-5。这回的问题来自他的本行。

想象小球沿着碗壁往最低处滚。给它添点惯性，也许能早些到达碗底，可它会不会冲过头，来回摆得越来越厉害？这是个比喻。Ryu 想研究的是一种加速算法，能否把“走得更快”和“不会失稳”这两件事放在同一个论证里。

据他在访谈里的回忆，孩子睡了，他还在接着试。三天里大约十二个小时，前后试了将近十二条路。起作用的那个建议，按模型写出来的样子仍有错。Ryu 从重新排列过的等式里看出一处有用的结构，自己把它推严密，再拿更具体的问题去检验。这条路终于走通了。他提到一个习惯。让模型复查推理时，另开一段对话，往往比接着原来的话往下问更有用。

#sub[如果是你，会把这张草稿扔掉吗]

草稿上写着“$a^2+b^2=(a+b)^2$，所以知道和就知道平方和”。取 $(1,1)$ 和 $(2,0)$。和同为 2，平方和却分别是 2、4。右边的平方仍有用，展开它就能看出差了 $2a b$。若再知道积，就有 $a^2+b^2=(a+b)^2-2a b$。

#note[这道小题是给读者的类比。下次看见错解，可以在旁边分写两行。哪一步第一次不成立？留下哪一行，能解出一个新问题？]

#cap[#link("https://openai.com/index/gpt-5-mathematical-discovery/")[OpenAI 对 Ernest Ryu 的访谈]]

#fresh()
#metadata(32)<audience>
#story([数学史　·　第 32 章],[走廊那头，谁来听我讲这个证明],5)

有两位数学家在陶哲轩的博客上写过自己的体会。鲍登学院的 Jennifer Taback 有不少合作者，却少有同一方向的同行就在办公室走廊的另一头。研究一个自己想了许多年的问题时，她能随时向模型追问。答得不对或说得含混的时候，她也得重新想清楚，自己到底想问什么。

Henry Cohn 担心的是另一件事。假如一批很难读懂的证明陆续交来，下一位研究者想把一个条件稍微放宽，该从哪行下手？最初写证明的人省下的时间，可能要由后面许多读者重复付出。这是他的文章所说的“技术债”。试拿刚学完的反证做一次实验。

#sub[换掉一个字，最后的反证就断了]

遮住第 32.12 节最后的表，先读下面两句。

“对每个合格族，净增量的上极限都不超过零。”“有一个合格族的净增量会趋于正无穷。”

第二句给出的族也适用第一句，因而产生矛盾。若把“每个”换成“某个”，两个族可能不同，这两句话就可以同时成立。请回到表中找出保证它们适用于*同一族*的那一步。

#sub[核对你正在读的这一章]

本章介绍的是 OpenAI 于 12 月 12 日公布的另一条路线。项目把稿件和证明材料归于一个未公开名称的内部模型。文献 4 是 12 月 11 日版预印本，讨论数域上的戴德金 $zeta$ 函数。本书取有理数域，依靠其中引用的定理走完最后的反证。上文的 ChatGPT 访谈、11 月的核验声明和这份稿件各有自己的出处。

#cap[#link("https://terrytao.wordpress.com/2026/10/03/what-does-the-advent-of-powerful-ai-models-mean-for-mathematicians-like-me/")[Taback 原文]　#link("https://terrytao.wordpress.com/2026/09/15/the-technical-debt-of-ai-generated-mathematics/")[Cohn 原文]　#link("https://github.com/openai/math")[项目说明]　#link("https://github.com/openai/math/blob/main/history.md")[版本记录]　#link("https://github.com/openai/math/blob/main/lean/docs/384.md")[形式化范围]]
// ENDHISTORY

#sec("32.13",[综合练习　上界的量词])

把上一节的算术上界削弱一点，只保证每个合格族各有一个有限的上界。几何下界原样保留。还能推出矛盾吗？

能。几何下界已经选定一族。假设这族的上界为 $B$，沿着同一族向后走，$k A/2$ 终究超过 $B$。上界究竟是多少并不重要。

再把几何下界也削弱，只保证对于每个正整数 $j$，可以找到一个族，使净增量至少为 $j$。这一次就不行了。让第 $j$ 族在所有尺度上恒取 $j$，每一族单独看都有上界，可供挑选的数却任意大。

#sub[一个几乎相同，却足够用的变式]

假如几何构造只告诉我们，有一个固定正数 $c_0$，对每一个起点 $N$ 都能找到某个尺度，满足

$ X>N, quad e(T)>=c_0. $

请你先问清楚，允许每次换族吗？如果是在同一族里找尺度，算术定理给出一个起点 $N_0$，它以后总有 $e(T)<c_0/2$。把 $N$ 取为 $N_0$，立刻冲突。

假如每次临时交来一张表，能否把这些表排成一族？先依次挑出越来越大的尺度，每次让 $X$ 至少比上一次大 1。检查是否沿用同一组规整数据、同一对泛函，规模界、余项和检验是否有统一保证。若都有，把这些表留在所挑的尺度上，其余尺度填入第 32.9 节第一个合格例子，净增量为零。这样就得到一个在无穷多个尺度上超过 $c_0/2$ 的合格族，矛盾仍然成立。若只给出各自的读数，便不能直接应用算术定理。

#note[读反证时有个好用的检查办法。把出现两次的字母圈出来，逐个核对它们是否指向同一对象。五张牌的例子要检查的是同一个非零乘积，这一次还要检查同一族数据、同一对泛函以及同一串尺度。]

#fresh()
#tag[第 32 章]
#v(6pt)
#big[本章结论与证明范围]

#scope("书内证明","c32",[32.1–4 计数与信号])[由均匀分堆估计整数差的乘积，给出由局部标签读出信号的充要条件。]

#scope("证明思路","s32.5",[32.5 复制上界])[展开文献 [4] 引理 6.1 的插值计算。扩域和退化时的谱值比较须用文献 [2] 引理 2.1、2.3。]

#scope("前沿待核","s32.6",[32.6 比较泛函])[文献 [4] 定理 4.2、引理 4.3。书内证明径向极限存在，未证明其与提升的选择无关。]

#scope("书内证明","s32.7",[32.7–10 合格性])[由定义证明文献 [4] 例 5.2 的乘法归纳，核对两个净增量为零的族。]

#scope("前沿待核","s32.11",[32.11 两条主估计])[文献 [4] 定理 5.5、5.6。重数到高度的估计见第 9–12 节，正增量构造见第 13–20 节。]

#scope("书内证明","s32.12",[32.12–13 条件推导])[假定上列比较、主估计和文献 [4] 引理 3.3 成立，推出经典黎曼猜想。这里仅证明蕴含关系。]

#fresh()
#sub[自己动笔　·　基础计算]
#drill(32,1,false)[取八个不同整数，把所有正差相乘。按模 2、模 4、模 3 分别分堆。把三次结果合起来，能保证多少个因子 2 和 3？为什么按模 2 和模 4 算出的同堆配对数能相加？]
#drill(32,2,false)[取 $q=5,m=2$，低位 $u=8$、公开位 $c=3$，$v,b$ 各取 0 到 4 中的一个整数。只知道 $u,c$ 时，$y=u+q^m v$ 有哪些可能？若再知道独立数字 $b=4$ 呢？约定 $c=(v-b) mod q$。]
#drill(32,3,false)[原点拿完整牌 $j=0,dots,11$。另一地点拿两张牌，分别记 $j$ 除以 2 和 3 的余数。能从那里读出 $j$ 除以 6 的余数吗？除以 4 呢？]
#drill(32,4,false)[辅助信号只用一个，$q=5$。$K$ 是从原点到 $(0,3)$ 的线段，$V=(4,0)$。给定 $H(T)=12$，$J(T)=11$，$J(U)=14$，$J(T^+)=20$，$n=2$。求 $B_0$、两笔损失和 $e(T)$。]
#drill(32,5,false)[$K=[O,2D]$，$h_i=5$，$s_i=1/4$。当 $V$ 分别为 $3D/4,D,3D$ 时，求复制预算和方向开销。令 $q=3$。]

#sub[概念辨析]
#drill(32,6,false)[原表把 $q j$ 交到 $D$，完整牌为 $j=0,1,2$。先只对表内系数模 $q$，再把交出的值也模 $q$。分别求两张矩阵的秩和 $J$。]
#drill(32,7,false)[若 $n=m$，第 $m$ 个输出取值 $m q^m$，其余取 1。每个固定的编号最终都只有 1，这族仍满足高度要求吗？]
#drill(32,8,false)[在检验中可否先把信号对 $q$ 取余，再把得到的数字对 $p$ 取余？用 $x=8,q=3,p=5$ 说明。为什么拿最终抄件作原表的证据也不行？]
#drill(32,9,false)[$m=5$。某个乘积有两种允许的非双零拆法，级别对是 $(2,4)$ 和 $(1,3)$。规则给出的保证是多少？若只有一种双零拆法，级别对是 $(2,4)$ 呢？若没有允许的拆法呢？]
#drill(32,10,false)[普通点 $P_t=(t,2t+1)$ 与 $Q_t=(t,2t-4)$ 沿 $t ->+infinity$ 是否在 $cal(M)$ 中有同一极限？请给出一个最省事的读数。]
#fresh()
#sub[方法选择]
#drill(32,11,false)[判断 $m^20$、$exp((ln m)^3)$、$exp(sqrt(m))$ 能否作为一个合格族中 $v_i$ 的取值。若 $v_i=m^(-20)$ 呢？这里只检查准多项式界。]
#drill(32,12,false)[若 $K=[O,u D]$ 且 $x$ 在 $K$ 上可读，想使 $F_m (x)$ 落在 $s<=1/8$ 内，最小应选多大的 $u$ 才能只靠第一条起始保证办到？若另取 $V=6D$，它能在 $s=1/8$ 给出第 1 级吗？]
#drill(32,13,false)[取 $m=5$，每个因子的末级失败集都在 $s<=0.22$。想用第 32.8 节的归纳，哪一段必须保证第 1 级？只检验 $s=0.2$ 为何不够？]
#drill(32,14,false)[第 32.9 节乘方例子中，改用 $S=L/m$ 的同时，能否把 $s_i$ 写成比 $min S$ 大的数来削减开销？改选 $s_i=m^(-2)$ 是否仍过预算？]
#drill(32,15,false)[保留真正的算术上界。若几何构造只保证某一个合格族满足 $e(T)>=1/(ln m)$，还能推出矛盾吗？改成沿同一族的无穷多个越来越大的尺度有 $e(T)>=1/100$ 呢？]

#sub[独立证明]
#drill(32,16,false)[不用反复移动牌，直接推出 $M+1$ 张牌模 $p$ 的最少同余对数的闭式。若 $M+1=p a+b$，$0<=b<p$，把式子写成 $a,b,p$ 的函数，并说明何时取到。]
#drill(32,17,false)[若 $F_m (x)$ 全在仿射切割的严格负侧，证明任何满足切割规则的映射都必须有 $pi_(+) x=0$，$pi_(-) x=x$。若仅知道在闭负侧，这个结论还成立吗？]
#drill(32,18,false)[设 $q$ 为素数，$m=q^u$，$u$ 是正整数。$v,b$ 各是一个 0 到 $q-1$ 的整数，$u_0$ 是满足 $0<=u_0<q^m$ 的整数。证明 $y=u_0+q^m v$ 减去 $q^m b^m$ 后，模 $q^(m+1)$ 仍保留 $u_0$ 和 $(v-b) mod q$。若只知 $m$ 是整数，给一个失败的例子。]
#drill(32,19,false)[若只知道对每个合格族，在任意远处总能找到某个尺度使 $e(T)<1$，而几何定理仍保证有一个合格族满足 $e(T)>=k A-o(A)$、$k>0$，能否得到矛盾？若把后者也换成只在任意远处有 $e(T)>=2$ 呢？]
#go(32)

#start(33,[从三个标记点到算术几何])

第 24 章从 $3+125=128$ 出发，问 2、3、5 这三个素数能对等式里最大的数施加多强的限制。现在把等式除以 128，得到
$ 3/128+125/128=1. $
只要告诉我们第一个分数，第二个就确定了。更有意思的是，只给第一个分数，连原来的正整数三元组也能找回来。因为约定了互素，分子就是 $a$，分母就是 $c$，再一减就得到 $b$。

#sub[换成一个点，三个数的素因子还在吗]

在一条直线上取坐标为 $t=a/c$ 的点。把它模素数 $p$ 来看。若 $p$ 整除 $a$，由于 $p$ 不整除 $c$，分数变成了 0。若 $p$ 整除 $b=c-a$，就有 $a≡c$，分数变成了 1。

剩下 $p$ 整除 $c$ 的情形。分母变成零，模 $p$ 时不能除。可是倒数 $c/a$ 这时有意义，值恰好为 0。于是可以在原来的直线上补一个点，约定它在倒数坐标下是 0，记作 $∞$。

这样，三个数的素因子各自给出了一个可以观察的现象。同一个有理点，换一个素数去看，会落到不同的标记上。本章从这件小事讲起，看看改变标记、改变曲线，会提出什么新的问题。

#sec("33.2",[分子分母一起保留])

把一对不同时为零的有理数写作 $[a:c]$。把两个数同时乘以同一个非零有理数，仍表示同一点。所有这些点构成有理射影直线 $ℙ^(1)(QQ)$。$c≠0$ 时可以写成 $[a/c:1]$，余下的点都等于 $[1:0]$。

为了模 $p$，先化成互素整数对。否则同一个点写成 $[6:256]$，模 2 得到 $[0:0]$，恰好丢掉想看的信息。互素整数对只相差一个总符号，约化后仍是同一点。

回到 $[3:128]$。按图中每条线旁边的素数把上下两个数同时取余，然后把右边的整数对归一化。留意还有一条线通往三个标记以外的点。

#sketch(310,131,((62,62,158,12),(62,62,158,47),(62,62,158,82),(62,62,158,117,gray)),((62,62,ink),(158,12),(158,47),(158,82),(158,117,sea)),((0,55,[$[3:128]$]),(81,19,[模 3]),(119,32,[模 5]),(121,79,[模 2]),(78,98,[模 7]),(170,4,[$[0:2]=[0:1]$　零]),(170,39,[$[3:3]=[1:1]$　一]),(170,74,[$[1:0]$　无穷远点]),(170,109,[$[3:2]=[5:1]$　其他])))
#figcap("图 33-1")[右边四行分别在各自的素数下计算。最后一行用到 $2 dot 5≡3$（模 7）。]

三个标记可统一写成方程 $a(c-a)c=0$。这条方程在哪些素数下成立，就告诉我们哪些素数应当计入第 24 章的乘积。

#sec("33.3",[同一个素数要数几次])

以下取自然对数。把点 $P=[a:c]$ 的大小定义为
$ h(P)=ln max(abs(a),abs(c)), $
其中 $a,c$ 为互素整数。这是射影直线上的对数高度。把三个标记的集合记为 $D$，暂时排除 $P in D$。

先试一种计法。每遇到一次 $p$ 的整除就加 $ln p$，包括重复整除。于是例子中总共得到
$ ln 3+3 ln 5+7 ln 2=ln(3 dot 125 dot 128). $
这当然比高度 $ln 128$ 大。如果想知道删去重数以后会损失多少信息，就应该让每个素数至多贡献一次。记
$ N^((1))(D,P)=sum_(p∣a(c-a)c) ln p=ln r(abs(a(c-a)c)). $
这里 $p$ 只取正素数，$r$ 沿用第 24 章的记号。这样的和叫作截断计数函数。例子中它只有 $ln 30$，已经比 $ln 128$ 小了。

#sub[改掉有限多个规则会怎样]

有时要在求和时略去一个固定的有限素数集 $S$。改动的总量至多为 $sum_(p in S) ln p$，与点的高度无关。若结论中本来就允许有一个常数，这部分可以一并计入。

要紧的是“固定”二字。若看过每个分数再把分母的所有素因子列进 $S$，被略去的和就未必有统一上界了。

#sec("33.4",[三个标记为什么只给一倍高度])

文献 [23] 的定理 A 把目标写成一个高度不等式。先看它在射影直线上的系数从哪里来。多项式 $t$ 的零点在 0，换成坐标 $u=1/t$，在无穷远点附近就写成 $1/u$，有一阶极点。对于微分 $dif t$，换元公式给出
$ dif t= -1/u^2 dif u. $
在有限点，用 $t$ 作坐标，系数恒为 1。到了无穷远点，系数却有二阶极点。把零点阶数计正，极点阶数计负，总数就是 $-2$。这说明了射影直线的典范除子 $K$ 的次数。

#sub[把标记逐个加回来]

在这条直线上，可以把除子理解成带整数权的点的形式和。次数就是这些权之和，这里只用有理点。写 $K=-2[∞]$，三个标记各取权 1，则
$ K+D=[0]+[1]-[∞]. $
每个固定的有理单点对应的高度都等于 $h(P)$ 加一个有界误差。比如把标记 1 换到零点所用的坐标 $t-1$，整数对变成 $(a-c,c)$，它仍互素，并且
$ 1/2 max(abs(a),abs(c)) ≤ max(abs(a-c),abs(c))
 ≤ 2 max(abs(a),abs(c)). $
右边用三角不等式，左边用 $a=(a-c)+c$。取对数后只相差至多 $ln 2$。用高度对除子的可加性，$K+D$ 的高度就等于一倍 $h(P)$ 加有界误差。

#fresh()
#sub[从高度不等式逐步还原 abc]

把文献 [23] 的定理 A 用在有理点上，取标准的一次高度，保留全部有限素数。数域为有理数域，判别式项为零。按上页的计算，任给有理数 $0<δ<1$，除去一个真闭子集外，有
$ h(P)≤N^((1))(D,P)+δ h(P)+C_δ. $
这一页起以研究稿中的该定理为假设。射影直线上的真闭子集只有有限个点，因为一个非零齐次多项式在有限坐标下只有有限个根，另至多补上一个无穷远点。因此除去三个标记后，其他例外点可以通过增大常数全部补回。

令 $a+b=c$，$a,b$ 是互素正整数。代入 $P=[a:c]$，移项、除法、取指数依次给出
$ (1-δ) ln c &≤ ln r(a b c)+C_δ, \
 ln c &≤ 1/(1-δ) ln r(a b c)+C_δ/(1-δ), \
 c &≤ exp(C_δ/(1-δ)) r(a b c)^(1/(1-δ)). $
给定实数 $ε>0$，希望最后的指数至多为 $1+ε$。解这个不等式，取任意有理数 $0<δ≤ε/(1+ε)$ 即可。这就得到了 abc 的估计。

#note[文献 [17] 直接处理 abc。这里把它当作更一般的高度不等式的特例。两条论证借用了共同的张量比较结果，不能彼此当作独立核验。]

#sec("33.5",[如果再添一个标记])

把 $-1$ 也标出来。在模 $p$ 的直线上，落到它的条件为 $p∣a+c$。这会不会给出以前没有的不等式？

现在排除四个标记，即要求 $a c(c-a)(c+a)≠0$。四个标记使 $K+D$ 的次数变为 2。原来的几何估计若成立，就给出
$ (2-δ)h(P)≤ln r(abs(a c(c-a)(c+a)))+C_δ. $
模 2 时，$1$ 和 $-1$ 重合，素数 2 至多计一次。即使把 2 排除在外，也只要调整常数。

#sub[不用一般定理，能从三个标记推出吗]

希望把 $1,-1$ 合成一个点，又想保住 0 和 $∞$。函数 $t ↦ t^2$ 恰好能做到。它把 $[a:c]$ 送到 $[a^2:c^2]$，高度恰好加倍。新点碰到三个标记时，计数使用
$ a^2 c^2 (c^2-a^2)=a^2 c^2 (c-a)(c+a). $
取不同素因子的乘积后，平方带来的重复完全消失。把上一节三点不等式中的参数换成 $δ/2$，就得到本页的四点不等式。

比如 $P=[3:128]$，新添的因子是 $131$。若把标记 $-1$ 换成 2，直接平方不灵了。不过把坐标平移为 $t-1$，四个标记又成了 $-1,0,1,∞$，还可以照用上面的办法。

#sec("33.6",[让一个张量记住出错的位置])

上面的推导把困难集中到了定理 A。现在看研究稿怎样用到第 13 章的思想。下述小例子只演示文献 [23] 第 6 节中辨认位置的步骤。

设某种检测对普通对象输出 0，对特殊对象输出 1。把特殊对象放在 $m$ 个位置之一，记所在的位置为 $k$。另两人共享猜测 $j$，只检测第 $j$ 个位置。若 $m=3$，把每一行当成一次固定的安排，逐列看猜测的结果。

#tab3(4,[特殊位置],[$j=1$],[$j=2$],[$j=3$],[$k=1$],[1],[0],[0],[$k=2$],[0],[1],[0],[$k=3$],[0],[0],[1])
#figcap("表 33-1")[每行只放一个特殊对象。保留下来的非零系数满足 $k=j$。]

若三个位置分别记着 $k,j,j$，把这些向量按检测系数相加，便有
$ sum_(k,j=1)^m one_(k=j) e_k tensor e_j tensor e_j
 =sum_(k=1)^m e_k tensor e_k tensor e_k. $
右边是三方共享张量。原先只有两人共享猜测，代价是两点距离乘 $log m$。现在三人共享位置，代价变成三角形的半周长乘 $log m$。只要第三点不在原线段上，两者就有严格的差额。

这里必须追问，检测和放入特殊对象的代价算过了吗？若光是安排位置就已花掉这笔差额，上面的计算仍旧成立，却推不出任何矛盾。

#fresh()
#sub[为什么要在好几个素数下一起比较]

在原稿中，特殊对象和普通对象都是矩阵块。模一个指定素数检测时，普通块被消去，特殊块给出单位矩阵。困难在于，在其他素数下，可以用来近似指定差值的线性组合随素数而变。很难找出一组系数同时完成所有近似。

于是给矩阵块再加一个编号，把这个编号单独放在辅助平面的一点。对这一点作线性映射，就能挑出若干块相加。各个素数下可以选择各自的映射。文献 [23] 引用文献 [3] 的定理 A.1 和文献 [17] 的相应比较形式，将这些近似合在一起，再用二元熵估计加入精确块的代价。

#sub[原稿多出的第四点]

实际输出还带有张量幂的其他下标。原稿让第四个地点保留这些下标，再把位置复制给它，使 $m$ 个分支在四处都能区分。此时才能按直和计算下界。复制需要费用，选择辅助点的位置时，必须使这项费用小于半周长带来的净增量。

这说明为什么前两卷要反复检查，直和分块能否在每一个地点辨认。若在第四点上仍共用同一批坐标，套用四点直和公式就会高估下界。

#note[位置比较给出的是对某类局部数据的限制。研究稿还要构造辅助多项式，控制接触重数，再把标记直线上的估计推广到一般代数簇。从表 33-1 到定理 A 的这部分推导没有在书内完成。]

#sec("33.7",[从大小的限制到点数的限制])

有理点的高度若有共同上界 $B$，那么既约分子、分母的绝对值都不超过 $e^B$，点数一定有限。在更高维射影空间里，把同一个点写成没有公共因子的整数坐标，也有相同的结论。

不过有限个点的结论不能随便推广到所有曲线。比如方程 $y=x^2$，取任意有理数作 $x$，都得到一个有理点。换一条曲线，情形可能完全改变。

#sub[典范除子的次数再次出现]

对于光滑射影曲线，可以用一个非负整数 $g$ 描述其亏格。把复数点看成紧曲面时，它就是曲面有几个柄。这里引用曲线理论的公式，典范除子的次数为 $2g-2$。当 $g=0$，回到直线上的 $-2$。当 $g≥2$，即使不作标记，次数也已经为正。

在后一情形，典范除子本身给出一个可以控制点的大小的高度。以它作为文献 [23] 定理 A 中的辅助高度，取空标记、固定数域上的有理点。截断计数为零，判别式项有界，取 $δ=1/2$，就有
$ h_(K)(P)≤1/2 h_(K)(P)+C, quad h_(K)(P)≤2C. $
有限个例外点另计。借助数域上的高度有界有限性定理，就得到曲线只有有限多个这样的点。这一曲线结论已有法尔廷斯的证明，读者不必以新稿为依据来接受它。

若维数再高，真闭子集本身就可能包含整条曲线。文献 [23] 关于强邦比耶里–朗猜想的部分进一步研究要从哪里排除这些点。

#sec("33.8",[沿两条不同的线索读原稿])

前一卷里，矩阵在复数和素数处的两种描述已经出现过。最后看两个需要更多预备知识的例子，先辨清原稿要比较的量。

#sub[同一对象给出两个群]

给定数域上的阿贝尔簇，例如一条带原点的椭圆曲线。从复几何出发，可以研究哪些线性变换保持它的霍奇张量，得到芒福德–泰特群。从算术出发，考察坐标满足代数方程的点在域自同构下怎样移动，尤其是被 $ℓ,ℓ^2,…$ 倍映射送回原点的点。由此也得到一群矩阵。

文献 [24] 要比较的是，把前一个群的系数扩充到 $QQ_ℓ$ 之后，它是否等于后一个群的代数闭包在单位元处的连通分支。这里的闭包指所有在该群上为零的多项式共同定义的集合。它没有要求两份原始的矩阵清单逐一相同。该稿第 2 至 5 节把问题归结到群的正规化子，并对特定点上的插值行列式作估计。

#sub[把特殊相交的问题变成次数上界]

一条平面曲线与一条直线通常只交于有限多个点。若直线整条包含在曲线中，相交的维数就增大了。更复杂的几何空间里，要同时考虑许多带算术条件的特殊子簇。文献 [25] 的问题是，能否从给定子簇的次数出发，统一控制其中最值得单独列出的相交部分？

#fresh()
#sub[为什么不把所有相交都列出来]

对给定的不可约子簇 $Z$，取包含它的最小特殊子簇，记为 $⟨Z⟩$。维数差 $dim ⟨Z⟩-dim Z$ 称为亏损。若在给定的 $Y$ 内，把 $Z$ 严格扩大成任何不可约子簇都使亏损增大，就称 $Z$ 在 $Y$ 中最优。这样可以去掉许多能由较大子簇统一解释的情形。

在固定的复混合志村簇及指定射影嵌入中，文献 [25] 的主结论给出一个可计算的函数，用 $Y$ 的次数控制全部最优子簇的次数之和。每个非空子簇的次数至少为 1，因此也控制了数目。该稿用算术张量几何估计霍奇张量的高度，还要处理系数和代数轨迹随参数改变的情形。

#sub[本章结论与证明范围]
#scope("书内证明","s33.2",[标记与整除])[互素坐标、截断计数、平方映射的四标记推论和检测位置的张量恒等式。]
#scope("条件推导","s33.4",[高度不等式的特例])[采用高度的基本性质与文献 [23] 定理 A 推出 abc。曲线一节另用典范除子次数公式和高度有限性。]
#scope("前沿选读","s33.8",[一般代数簇及群])[文献 23 至 25 的一般论证尚待独立核验。精读需补代数几何、霍奇理论和伽罗瓦表示。]

回看那个分数 $3/128$。它的分母使模 2 的除法出了问题，改用一对整数，倒把三个数的整除条件写进了一个方程。遇到一篇难读的论文，先找一个能看清这种变化的例子，往往就知道该从哪一个定义读起。

#fresh()
#sub[自己动笔　·　基础计算]
#drill(33,1,false)[对 $[8:9]$ 找出碰到 0、1、$∞$ 的全部素数，分别计算高度和截断计数。]
#drill(33,2,false)[对 $[3:128]$，在模 7 的意义下算 $t,1-t,1/t$。用它们检查图 33-1。]
#sub[概念辨析]
#drill(33,3,false)[有同学说 $[2:3]$ 和 $[4:6]$ 是同一点，所以模 2 时两种写法都能直接用。问题在哪里？]
#drill(33,4,false)[如果一个允许依赖于点的有限集 $S(P)$ 包含全部接触素数，三点不等式是否仍能取统一常数？]
#sub[方法选择]
#drill(33,5,false)[不用四标记结论，把 $0,1,∞$ 换成 $0,2,∞$。选什么坐标变换？哪些素数需另作说明？]
#sub[独立证明]
#drill(33,6,false)[设 $a,c$ 互素且 $a c(c^3-a^3)≠0$。从三点估计出发，推出 $(3-δ)h([a:c])≤ln r(abs(a c(c^3-a^3)))+C_δ$。说明参数怎样选。]
#drill(33,7,false)[把检测位置的三个点放在 $(0,0),(2,0),(1,t)$，其中前两个点共享猜测。求几何代价的增加量，说明何时没有增加。]
#go(33)

// ORIGINS
#fresh()
#(head.update)("导读　问题的来历")
= 算术张量几何从哪里来 <origins>

#sub[第一步　能不能少做几次乘法]
给 $a,b,c,d$ 四个数，想同时算 $a c,a d,b c,b d$，通常要乘四次。若只想要它们的和呢？先做加法，写成 $(a+b)(c+d)$，一次乘法就够。到底要求哪些输出，决定了可以怎样省工。

矩阵乘法要同时给出许多这样的和。Strassen 在研究矩阵乘法复杂度时发展了张量的渐近谱理论 \[9\]。它问的是，把同一问题的许多份放在一起，哪些数量能约束转换的效率。第 3 章先学一个最有用的量，矩阵的秩。

#sub[第二步　给每个指标安排一个位置]
三个地点的张量可以用三种方式展平成矩阵。选哪张表的秩？它们可能给出不同的数字。谱理论允许研究许多种遵守同一组运算规则的量法。文献 \[10\] 给出了利用量子熵构造谱点的一条途径。

欧氏张量几何 \[2\] 进一步追问，若给指标指定地点，能否让一根二值线的价格恰等于两端的距离，同时对更复杂的张量仍能遵守运算规则？第 5 至 8 章讨论的正是这件事。

#sub[第三步　允许近似以后还剩下什么]
文献 \[1\] 把研究推进到整除、分母和通常大小共同起作用的场景。文献 \[3\] 则比较多个处的读数。两者和欧氏理论的联系也可在项目沿革 \[11\] 中查到。第 14 章用素因子的次数解释了这里的整除条件。

// TIME
#tpage(1,[从算筹到矩阵],[想沿着同一个问题读下去，可以先选一条感兴趣的记录。点击每一行的蓝绿色标题，就能翻到相应的故事。右边的数字是本册页码。])

#when([公元 263 年],[刘徽给《九章算术》作注],"rods")[一列算筹记一笔账。两列相减，可以消掉一个未知数。263 年是作注的时间，书里的算法还要早。]
#when([17 世纪末],[雅各布·伯努利向读者求助],"p29")[三角形里的石子数取倒数，可以逐项相消。换成正方形，为什么那一招不灵了？]
#when([1731—1735],[欧拉先加得快，后来求得准],"eu1")[十行左右就能算出很好的近似值。可要认出藏在答案里的圆周率，还得换一种思路。]
#when([1818 年],[高斯接下汉诺威的测量工作],"gauss")[怎样让远处的同伴看见自己？测量员用镜子。怎样让纸上的地图告诉我们真实的长度？]
#when([19 世纪 20 年代],[柯西研究切面上的力],"cauchy")[把切口转个方向，同一个点上的受力也会跟着变。要记下所有方向的答案，得有一张怎样的表？]
#when([1850 年],[西尔维斯特给数表起名],"rods")[英文 matrix 进入这段数学史。给数表起了名字，下一步就可以研究两张表怎样一起运算。]
#endtime[*沿着算筹往下读*　试把第一个故事里的一整列乘三。那一列有四个数，最后一个为什么也得跟着乘？　#link("https://mathshistory.st-andrews.ac.uk/Biographies/Liu_Hui/")[刘徽传 ↗]]

#tpage(2,[坐标改了，什么应当留下来],[同一时期，几何学家在换坐标，数论学家在换量距离的办法。试沿着两条线分别走一遍。])
#when([1854 年],[黎曼讲几何，高斯选题],"metric")[在每一个点给出一条量长度的规则。沿纬线走与沿经线走，为什么不能用同一个比例尺？]
#when([1858 年],[凯莱研究矩阵怎样运算],"p2")[在伦敦当律师的两位朋友，散步时也在谈数学。换一种写法，能不能让同一个数留下来？]
#when([1859 年],[黎曼用复变量研究素数],"prime")[黎曼在几何演讲五年后写下一篇关于素数的短文。数小于十的素数，途中怎么会多出一又三分之一？]
#when([1896 年],[素数定理有了证明],"middle")[阿达马与德拉瓦莱·普桑各自攻下素数定理。先清除临界带右边界上的零点，能走多远？]
#when([1897 年],[亨泽尔研究素数幂展开],"padic")[3、13、63 越来越大。用 5 来量，它们竟越来越接近二分之一。]
#when([1900 年],[里奇和列维－奇维塔的长文],"letters")[今天在脚下立好坐标架。走到旁边，坐标架也变了，怎样说清一个量到底改变了多少？]
#endtime[*交换次序试试*　把一支箭头的坐标换掉，和把一支箭头真的转过一个角度，有什么不同？　#link(<change>)[用斜基验算 ↗]　#link("https://mathshistory.st-andrews.ac.uk/Biographies/Hensel/")[亨泽尔传 ↗]]

#tpage(3,[从引力的方程到两页小表],[“张量”先后出现在不同的问题里。把历史按时间排好，并不表示后一件事一定由前一件事引起。])
#when([1912 年],[格罗斯曼把一篇文章交给爱因斯坦],"letters")[多年前写下的坐标变换方法，在探索引力理论时有了出乎意料的用场。]
#when([1914 年],[哈代找到中线上的无穷多个零点],"middle")[无穷多个占全部的几分之几？看看正整数中的平方数，就知道这个问题并不多余。]
#when([1915 年春],[一场持续两个月的通信],"letters")[列维－奇维塔指出早期引力理论里一处证明的缺口。几次成功的坐标检验究竟能保证什么？]
#when([1920 年],[哈塞买下一本旧书],"p14")[三月的扉页和十二月的明信片留下了线索。能否从一个个质数那里拼出有理数的消息？]
#when([1927 年],[希区柯克研究张量分解],"hitch")[两页数表，每次看一刀，秩都是二。若要求两页共用一套材料，两项还够不够？]
#when([1938 年],[惠特尼研究阿贝尔群的张量积],"whitney")[想把双线性运算交给线性代数处理，最先要收哪些数据？把它搬回实数上试一试。]
#endtime[*沿着同一张表往下读*　记住那三个非零格 $010,100,001$。第 3 章张量史的第 8 则会把它们写成两道要一起算的题。　#link(<algorithm>)[去看这两道题 ↗]]

#tpage(4,[哪些乘法可以省掉],[一边是省计算，一边是选整数。两条路会在书中相遇，因为一份有效的选择名单也能决定张量里哪些格子留下来。])
#when([1942 年],[两类不同的“占多少”],"salem")[萨勒姆和斯潘塞挑选不含三项等差数列的整数。同年，#link(<middle>)[塞尔伯格证明中线零点占正比例 ↗]。]
#when([1946 年],[贝伦德把数字移到球面上],"p20")[三个点的平方和相同，为什么对应的三个整数还能排成等差数列？原来进位会破坏坐标的算法。]
#when([1969 年],[施特拉森用七次代替八次],"p6")[一份乘积能送到好几个输出格。只按每个格子各算一遍，可能把同一次工作数了两次。]
#when([1979 年],[比尼等人研究近似矩阵乘法],"border")[算得任意接近，和恰好算对，差别有多大？试让一个分母越变越小。]
#when([1988 年],[施特拉森发表张量渐近谱论文],"strassen")[一次任务的成本与许多份合做的平均成本，可能不一样。怎样给所有允许的变换规定一致的价格？]
#when([2020 年],[零点核验达到新的高度],"middle")[普拉特和特鲁吉安公布到高度 $3 dot 10^12$ 的严格数值核验。这个数是高度，并非零点的个数。]
#endtime[*先猜再算*　两次乘法可以把两页表算得任意准。若想把误差再缩小十倍，最后那一步乘的固定常数会怎样变？]

#tpage(5,[当数学家把问题交给 AI],[读近年的记录，先辨认材料。亲历者的回忆、论文里的定理、形式化证明和独立核验声明，各自能回答什么？])
#when([2023 年],[Ernest Ryu 试用 ChatGPT],"ryu")[用一道跨时区排会题试算。理解了人的作息习惯，为什么仍会算错时间？]
#when([2025 年],[再试一次，这回是研究问题],"ryu")[Ryu 与 GPT-5 讨论加速算法，拿到了一份有错的建议。他从中留下了重新组织等式的办法。]
#when([2026 年 8 月],[Anthropic 报告 Claude 的比例下界],"ratio")[读数学论文时先用一张小表重数一次。中线上的二重零点，究竟在分子和分母里各算几次？]
#when([11 月 20 日],[Alpöge 公布与 Claude 合作的证明],"leanstory")[八月问的是比例，这次问的是所有零点。核验者还得确认，代码证明的命题正好就是要问的那一句。]
#when([11 月 24 日],[OpenAI 公布欧氏张量几何工作],"recent")[把张量的各个下标安放在不同地点。怎样给一根共享号码的线定价，才能让它反映两地的距离？]
#when([12 月 12 日],[算术张量几何与数论研究稿公布],"audience")[OpenAI 公布一批日期为 12 月 11 日的预印本。要读懂第 32 章最后的反证，不妨先试着换掉一个字。]
#endtime[*读到这里，再回头看*　#link(<p29>)[欧拉怎样在星期六下午问问题 ↗]　一个人找谁商量、怎样判断答案有没有用，是两件既古老又亲切的事。　#link("https://github.com/openai/math/blob/main/history.md")[项目日期 ↗]]
// ENDTIME

// APP
#fresh()
#(head.update)("附录 A　线性代数")
= 附录 A　消元、内积与正交基 <app>
#sub[只有两条方程，为什么能找到非零解]
求三支平面向量 $(1,2),(2,3),(4,5)$ 的一组非平凡关系。所谓非平凡，就是不许把三个乘数全取零。设乘数为 $x,y,z$，要求

$ x+2y+4z=0, quad 2x+3y+5z=0. $

第二式减去首式的两倍，得到 $-y-3z=0$。这时 $z$ 可以自由挑。若 $z=1$，就有 $y=-3$，$x=2$。检验 $2(1,2)-3(2,3)+(4,5)=(0,0)$。若取 $z=0$，消元仍然正确，却得不到我们想找的非零解。

#sub[一般的齐次方程组]
把某行的非零系数选作主元，必要时交换行或重新排列未知数。用这行的适当倍数从其余尚未处理的行里消去对应的未知数。这样的操作可以倒着做，所以不会丢解或添解。每次选主元时，已处理的行放在上面，不再参与选取。

若剩下的系数全是零，右边也始终是零，余下各行都只是 $0=0$。从最后一个主元向上逐行解出对应变量。每行至多提供一个主元，若方程比未知数少，就至少留有一个自由变量。把其中一个指定为 1，其他自由变量取零，回代必有非零解。

#note[若右边允许非零，原式 $x+y=1$ 和 $x+y=2$ 相减就会给出 $0=1$。齐次条件保护了证明中的哪一步，现在应该很清楚了。]

#sec("A.2",[长度与复数内积])
一支实向量的长度平方是各个坐标平方之和。把这条规则照抄给复向量 $(1,i)$ 试试看。你会得到 $1+i^2=0$，而向量的第一个坐标是 1。

取复数 $z=a+b i$，定义共轭 $overline(z)=a-b i$。于是 $overline(z)z=a^2+b^2$。这个结果非负，只在 $z=0$ 时等于零。因此在复坐标里我们规定

$ ⟨ u,v ⟩=sum_j overline(u_j) v_j, quad norm(u)=sqrt(⟨ u,u ⟩). $

实数的共轭还是自己。回到实坐标，上式就成了熟悉的数量积与欧氏长度。复向量 $(1,i)$ 的长度现在是 $sqrt(2)$。

#sub[哪一边要取共轭]
本书约定内积的第一项取共轭。把第一项乘以 $c$ 会在外面提出 $overline(c)$，把第二项乘以 $c$ 则直接提出 $c$。矩阵逐项取共轭再转置，记 $A^*$。于是 $⟨ u,v ⟩=u^* v$。

第二章的张量积和收缩不要求量长度。$u v^T$ 的第 $(i,j)$ 格就是 $u_i v_j$，即使用复数也不给 $v$ 添共轭。

#note[若只看实向量，$u^*$ 与 $u^T$ 完全一样。分不清两者时，拿向量 $(1,i)$ 试一遍是很快的检查。]

#sec("A.3",[从投影得到一组正交基])
设 $a$ 为长度 1 的向量。要把 $v$ 拆成平行于 $a$ 的部分和垂直于它的部分，试写 $w=v-t a$。要求 $⟨ a,w ⟩=0$，解出 $t=⟨ a,v ⟩$。剩下的 $w$ 就与 $a$ 正交。

*例*　取 $u=(1,1,0)$，$v=(2,0,1)$。先得 $a=u/sqrt(2)$。于是 $⟨ a,v ⟩=sqrt(2)$，减去 $sqrt(2)a$ 后得 $w=(1,-1,1)$。再除以 $sqrt(3)$，得到第二支单位向量 $b$。

#sub[再添一支时会破坏第一步吗]
对第三支向量 $x$，先减去 $a$ 的分量，再减去 $b$ 的分量。后一次减去的量与 $a$ 垂直，所以不会让刚消掉的分量重新出现。余下向量若非零，就除以自己的长度。若为零，原来的 $x$ 已经能由 $a,b$ 拼出，略过即可。

如此重复，每一步的张成空间与已经处理过的原向量完全一样。这就是施密特正交化。若最终得到正交单位基 $a_1,...,a_n$，设 $x=sum_j t_j a_j$，将内积展开，交叉项全为零，所以

$ norm(x)^2=sum_j abs(t_j)^2. $

#note[正交换基保持每支向量的长度。把矩阵每列都作同一种正交换基，每列的长度平方都不变，相加就是弗罗贝尼乌斯范数的平方。对行也可以同样做。]


#sec("A.4",[为什么张量可以不依赖某一组基])
给两列数 $u,v$，把它们送到格子乘积表 $u tensor v$。最初是我们自己决定要把每一对分量都乘起来。现在反问，这张表是否真的把所有双线性运算要用的信息都留下了？

先以平面向量为例。若你只要数量积，就把表的两个对角元相加。若要它们张成的平行四边形的有向面积，就把右上角减去左下角。两种操作都是对表做一次线性运算。还能保证任何双线性规则都办得到吗？

#result("张量积的泛性质")[取有限维实向量空间 $U,V$ 并选好基。令 $W$ 为相应大小的数组空间。对于任意双线性映射 $b:U times V -> E$，其中 $E$ 也是实向量空间，存在唯一的线性映射 $L:W -> E$ 满足
$ L(u tensor v)=b(u,v). $]

*证明。* 取两组基 $e_i,f_j$。只涂一格的 $e_i tensor f_j$ 是 $W$ 的一组基。因此规定它的像为 $b(e_i,f_j)$ 就唯一确定了 $L$。对一般向量展开，得到

$ L(u tensor v)=sum_(i,j) u_i v_j b(e_i,f_j)=b(u,v). $

最后一步用了两个位置分别线性，至此找到了一个合格的 $L$。为什么不可能还有第二个？

假设 $L'$ 也合格。只把 $u=e_i,v=f_j$ 代回要求，得到
$ L'(e_i tensor f_j)=b(e_i,f_j)=L(e_i tensor f_j). $
每个单格基向量的像都相同。任意数组都是这些基向量的线性组合，故 $L'=L$。

#note[这里 $E$ 可以取实数域，也可以取向量或矩阵组成的空间。第 1.11 节处理了输出是实数的特例。]
#sec("A.5",[换一种构造会得到不同的空间吗])
上页对数组证明的性质，现在用作检验别的构造的标准。给定一个空间 $W$ 和双线性映射 $b:U times V -> W$。如果对任意空间 $E$ 和任意双线性映射 $g:U times V -> E$，都恰有一个线性映射 $L:W -> E$ 使 $L(b(u,v))=g(u,v)$，就说这对对象满足*张量积的泛性质*。

假定两位同学交来的 $(W,b)$ 与 $(W',b')$ 都已通过这项检验。怎样从一套翻译到另一套？

将 $b'$ 当作需要实现的双线性规则。对 $W$ 用一次泛性质，得到唯一的线性映射 $F:W -> W'$，满足

$ F(b(u,v))=b'(u,v). $

交换两套构造，得到 $G:W' -> W$，满足 $G(b'(u,v))=b(u,v)$。把两件事连起来就有

$ G(F(b(u,v)))=b(u,v). $

这次在定义中取 $E=W,g=b$。$G F$ 和恒等映射都符合这一要求。由唯一性，$G F$ 就是 $W$ 上的恒等映射。同理 $F G$ 是 $W'$ 上的恒等映射。

#result("结论")[两套空间之间有唯一的、保持规定乘积的可逆线性映射。这样的映射称为同构。因此即便换了基，仍可把两套构造认作同一个抽象张量积。]

这种说法究竟省了哪一步？以后要在一个张量积上给出线性运算，只用对每一对 $u,v$ 说明结果，并检查两边分别线性，就知道运算能唯一地延伸到所有张量。无须担心同一张表用不同的外积相加会给出不同答案。

*试一试*　取 $b(u,v)=u_0^2 v_0$。第一项输入加倍后结果变为四倍，说明这种规则无法通过上述线性映射实现。

#fresh()
#(head.update)("附录 B　积分与不等式")
= 附录 B　从有限平均到积分
把一条水平跨度为 2 的斜坡画在坐标纸上，横坐标 $x$ 从 0 到 2，高度为 $x$。等分成四段，每段都取左端点的高度，算得平均数 $0.75$。都取右端点，平均数变成 $1.25$。哪一种取法估高了？看四个矩形的上边在橙线的哪一侧。

#sketch(295,96,((10,79,126,79,gray),(10,79,10,5,gray),(167,79,283,79,gray),(167,79,167,5,gray),..range(0,4).map(j=>(10+29*j,79,10+29*j,79 - 16*j)),..range(0,4).map(j=>(10+29*j,79 - 16*j,39+29*j,79 - 16*j)),(126,79,126,31),..range(0,4).map(j=>(167+29*j,63 - 16*j,196+29*j,63 - 16*j)),..range(0,4).map(j=>(196+29*j,79,196+29*j,63 - 16*j)),(10,79,126,15,warm),(167,79,283,15,warm)),(),((48,83,[左端点]),(207,83,[右端点])))
#figcap("图 B-1")[同一条斜线，左边少算四个三角形，右边多算四个三角形。]

每段宽 $1/2$。左图的四个矩形共占 $(0+0.5+1+1.5)/2=1.5$。要算平均高度，还要除以整段的底长 2。

#align(center,table(columns:3,align:center,stroke:none,inset:4.5pt,fill:(x,y)=>if y==0 {pale},[算法],[面积],[平均高度],[取左端点],[1.5],[0.75],[算完整三角形],[2],[1],[取右端点],[2.5],[1.25]))

若等分成 $n$ 段，右端比左端高 $2/n$，两种平均的中点仍是 1。无论每段选哪一点，平均高度都趋于 1，矩形总面积则趋于 $2 times 1=2$。

一般地，把 $[a,b]$ 分成若干小段，长度记作 $h_j$，在各段任选 $t_j$。若当最长的一段趋于零时，所有这样的和 $sum_j f(t_j)h_j$ 都趋于同一个数，就称它为 $f$ 的定积分，写作 $integral_a^b f(t) dif t$。这里 $a<b$。若 $a=b$，积分规定为 0。反向走时约定 $integral_b^a f(t) dif t=-integral_a^b f(t) dif t$。

引用基本结论，闭区间上的连续函数都有这个积分。要算平均高度再除以 $b-a$。若小段不等长，保留 $h_j$ 十分重要。否则只要在最低处多插几个点，就能改变平均值。
#sec("B.2",[不用求导计算余弦的平均])
第 5 章需要 $[0,pi/2]$ 上余弦曲线下的面积。用弧度量角，等分 $n$ 段，令 $h=pi/(2n)$。先看中点和

$ M_n=h sum_(j=1)^n cos((j-1/2)h). $

把相邻两个端点的正弦相减，由和角公式，

$ sin(j h)-sin((j-1)h)=2sin(h/2)cos((j-1/2)h). $

把左边加起来，中间各项一正一负都消失，只留下 $sin(pi/2)-sin 0=1$。因此 $M_n=h/(2sin(h/2))$。

当 $0<t<pi/2$ 时，以单位圆的两条半径画三角形，再在其中一个端点画切线，与另一条半径的延长线相交。小三角形、扇形、大三角形的面积依次为

$ (sin t)/2 <= t/2 <= (tan t)/2. $

所以 $1<=t/(sin t)<=1/(cos t)$。令 $t=h/2$ 趋零，中点和趋于 1。由第一条面积不等式和正弦的对称性，也得到 $abs(sin t)<=abs(t)$，大角度再用 $abs(sin t)<=1$。

#sub[换取样点会怎样]
余弦在这一段递减。左端点和减去右端点和正好为 $h(cos 0-cos(pi/2))=h$。任意取样和及中点和都在两者之间，差不超过 $h$。因此面积为 1，平均值为 $2/pi$。
#sec("B.3",[对数与加权算术几何平均不等式])
#sub[为什么要换一道题来做]

有三道工序，每道都把一种材料的数量放大若干倍。三次的倍数依次为 $2,4,4$。若要改成三次都放大同样多，新的倍数应该用算术平均 $(2+4+4)/3$ 吗？

试算。原来合起来放大 $2 times 4 times 4=32$ 倍。如果每次都放大 $10/3$ 倍，三次就有 $1000/27>32$ 倍。真正要找的是满足 $t^3=32$ 的正数 $t$。把它叫作这三个数的*几何平均*。刚才它小于算术平均。这总成立吗？

把三个正数换成 $x,y,z$，平均数记作 $A=(x+y+z)/3$。要证 $x y z<=A^3$。展开右边会有很多项。更麻烦的是，若以后有一百个数，难道要展开一百次幂？

#sub[先把乘法变成加法]

两边同除以 $A^3$ 再取自然对数。设 $u=x/A,v=y/A,w=z/A$。我们已知 $u+v+w=3$，想要 $ln u+ln v+ln w<=0$。

现在可以看见缺什么了。要把一个对数换成容易相加的式子。$u-1,v-1,w-1$ 加在一起恰好为零。只要有 $ln u<=u-1$ 就好了。

#note[这就是辅助函数 $g(u)=u-1-ln u$ 的来历。它量的是所需上界还剩多少余量。$u=1$ 时余量为零。我们可以直接比较面积来证明 $g(u)>=0$，不必先学求导。]

#fresh()
#sub[为什么计算器的对数能拿面积来算]

取 $x>0$，记 $F(x)=integral_1^x 1/t dif t$。它记录从 1 走到 $x$ 的带符号面积。往右为正，往左为负。比如从 1 到 2 和从 2 到 4，哪一块大？先比较两组矩形中对应的宽和高。

#sketch(284,110,((14,88,274,88,gray),(14,88,14,4,gray),(73,16,73,88,gray),(132,52,132,88,gray),(250,70,250,88,gray),..range(4).map(i=>(73+14.75*i,88-288/(5+i),73+14.75*(i+1),88-288/(5+i),sea)),..range(4).map(i=>(73+14.75*i,88,73+14.75*i,88-288/(5+i),sea)),..range(4).map(i=>(132+29.5*i,88-144/(5+i),132+29.5*(i+1),88-144/(5+i),warm)),..range(4).map(i=>(132+29.5*i,88,132+29.5*i,88-144/(5+i),warm)),..range(20,80).map(i=>(14+2.95*i,88-1440/i,14+2.95*(i+1),88-1440/(i+1),ink))),(),((69,91,[$1$]),(129,91,[$2$]),(246,91,[$4$]),(115,11,[$y=1/t$]),(266,90,[$t$])))
#figcap("图 B-2")[从左往右数，两边的第一个矩形等面积，第二个也是。分得更细仍然如此。]

把第一块沿水平方向放大一倍，沿竖直方向缩小一半。原先横坐标 $t$ 处高度为 $1/t$ 的点，正好移到横坐标 $2t$、高度 $1/(2t)$ 的位置。每个小矩形的面积都没变。所以两块一样大。

更一般地，横坐标乘 $a>0$，高度除以 $a$。从 1 到 $b$ 的面积就变成从 $a$ 到 $a b$ 的面积，连方向也相同。把路程分成两段，于是

$ F(a b)=F(a)+F(b). $

这是我们熟悉的对数法则。底数该取多少？曲线始终在横轴上方，$F$ 严格递增而且连续。连续的理由是，在任意正数 $x$ 附近，只要不走出 $[x/2,3x/2]$，面积改变量的绝对值就不超过走过的横向距离乘 $2/x$。由于 $F(1)=0$，$F(4)=2F(2)>1$，中间恰有一个数 $e$ 使 $F(e)=1$。从 1 到 2 的曲线除右端点外都高于 $1/2$，故 $F(2)>1/2$。

因此 $F(e^r)=r$ 对整数成立，对分数 $r=p/q$ 也成立，因为 $q F(e^(p/q))=F(e^p)=p$。任意实数 $r$ 可以用分数从两侧夹住，利用单调性仍有 $F(e^r)=r$。这就给出了自然对数的面积解释，$F(x)=ln x$。

#fresh()
#sub[怎样比较对数和一次式]
要估计 $ln x$，先在 $t=1$ 处作水平线。看图中两条灰色竖线之间，哪条曲线更高？
#sketch(285,112,((16,92,270,92,gray),(16,5,16,93,gray),(16,54,262,54,warm),(108,54,108,92,gray),(234,54,234,92,gray),..range(9,52).map(i=>(16+4.6*i,92-760/i,20.6+4.6*i,92-760/(i+1)))),((108,54,sea),(234,92,ink)),((1,42,[$1$]),(104,94,[$1$]),(230,94,[$x$]),(182,31,[$y=1$]),(58,1,[$y=1/t$])))
#figcap("图 B-3")[在 1 到 $x$ 之间，水平线比曲线高。若 $x<1$，请把方向和面积的正负一起换过来。]
当 $x>=1$ 时，从 1 到 $x$ 的曲线下面积不超过 $x-1$。若 $0<x<1$，从 $x$ 到 1 的面积至少为 $1-x$。反向走要变号，所以 $ln x=-integral_x^1 1/t dif t<=-(1-x)=x-1$。合起来就是

$ ln x=integral_1^x 1/t dif t<=x-1 quad (x>0). $

除 $x=1$ 外，两边不相等。

#fresh()
#sub[怎样由一个数的不等式得到加权均值不等式]
只看两个数 2 和 8。算术平均是 5，几何平均是 4。想用 $ln x≤x-1$ 证明 $sqrt(2·8)≤5$，要代入哪两个数？

先把 2、8 各除以 5。这样做以后，两数的平均是 1，右边的两项相加恰好抵消。于是
$ ln(2/5)+ln(8/5)≤(2/5-1)+(8/5-1)=0. $
合并左边，利用对数递增，得到 $2·8/5^2≤1$。开平方即得所求。只要让右边加权相加后等于零，这个办法就能用于任意多个数。

设 $p_j>=0$，$sum_j p_j=1$，各 $x_j>0$。记 $A=sum_j p_j x_j$。先把每个数除以 $A$，于是它们的加权平均变成 1。逐个应用刚才的公式，

$ sum_j p_j ln(x_j/A)<=sum_j p_j (x_j/A-1)=0. $

利用对数的乘法公式，左边是 $ln(product_j x_j^(p_j))-ln A$。对数严格递增，所以

#result("结论")[$ product_j x_j^(p_j)<=sum_j p_j x_j. $
取等号恰好要求所有权重为正的位置上的 $x_j$ 相同。]

让 $p=(1/2,1/4,1/4)$，$x=(2,4,4)$。两边分别是 $sqrt(8)$ 和 3。取二进制对数得 $1.5<=log_2 3$。在熵的证明中常取 $x_j=1/p_j$，先删除权重为零的位置才有意义。

#fresh()
#(head.update)("附录 C　概率与微积分")
= 附录 C　概率、导数与高斯平均
从装有三张卡片的盒子里等可能地抽一张，卡片上的数依次为 1、1、7。每张都可能出现，你认为长期平均能有多大？

$ 1/3(1+1+7)=2/3 dot 1+1/3 dot 7=3. $

若只把两个不同结果 1 和 7 做普通平均，就会错算成 4。重复的那张 1 并没有消失，它的影响留在权重里。

#result("期望")[随机变量 $X$ 以概率 $p_j$ 取值 $x_j$，在有限种情形下，期望定义为 $EE X=sum_j p_j x_j$。若要算 $EE g(X)$，把各项的 $x_j$ 换成 $g(x_j)$。]

*为什么平均可以分两次加？* 对同一次抽取，另给每张牌记一个分数 $Y$。计算 $sum_j p_j (x_j+y_j)$ 时，拆成两列分别求和，就有 $EE(X+Y)=EE X+EE Y$。两种分数怎样互相影响都不妨碍它。

若把相加换成相乘，取 $Y=X$，上面三张牌就给出 $EE X^2=17$，而 $(EE X)^2=9$。一般不能拆开乘积。

#sub[连续的取值]
以概率密度 $f$ 描述实随机量 $Z$ 时，某段曲线下面积给出它落进那一段的概率。全部面积为 1。若 $g(t)f(t)$ 在实轴上绝对可积，则 $EE[g(Z)]=integral_(-infinity)^infinity g(t)f(t) dif t$。无穷区间需对左右两端分别取极限。
#sec("C.2",[导数与乘积法则])
边长为 $x$ 的正方形各边增加 $h$，面积增加 $2x h+h^2$。若把面积的变化除以边长的变化，就得 $2x+h$。这和 $2x$ 差一点点。让 $h$ 从两边趋向 0，差别才消失。

#result("定义")[若下列有限极限存在，就称它为函数 $f$ 在 $x$ 处的导数，
$ f'(x)=lim_(h->0) (f(x+h)-f(x))/h. $]

上例说明 $f(x)=x^2$ 时 $f'(x)=2x$。为什么能先除以 $h$？取极限时只考察 $h$ 不等于 0 的情形。

#sub[两个量都在变]
记 $u=f(x),v=g(x)$，输入改成 $x+h$ 时分别增加 $Delta u,Delta v$。乘积增加的精确值为

$ (u+Delta u)(v+Delta v)-u v \
= v Delta u+u Delta v+Delta u Delta v. $

若 $f,g$ 在此处都可导，$Delta u/h$ 和 $Delta v/h$ 趋向有限数，因而 $Delta v=h(Delta v/h)$ 趋零。把上式除以 $h$ 后，末项趋于零，剩下

$ (f g)'(x)=f'(x)g(x)+f(x)g'(x). $

对复值函数和实变量，可以对实部、虚部分别计算导数。第 30 章用的复解析性有更强的要求，定义见第 30.2 节。
#sec("C.3",[高斯分布的平均绝对值])
先引用三个微积分结论。自然指数函数的导数是自身。复合函数在内层和外层的相应点都可导时，满足链式法则 $ (f(g(x)))'=f'(g(x))g'(x) $。若 $F'=f$ 且 $f$ 在闭区间上连续，则

$ integral_a^b f(t) dif t=F(b)-F(a). $

第 5 章里的标准正态随机量 $Z$ 有密度 $e^(-t^2/2)/sqrt(2pi)$。因正负对称，$EE Z=0$。量一根线投影后的长度时，负数要翻成正数，故需要

$ EE abs(Z)=2/sqrt(2pi) lim_(b->infinity) integral_0^b t e^(-t^2/2) dif t. $

指数里的 $-t^2/2$ 求导后刚好是 $-t$。于是链式法则给出 $(-e^(-t^2/2))'=t e^(-t^2/2)$。先只积到有限的 $b$，得到 $1-e^(-b^2/2)$。让 $b$ 越来越大，后面那一项趋于零。因此

$ EE abs(Z)=2/sqrt(2pi)=sqrt(2/pi). $

#sub[检验单位]
若把横向坐标扩大三倍，新的绝对值平均应为 $3sqrt(2/pi)$。第 5 章把这个数乘上 $sqrt(2pi)/2$，正好还原为 3。单位线的校准对于任意长度都成立，靠的就是这个数乘性质。

#fresh()
#(head.update)("练习详解")
= 练习详解　按章查找 <solns>
先找出自己写下的第一条等式。对照解答时，留意从哪一步起走了不同的路。两种解法都可能成立。

#let navitem(i,t)=link(label("a"+str(i)),block(fill:if type(i)==str or calc.rem(i,2)==1 {pale} else {rgb("#f3f6f8")},width:100%,inset:(x:5pt,y:3.3pt),radius:3pt)[#set text(size:9.3pt);#tag(str(i)) #h(2pt)#t])
#grid(columns:(1fr,1fr),column-gutter:7pt,row-gutter:3pt,
navitem(1,[向量、基与张量的坐标]),
navitem(2,[矩阵与线性映射]),
navitem(3,[矩阵的秩与张量展平]),
navitem(4,[共享张量与凸包半周长]),
navitem(5,[方向投影与切割积分]),
navitem(6,[张量限制与谱泛函]),
navitem(7,[直和与求和不等式]),
navitem(8,[张量幂与渐近比较]),
navitem(9,[整除误差与数值误差]),
navitem(10,[行列式与矩阵秩下界]),
navitem(11,[模比较与传递性]),
navitem(12,[张量网络的边界与误差估计]),
navitem(13,[双误差下的几何下界]),
navitem("13A",[两种误差缺一不可吗]),
navitem("13B",[半周长与距离的选择]),
navitem("13C",[几何下界何时能够达到]),
navitem("13D",[怎样把有限份数的下界算准]),
navitem("13E",[张量秩与算术近似]),
navitem(14,[绝对值与乘积公式]),
navitem(15,[数域的迹与有理逼近]),
navitem(16,[插值与数域转移]),
navitem(17,[局部谱值与整体高度]),
navitem(18,[阿贝尔码与切割秩]),
navitem(19,[向量配置与最大权基]),
navitem(20,[三角形上的渐近构造]),
navitem(21,[等比数列中的完全幂]),
navitem(22,[从 Beal 猜想到费马大定理]),
navitem(23,[连续的强幂数]),
navitem(24,[abc 猜想与位置的代价]),
navitem(25,[三角形与 p 进对数]),
navitem(26,[从指数函数到代数独立性]),
navitem(27,[奇数点的 ζ 值与多重求和]),
navitem(28,[量子计算中的稳定子秩]),
navitem(29,[黎曼 ζ 函数与欧拉乘积]),
navitem(30,[解析延拓与临界带]),
navitem(31,[零点与素数幂的波动]),
navitem(32,[张量估计与黎曼猜想]),
navitem(33,[从三个标记点到算术几何]),)
#v(11pt)
#cap[点章名查详解，点解答编号回原题。]

#ans(1,[向量、基与张量的坐标])

#sub[基础计算]

#drill(1,1,true)[标准基展开为 $7e_0-2e_1+0e_2$。第一个位置决定行，第二个位置决定列。每一行都是 $(1,3)$ 的一个倍数，结果为 $mat(7,21;-2,-6;0,0)$，共三行两列。]

#drill(1,2,true)[按行得到 $(1+2+3)+(4+5+6)=21$。按列是 $(1+4)+(2+5)+(3+6)=21$。改成最后一式只取 $(0,0),(1,1)$，得到 $0+4=4$。原来没有 $(0,0)$，另五项却都丢了。]

#drill(1,3,true)[设两支向量的系数分别为 $a,b$。由 $2a+4b=6$ 得 $a=3-2b$，代入 $3a+7b=10$ 得 $9+b=10$。解为 $a=b=1$，且两式都满足。若改用 $(4,6)$，第二分量总是第一分量的 $3/2$ 倍。第一分量是 6 时第二分量只能是 9，所以无解。]

#drill(1,4,true)[第一行需要全零，可以让第一个因子的第一分量为零。取
$ vec(0,3) tensor vec(2,3)=mat(0,0;6,9). $
改过的表行列式为 $1 times 9-0 times 6=9$，排除一项。在上面的式子后加 $e_0 tensor e_0$，可以恰好补上缺的 1。因此最少两项。]

#sub[概念辨析]

#drill(1,5,true)[选 $(1,1)$。它能用第三支单独拼出，也能用前两支之和拼出。对应两组系数 $(0,0,1)$ 和 $(1,1,0)$。这组向量能张成平面，但表示方式不唯一，不能作基。]

#drill(1,6,true)[挑一个 $u_i!=0$ 和一个 $v_j!=0$，交叉格 $u_i v_j$ 非零，所以整表非零。一个因子为零会使所有格子都为零，此时仍是向量的张量积，但不满足简单张量的非零条件。]

#drill(1,7,true)[表的大小仍为 $3 times 3 times 3$，共 27 格。原来只有三项 $000,111,222$。改后 $A,B$ 的号码仍相同，有 3 种，$C$ 独立有 3 种，故共有 9 个 1。]

#sub[方法选择]

#drill(1,8,true)[等式要求 $60=0$，所以题设不可能。把左下改成 5，未知数 $b$ 满足 $60=5b$，唯一解是 12。若只把 6 改成 0，反而会有许多解。]

#drill(1,9,true)[先让 $x=e_0$，所得函数是 $y_0-y_1$。分别代入两支标准基向量，读出第一行 $(1,-1)$。改让 $x=e_1$ 得到相同的一行，所以
$ T=mat(1,-1;1,-1)=vec(1,1) tensor vec(1,-1). $
两个括号各翻一倍，乘积为原来的四倍。若原值为零，等式 $f(2x,2y)=4f(x,y)$ 仍成立。]

#drill(1,10,true)[一组解为 $(3,2),(2,3)$。把前者加倍、后者减半，表不变。若 $v_0=2$，第一列就给出 $2u=(6,4)$，故 $u=(3,2)$，再读第二列得 $v_1=3$。]

#sub[独立证明]

#drill(1,11,true)[写成 $(a-b)u+b(u+v)$ 就证明了张成。若 $s u+t(u+v)=0$，原基下系数为 $s+t$ 和 $t$，两者都为 0，故 $s=t=0$。于是也线性无关。]

#drill(1,12,true)[要用一列作第一个因子，再由一行算出每一列的倍数。为保证能作除法，取某个非零格 $a_(r s)$。对任意 $i,j$，有 $a_(r s)a_(i j)=a_(i s)a_(r j)$。行、列各不相同时，这是所选二阶子表的行列式等于零，调换次序只会改变符号。若有重合，等式直接成立。故可取 $u_i=a_(i s),v_j=a_(r j)/a_(r s)$。这样所有格同时成立。只查相邻格不够。取 $mat(1,0,0;0,0,0;0,0,1)$，四个相邻方块的行列式都为 0，但首尾两行和首尾两列给出单位阵，行列式为 1。]

#ans(2,[矩阵与线性映射])

#sub[基础计算]

#drill(2,1,true)[行算法给出 $(2+2-3,3+6)=(1,9)$。列算法为 $2(1,0)+(2,3)+3(-1,2)$。最后一列是所求输出，标准输入为 $e_2$。]

#drill(2,2,true)[输入 $C$ 的向量有两个分量，依次乘以 $C,B,D$ 后，分量个数依次变为 4、3、2。前两式分别为 $3 times 2$ 与 $2 times 2$。$C B$ 要把三个数给只接受两个数的 $C$，无定义。]

#drill(2,3,true)[代入得 $2(x-2y)+3x=5x-4y$。用 $mat(2,1) mat(1,-2;3,0)$ 得行矩阵 $mat(5,-4)$。先作用的 $F$ 写在右边。]

#drill(2,4,true)[先看输出大小。前两个分别为 $mat(3,4;-6,-8)$ 和 $mat(3,-6;4,-8)$，都可以与 $I_2$ 相加。最后一个为数 $3-8=-5$，按矩阵加法不能与二阶单位阵直接相加。]

#drill(2,5,true)[把三行中 $x,y$ 的系数写下，得
$ A=mat(1,1;2,2;1,-1). $
输出必为 $(s,2s,t)$。反过来，任取 $s,t$，解出 $x=(s+t)/2,y=(s-t)/2$，所以这些输出恰好组成像。令 $s=t=0$ 只得零向量，故核为 $ {0} $。第一组的原像唯一，为 $(2,1)$。第二组第二个分量不等于第一个的两倍，故无原像。]

#drill(2,6,true)[后一行等于前一行的两倍。设 $y=t$，则所有解为 $(5-2t,t)$。非负性要求 $0<=t<=5/2$。还要 $t$ 是整数，所以只剩 $(5,0),(3,1),(1,2)$。加上整数条件后不能再把整条直线当成答案。]

#drill(2,7,true)[输出为 $(r,s)$ 时，相减得到 $y=s-r$，代回得 $x=3r-2s$。逆矩阵为 $mat(3,-2;-1,1)$。改后第二行是第一行的 $3/2$ 倍，若 $s!=3r/2$ 就无解，其余情形也无法唯一确定输入。]

#sub[概念辨析]

#drill(2,8,true)[$T(0,0)=(1,0)$。$U$ 把零送到零，两支标准输入也都原样送回，但 $U(1,1)=(1,2)$，不等于两支标准输出之和。只查这三个输入会漏掉 $U$。]

#drill(2,9,true)[原三处的项为 $e_0 tensor E_(0 1) tensor e_1$。前者留下 $e_0 tensor e_0 tensor e_1$，格子 $001$ 多出一个 1。后者的中间因子是零向量，整项为零。]

#drill(2,10,true)[形状不同，不能直接相加。中间尺寸都是 2，$A B=vec(-1,-1)$。其余三张表按次序为
$ mat(1,2,0;3,4,0;0,0,1;0,0,-1), quad mat(1,2;-1,-2;3,4;-3,-4), quad mat(1,2;3,4;-1,-2;-3,-4). $
最后两张表的中间两行互换，正好对应 $01,10$ 两个行号互换。]

#drill(2,11,true)[取 $A=vec(1,0)$、$B=mat(1,0)$，矩阵大小分别是 $2 times 1$ 与 $1 times 2$，已是正整数范围内最小的非方阵。有 $B A=I_1$。输出 $(0,1)$ 不在像中。对确实有原像的输出，原像仍然唯一，因为应用 $B$ 就能找回它。失败的是“任意输出都有原像”。]

#drill(2,12,true)[先算 $L M=mat(6,8)$。把这两个分量竖写，用 $R$ 作用，得到 $(22,8)$。对应的行应是
$ L M R^T=mat(22,8). $
漏掉转置时 $L M R=mat(6,20)$。看 $R$ 的第二行就知道第二个分量应保持为 8，算出 20 可以立即排除。]

#drill(2,13,true)[令旧规则为 $y=x$，$R=2I,S=3I$。代入得到 $3v=2u$，所以新矩阵是 $2I/3$。把两者交换就成了 $3I/2$。用 $u=e_0$ 检查即可。对 $R=r I,S=s I$，二阶张量的表变成 $M/(r s)$，双线性规则的表变成 $r s F$。交换 $r,s$ 不影响乘积。要分辨左右两侧，还得试试斜基。]

#sub[方法选择]

#drill(2,14,true)[先把新输入换回旧输入，乘 $K$，再把旧输出改成新坐标。$K R=mat(1,3;0,1)$，$S^(-1)=mat(0,-1;1,1)$，于是 $v=mat(0,-1;1,4)u$。取 $u=e_1$，应有 $v=(-1,4)$。算回去 $S v=(3,1)$，正是 $K R$ 的第二列。]

#drill(2,15,true)[先只取一项 $x y^T$。两支向量的新坐标是 $R^(-1)x$ 和 $S^(-1)y$。右边的向量横放，$(S^(-1)y)^T=y^T (S^(-1))^T$。所以
$ N=R^(-1) K (S^(-1))^T=mat(1,1;0,1) mat(0,1;-1,1)=mat(-1,2;-1,1). $
漏掉转置就会得到题中的错表 $D$。检验时只看 $R D S^T$ 的左上角。$R D$ 首行为 $(2,1)$，乘上 $S^T$ 首列得到 3，可旧表这一格是 1。]

#drill(2,16,true)[分数要保持不变。把 $x=R u,y=S v$ 代入旧分数，得到 $u^T R^T K S v$，系数表是 $mat(-1,1;-2,1)$。左乘 $e_1^T$ 取第二行，右乘 $e_0$ 取第一列，所以指定输入读左下角，得 $-2$。按旧坐标 $(1,1),(1,-1)$ 计算也得 $-2$。]

#drill(2,17,true)[三列对应 $1,2t-1,4t^2-4t+1$，矩阵是 $mat(1,-1,1;0,2,-4;0,0,4)$。两次代换把 $t$ 送到 $4t-3$。直接用 $1,4t-3,(4t-3)^2$ 的系数作列，就得到 $mat(1,-3,9;0,4,-24;0,0,16)$。]

#drill(2,18,true)[普通乘法保留相同号码。插入 $J=mat(0,1;1,0)$，保留 $i!=j$。结果为 $U J V=mat(5,2;2,1)$，左上格直接求和是 $1 dot 1+2 dot 2=5$。]

#sub[独立证明]

#drill(2,19,true)[任意 $x$ 写成基向量的线性组合，用矩阵乘法的分配律和数乘法则，两矩阵在 $x$ 上给出相同值。所以对每支标准基也相同，列列相同。只要能张成就足够，即使相关。例如 $e_0,e_1,e_0+e_1$ 在平面上已经足够。]

#drill(2,20,true)[因为 $A(u-v)=0$，所以 $v+t(u-v)$ 对任意实数 $t$ 都是解。$u-v$ 非零保证不同的 $t$ 给不同解。取 $x+y=1$，非负整数解恰为 $(0,1),(1,0)$。]

#drill(2,21,true)[复合的最后一步是 $B$，所以先撤销它。相乘得 $(B A)(A^(-1) B^(-1))=B I B^(-1)=I$。反次序相乘同理为 $I$。中间相邻的逆正好抵消，说明次序的作用。]

#drill(2,22,true)[每张表都是单格外积的线性组合，且作用保持加法和数乘，所以第一句成立。若 $L,R$ 都非零，各自挑一列非零，设为 $L e_i,R e_j$。这两列的外积非零，与题设矛盾。注意两处的列号可以分别选择。]

#drill(2,23,true)[若 $M=x y^T$，总分就是 $x^T F y$。设 $x=R u,y=S v$，新配对表为 $u v^T$，新打分表为 $R^T F S$，故新总分 $u^T R^T F S v=x^T F y$。对一般的 $M$，先写成 $sum_(i,j) M_(i j) e_i e_j^T$。每一项换基前后的分数相同。固定计分表时，分数对 $M$ 是线性的，所以逐项相加即可。旧总分是 $1+4+0+1=6$，用第 15、16 题的新表逐格相乘相加得 $1+2+2+1=6$。误用第 15 题的错表只得 $-2$。]

#ans(3,[矩阵的秩与张量展平])

#sub[基础计算]

#drill(3,1,true)[前两列是标准基，张成整个输出空间。解齐次方程得 $x_0=-2x_2-3x_3,x_1=-x_2-x_3$。依次让 $(x_2,x_3)$ 取两支标准向量，得到 $(-2,-1,1,0)$ 与 $(-3,-1,0,1)$。它们的后两个分量保证无关，通式保证张成。]

#drill(3,2,true)[前两列始终独立。若秩为 2，第三列必须由它们拼出。前两行定出系数 1 和 2，第三行要求 $t=3+2 times 3=9$。此时确实可以拼出。其余 $t$ 使第三列不在前两列的张成空间，秩为 3，核维数为 $3-3=0$，只含零向量。]

#drill(3,3,true)[把每一列里 $a$ 和 $b$ 的乘数分开收集，
$ M=a mat(1,0,1)+b mat(0,1,-1). $
这两个外积足够。前两列无关，说明一项不够。核方程为 $(x+z)a+(y-z)b=0$，所以 $x=-z,y=z$。全部解为 $z(-1,1,1)$，取 $(-1,1,1)$ 为一组基。]

#drill(3,4,true)[$A$ 的秩为 1，$B$ 的秩为 3。直和大小为 $5 times 5$，秩为 4。张量积大小为 $6 times 6$，秩为 3。两个 $A$ 的直和秩为 2，普通和是 $2A$，秩为 1。]

#sub[概念辨析]

#drill(3,5,true)[按 $B | A C$ 看，它在 $(01,10)$。按 $A | B C$ 看，它在 $(1,010)$。后一列全为零，但前一列还装着非零格。若要在两次展平之间来回追踪坐标，需保留完整的行列号。单独求秩时才可删去零列。]

#drill(3,6,true)[不能。取 $e_0,e_1,e_0+e_1,0$ 为四列。前三列两两不成比例，却都能由前两列拼出，秩为 2。检验线性无关要允许同时用几列。]

#drill(3,7,true)[取 $M=mat(1,0;0,0)$，$L=M,R=I_2$。相乘后 $M$ 不变，但 $L$ 有非零核。它删去的方向原本就没出现在 $M$ 的列空间里。]

#sub[方法选择]

#drill(3,8,true)[隔开 $A$ 时跨边的是第一个和第三个号码，秩为 $2 times 5=10$。隔开 $B$ 时跨边的是前两个，秩为 $2 times 3=6$。隔开 $A D$ 时五值号码留在这一边，另两个跨边，秩仍为 6。后两刀都能否决，因为四人共享七值号码在每个非平凡切割上都要求秩 7。]

#drill(3,9,true)[设 $A B,B C,C A$ 分别有 $a,b,c$ 种取值。$a^2=(a c)(a b)/(b c)=60/15=4$，故 $(a,b,c)=(2,5,3)$。若改为 14，就要 $a^2=30/7$，与 $a$ 是正整数矛盾。这里指未经操作的原始张量。]

#drill(3,10,true)[逐格做需要 500 次。按分解做先乘 $8 times 50$，再乘 $10 times 8$，共 480 次。若秩是 9，后者变为 540 次，应选直接法。这个比较忽略了零元等额外结构。]

#sub[独立证明]

#drill(3,11,true)[各列都是 $A u$ 的倍数，故秩至多为 1。由于 $v$ 至少一个分量非零，所有列都为零恰在 $A u=0$ 时发生。所以严格小于 1 当且仅当 $u$ 在 $A$ 的核中。]

#drill(3,12,true)[第一种用双边秩不增，把 $A B$ 看成 $I A (B^T)^T$，再看成 $A B I$。第二种用像。每个输出都在 $A$ 的像中，故不超过 $rk A$。若 $B$ 的像由 $r$ 支基向量张成，作用 $A$ 后由它们的 $r$ 个像张成，故也不超过 $rk B$。]

#drill(3,13,true)[隔开中间人，两边的有序对完全对应，得到 $I_(s t)$。隔开左端，去掉矛盾列后，每个左边的号码对应 $t$ 个同样的标准列。$s$ 支标准向量都出现，所以秩为 $s$。另一端同理，各标准列重复 $s$ 次，秩为 $t$。]

#ans(4,[共享张量与凸包半周长])

#sub[基础计算]

#drill(4,1,true)[原费用 $3log 5+2log 4=3log 5+4$。翻倍只给第一根多一比特，价格增加 $3(log 10-log 5)=3$。]

#drill(4,2,true)[$3^6=729$，介于 $2^9$ 和 $2^10$ 之间，所以 10 位够且 9 位不够。单独编号每个用两位，共 12 位，差两位。若共用一个号码，整串仅有三种可能，两位就够。]

#drill(4,3,true)[两人共享的部分合并后有 $8 times 3=24$ 种取值。连同四人的一项，分开算为 $7log 4+4log 8+4log 3$，合起来为 $14+4log 24$，两者同为 $26+4log 3$。]

#sub[概念辨析]

#drill(4,4,true)[在 0、3 两点共享一个二值号码，代价为 3。把 1 加进去，凸包不动。若把 4 加进去，最右端移到 4，代价多 1。]

#drill(4,5,true)[尚需给出各处具体的线性映射，或者另有定理保证它们存在。只验证了三刀给出的必要条件。第 7.5 节将给出所有切割都通过却不能实施的例子。]

#drill(4,6,true)[设三点的权重依次为 $u,v,w$，则横坐标是 $6v$，纵坐标是 $4w$。要得到 $(2,2)$，只能取 $v=1/3,w=1/2$。剩给 $A$ 的权重是 $1-1/3-1/2=1/6$。所以
$ P=1/6 A+1/3 B+1/2 C. $
改成 $(4,2)$ 后，$v=2/3,w=1/2$，两项已超过 1，留给 $A$ 的权重成了负数。由于两个坐标已唯一确定 $v,w$，这个点无法表示成三点的凸组合。]

#sub[方法选择]

#drill(4,7,true)[切割相加得总容量至少 15。按最短边只得 $5 times 15=75$。相邻边长 $5,6$ 的顶点各取权重 3，两条等边之间的顶点取 2，三权重之和为 8，故可得 80。]

#drill(4,8,true)[按从左到右的顺序叫作 $A,B,C$，则 $A B=2,B C=5,C A=7$。切割乘数为
$ u=(2+7-5)/2=2, quad v=0, quad w=5. $
三人共享九值号码，下界是 $7 log 9$。分别在 $A B,B C$ 各买一根九值线。位于 2 的 $B$ 把相同的号码对 $(j,j)$ 送到 $e_j$，其余送到零。最后只剩九项 $e_j tensor e_j tensor e_j$，恰好是目标。花费为 $2 log 9+5 log 9=7 log 9$。]

#sub[独立证明]

#drill(4,9,true)[只要找到满足这些条件且费用恰为 $6n$ 的一组数就行。令每条容量为 $n/2$，任两条之和都是 $n$，三条总费用是 $(3+4+5)n/2=6n$。这里把容量当实数，不需要给出真正转换。]

#drill(4,10,true)[仍有唯一代数解。但将前两式相加再减第三式，得 $2v=a+b-c<0$。乘负数会让第二个不等号掉头，因此不能按原方向相加。实际三点间的距离满足三角不等式，恰好排除了这个障碍。]

#ans(5,[方向投影与切割积分])

#sub[基础计算]

#drill(5,1,true)[点的读数是 $3 times 4/5+4 times 3/5=24/5$。原点读数为 0。反向的新读数为 $-24/5$，取两点读数之差的绝对值，影长仍为 $24/5$。]

#drill(5,2,true)[空隙为 2 和 3，所以 $F=2 times 1+3 times 3=11$。各数都加 5，差值、次序和切法均不变，故仍为 11。]

#drill(5,3,true)[三段空隙的长度依次是 2、1、4。四值号码每段都被剪到，三值号码只在 2 和 3 之间被剪到，所以三次秩为 4、12、4。沿数轴算，
$ C=2 log 4+log 12+4 log 4=14+log 3. $
从号码看，第一个跨度为 7，第二个跨度为 1，所以 $w=7 log 4+1 log 3$。两个算法相符。]

#sub[概念辨析]

#drill(5,4,true)[只有两点之间那一刀可能改变。相应间隔的长度为零。越过这两点以后，切口左侧的集合仍相同。没有一项的贡献改变。]

#drill(5,5,true)[让 $(0,0),(1,0)$ 共享二值号码。沿竖直方向两个读数都等于 0，横向却有长度 1。按单根线的公式 $C=1$。]

#drill(5,6,true)[隔开 $A$ 时都为 4，末刀都为 2。两个加权和都等于 $1.2 times 2+0.4=2.8$。切开的地点变了，读数可以相同。]

#sub[方法选择]

#drill(5,7,true)[沿水平方向，影子落在两个相距 1 的刻度上。中间一刀同时穿过两条对角线，秩为 $2 times 2=4$，故 $F_u=1 log 4=2$。竖直方向同样得 2。把两次结果平均再乘 $pi/2$，得到 $pi$。

两条对角线各长 $sqrt(2)$，各承担一比特，所以 $C=w=2sqrt(2) approx 2.828$。两次采样给的估计偏大。]

#drill(5,8,true)[每小段的角宽为 $pi/100$ 弧度。线长是 3，转过这样大的角度，端点沿圆弧移动 $3pi/100$。影长的改变量至多是这个数，所以整个采样平均的误差至多 $3pi/100$，约 0.0942。

校准会把误差也乘 $pi/2$。若等分成 $n$ 段，要求
$ pi/2 dot (3pi)/n<0.01, quad n>150pi^2. $
因为 $150pi^2 approx 1480.44$，取 1481 段就够。这是按本题误差界求得的保障。]

#drill(5,9,true)[若逐个方向分类，内点的次序会变。按号码算更直接。内点不改变凸包，半周长 $(5+5+6)/2=8$，所以 $C=8 log 8=24$。]

#sub[独立证明]

#drill(5,10,true)[若 $a>0$，每段长度乘 $a$，切法不变。若 $a<0$，各段的先后顺序颠倒，左右地点互换，展平矩阵转置，秩不变。长度都乘 $abs(a)$。按数轴上的空隙公式相加即得结论。]

#drill(5,11,true)[设原读数为 $s$，所有新读数都在 $[s-delta,s+delta]$。由相邻差相加，内缝的总长等于最大新读数减最小新读数，至多 $2 delta$。逐项放大到同一个 $K$ 再求和即可。]

#ans(6,[张量限制与谱泛函])

#sub[基础计算]

#drill(6,1,true)[单位矩阵秩为 3，直和秩为 6，积的秩为 9。因此 $H$ 依次为 $2 log 3,2 log 6,4 log 3$。直和先加分再取对数。]

#drill(6,2,true)[隔开 $A$ 时只有一条线跨越切割，即 $X$，所以两张表的秩是 3、1。$Y$ 没被剪开，但它展平后仍是非零矩阵，给它算 1 分。隔开 $B$ 时两根线都被剪到，两张表分别得 3、5 分。分别按直和相加、张量积相乘来填表，得到
#align(center,table(columns:3,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {pale},[切法],[$X op Y$],[$X tensor Y$],[隔开 $A$],[$3+1=4$],[$3 times 1=3$],[隔开 $B$],[$3+5=8$],[$3 times 5=15$]))
请注意两列的差别，直和分块存放，张量积允许两根线的号码独立配对。]

#drill(6,3,true)[只列 $A,B$ 时，矩阵秩为 4，$phi=4$。两点间距离是 3，所以 $H=3 log 4=6$。添上 $C$ 以后，$H$ 仍是 6。三点尺度为 $(3+4+5)/2=6$，由 $6 log phi=6$ 得 $phi=2$。]

#sub[概念辨析]

#drill(6,4,true)[在一处乘 7 或乘 $1/7$ 就能互相限制。两边都不增，只能相等。写 0 得 0 分，不能再除回去。]

#drill(6,5,true)[两个单格 1 直和仍非零，只得 1 分，要求却是 2 分。乘积规则成立，因为两张非零表各挑一个非零格就能得到积表的非零格。零表经线性映射仍为零，所以单调性也成立。]

#drill(6,6,true)[两刀给 $U$ 的分数是 4 和 1，给平方的是 16 和 1。两者的平均为 $17/2$，乘法规则要求得到 $(5/2)^2=25/4$，相差 $9/4$。]

#sub[方法选择]

#drill(6,7,true)[指数连乘得 $(3/5)(5/12)=1/4$，最后得 2。也可先算不变的 $H=3 log 16=12$，再解 $12 log x=12$。]

#drill(6,8,true)[逐表取大得 8 与 8，直和却只有 $max(10,10)=10$。在平方上，大数的平方仍是较大的平方，两边都为 64。]

#drill(6,9,true)[把移动前、中、后的张量记为 $T,U,V$。假定 $T$ 非零。对任意固定系统，第一次读数至多增加 $3 log 4=6$，第二次至多增加 $2 log 9=4 log 3$，于是
$ H(V)<=H(U)+4 log 3<=P(T)+6+4 log 3. $
右端已经不依赖所选的系统，左边取上确界仍成立。再把 $V$ 的两条腿按原路搬回，得相反方向的估计。合起来就是 $abs(P(V)-P(T))<=6+4 log 3$。先固定任一系统估计，再对左边取上确界，整个证明不需要两个上确界由同一个系统取到。]

#sub[独立证明]

#drill(6,10,true)[双向限制给出相反的两个不等式。添零是坐标嵌入，删掉新坐标是投影，两者都线性，且在原表与补零表之间反向可行。]

#drill(6,11,true)[取这张表，记两秩为 $a,b$。张量平方实得 $t a^2+(1-t)b^2$。减去 $(t a+(1-t)b)^2$，得到 $t(1-t)(a-b)^2>0$。只需一张表就能否定普遍的积规则。]

#drill(6,12,true)[由直和规则把 $k$ 个 1 相加。限制单调给出上界。反向要得下界，只需从非零表挑一个非零格，把每处别的坐标都消去，再在一处乘倒数，就能得到单格 1。]

#ans(7,[直和与求和不等式])

#sub[基础计算]

#drill(7,1,true)[先还原为 $2^(2/2)=2$ 与 $2^(4/2)=4$。直和得 6 分，读数 $2 log 6$。积得 8 分，读数 $2 log 8=6$。]

#drill(7,2,true)[两处空隙各长 1。左刀的秩为 $9+1=10$，右刀为 $1+16=17$，所以 $C=log 10+log 17=log 170$。

三点尺度是 2。每个平面系统给两根线的读数都分别是 $log 9$ 和 $log 16$。还原得分是 $sqrt(9)=3$ 和 $sqrt(16)=4$。直和得 7 分，所以 $H=2 log 7=log 49$。每个系统读数相同，上确界 $P$ 也是 $log 49$。]

#drill(7,3,true)[用 $11,01,02,03$。第一列只在 $C=0$ 处有 1，后三列各在号码相等的那一行有 1。按这个次序取出就是单位阵。换序不改变秩。]

#sub[概念辨析]

#drill(7,4,true)[第一块行列式是 3，第二块是 $-12$，两块的秩都是 2。这里用实数或复数运算。两地相距 2，各块 $H=2 log 2=2$。直和秩为 4，所以 $H=2 log 4=4$。普通和的行列式是 $5 times 0-2 times 1=-2$，秩为 2，故 $H=2$。

换成相反数后，第二块仍是满秩，直和的读数也没变。普通和却变成零表，读数改为 $-infinity$。]

#drill(7,5,true)[只有上界 10，连 $P(U)>=9$ 是否成立都不知道。改成 8，单调性立刻排除转换。即使读数真是 10，也要检查别的条件。在边长为 1 的正三角形上，让 $U$ 仅在 $A B$ 上共享 10 比特，让 $Y$ 在三处共享 6 比特。两者的 $P$ 分别是 10 和 $3/2 times 6=9$。隔开 $C$，原料秩为 1，目标秩为 64，做不出来。]

#drill(7,6,true)[用 $log 26<log 27$ 放大左边。放大后两边相等，原先较小的左边仍严格小于右边。因此这里不能把充分条件倒着用。]

#sub[方法选择]

#drill(7,7,true)[三点尺度为 3，目标的 $P$ 是 $3 times 12=36$。设最大的加权线长为 $M$，则 $36<=M+3 log 8=M+9$，即 $M>=27$。

再设最后一组花 $L$，其他七组各至多花 24。固定一个系统，在取对数之前，目标得分是 $2^(36/3)=4096$。普通和由直和限制而来，因此
$ 4096<=7 times 2^(24/3)+2^(L/3). $
扣掉前七项至多能提供的 $1792$ 分，得 $2^(L/3)>=2304$，故 $L>=3 log 2304$。]

#drill(7,8,true)[设 $d=2^k$。$3k/2$ 要为整数，故 $k$ 为偶数。$2^4=16$ 不够，$2^6=64>27$。若不要求整数目标，$k=5$ 就够。]

#drill(7,9,true)[若使用 $m$ 项，第一问 $30<=21+3 log m$，故 $m>=8$。第二问 $m>=2^(10/3)$。比较 $10^3<2^10<11^3$，至少需要 11 项。两问得到的都是下界。]

#sub[独立证明]

#drill(7,10,true)[右下角是 $a I_(d-1)$，第一行和第一列除左上角的 0 外都是 $b_j$。若某个 $b_j!=0$，第 0 行非零且以 0 开头，第 $j$ 行以 $b_j$ 开头，故这两行无关。否则秩为 0 或 $d-1$，都不为 1。由于三刀都满秩，若能转换，每处矩阵都可逆，目标却可以收缩出秩 1，矛盾。]

#drill(7,11,true)[隔开 $C$ 时用列 $11$ 和所有 $0j$。隔开 $A$ 时用 $B C$ 列 $11$ 和所有 $0j$，分别抽出第 0 行和每一行 $j$。交换 $A,B$ 不改新表，所以另一刀也够。每次都能抽出单位阵。]

#drill(7,12,true)[前两项各得 $(d-1)^(2/3)$ 分，单个新格得 1 分。目标得 $d$ 分。只须 $2x^2+1<x^3+1$，即 $x>2$。由 $d-1>8$ 得证。这里算的是改过的表，不能拿 10 替换原来对称估计的临界值 25。]

#ans(8,[张量幂与渐近比较])

#sub[基础计算]

#drill(8,1,true)[平均费用高出 2 元的部分是 $60/n$。要求 $60/n<0.002$，等价于 $n>30000$，最小的整数门槛是 $N=30001$。因为 $60/n$ 随 $n$ 增大而减小，从此以后全部合格。改成 $60/n<=0.002$ 就能把 $N$ 降到 30000。]

#drill(8,2,true)[每人的四元组有 $3^4=81$ 种。三人共享时，三人的四元组必须完全一样，故只剩 81 个非零格。不能把三个地点的选择独立相乘。]

#drill(8,3,true)[$131=10 times 12+11$，总费用 $120 times 1.6+11 times 2=214$。多付 $11 times 0.4=4.4$，正好达到书中用的统一上界。]

#sub[概念辨析]

#drill(8,4,true)[绝对值都不超过 $3n$，故都是 $O(n)$。除以 $n$ 后第一项恒等于 3，其余两项都趋于 0，因此只有后两项是 $o(n)$。]

#drill(8,5,true)[偶数项取 2，奇数项取 3 就能同时否定两问。对每个正误差都有无穷多项合格，仍会有无穷多项误差为 1。]

#drill(8,6,true)[奇数项是 $3-1/n$，从下方靠近 3。偶数项是 $5-1/n$，从下方靠近 5。每个尾部都有奇数项和偶数项，该尾部的下确界是留下的第一个奇数项，上确界是 5。于是下极限为 3，上极限为 5。要断言下极限严格小于 3，须存在某个固定的 $epsilon>0$，使 $a_n<=3-epsilon$ 出现无穷多次。这里每个奇数项都低于 3，差额 $1/n$ 却趋于 0。]

#sub[方法选择]

#drill(8,7,true)[总方案数中，两个因子分别提供两笔选择费用。先取对数再除以 $n$，
$ (log m_n)/n=(2 log n)/n+floor(sqrt(n))/n. $
第一项趋于零，第二项在 0 和 $1/sqrt(n)$ 之间，也趋于零。故 $m_n$ 为次指数。

改成 $floor(n/8)$ 后，第二项在 $1/8-1/n$ 与 $1/8$ 之间，极限是 $1/8$。此时每份选择费用的极限为 $4/8=1/2$，所以
$ liminf_(n->infinity) M_n/n>=6-1/2=11/2. $
这个数给最贵一组原料的每份费用作下界。]

#drill(8,8,true)[用 $4 floor(sqrt(n))/n<=4/sqrt(n)$。只要 $sqrt(n)>100$，右边就小于 0.04。可取 $N=10001$。]

#drill(8,9,true)[从第 10001 项开始，一种恒为 1，一种恒为 3。足够靠后的每个尾部都只含新报价，尾部下确界分别是 1、3。]

#drill(8,10,true)[用二进制把 $n$ 写成不同的 2 的幂的和。若 $2^k<=n<2^(k+1)$，至多用 $k+1$ 批。每份额外费用在 0 与 $(k+1)/2^k$ 之间，故趋于零。只取最大一批、其余逐份做，会留下过多的零头。]

#sub[独立证明]

#drill(8,11,true)[乘积取对数后相加，再除以 $n$ 取极限得 0。对和先用 $m_n+k_n<=2 max(m_n,k_n)$，取对数除以 $n$，上界为 $1/n$ 加两项中较大者。它趋于 0，下界是 0。]

#drill(8,12,true)[设 $n=q k+r$。把 $q$ 个整批与 $r$ 个单份逐一合并，空批不计，得到 $L_n<=q L_k+r L_1$。除以 $n$ 后右边至多为 $L_k/k+k L_1/n$。对固定的 $k$，任意稍高于 $L_k/k$ 的水平线最终都压住右边，故上极限满足要求。]

#drill(8,13,true)[每个系统的读数变为原来的 $n$ 倍，故新上确界至多是 $n P(T)$。给定正误差 $epsilon$，在原来的所有系统中找读数超过 $P(T)-epsilon/n$ 的一个，则新上确界超过 $n P(T)-epsilon$。让误差任意小即可。这里用书中读数有有限上界的情形。]

#ans(9,[整除误差与数值误差])

#drill(9,1,true)[$Z=83/8$。分子为奇数，最简分母就是 $2^3$，最少需要 3 位。差为 $Y-Z=-9-3/8$，夹在 $-16$ 与 $-8$ 之间，离 $-8$ 较近。取 $G=-8$，余下 $L=-1-3/8=-11/8$。把三项相加，确实得到 1。]

#drill(9,2,true)[先列出包围各数的两个倍数。$-7$ 在 $-8,-4$ 之间，取 $-8+1$。6 正好在 4 和 8 之间，$4+2$ 和 $8-2$ 都可以。$19/4$ 在 4 和 8 之间，取 $4+3/4$。第二种情形有两个最小拆法。]

#drill(9,3,true)[右上部分依次有两个 $1/4$ 和一个 $1/16$。先求平方和，再除以目标的平方和 3，
$ ε^2=(2/16+1/256)/3=11/256. $
最小分母位数是 4。若只允许 10 位，须有 $2q≤10$，故最大可取 $q=5$。此时右上角是 $1/1024$，恰好用完额度。]

#sub[概念辨析]

#drill(9,4,true)[$3/8=6/16$，所以合格。但 $4 times 3/8=3/2$ 不是整数，故 $b=2$ 不行。$16=2 times 8$ 符合 $q=3$，却不是 32 的整数倍，故 $q=5$ 不行。对固定的数，提高 $b$ 可以把原分子加倍，降低 $q$ 可以把原倍数加倍，两种改变都保留了原来合格的数。]

#drill(9,5,true)[最大绝对值仍是 1，平方和仍为 1，故两种范数不变。总格数由 $D$ 增至 $D'$ 时，每格平方的平均数由 $1/D$ 降至 $1/D'$。若目标和近似都补零，相对误差不变。]

#sub[方法选择]

#drill(9,6,true)[甲的最坏一格偏了 1，乙只偏 $1/64$，故逐格检查只有乙通过。甲的偏差长度为 1，乙有一万格，偏差长度为 $100/64=25/16$。除以目标长度 10，分别为 $1/10,5/32$，相对误差检查只有甲通过。]

#drill(9,7,true)[最少要给 $5(r-1)$ 位，故 $5(r-1)≤12$，最大可做三阶。若做四阶，保留 $q=5$ 时要把 $b$ 至少提到 15。保留 $b=12$ 时可把 $q$ 降到 4。这里只判断这一个构造。]

#sub[独立证明]

#drill(9,8,true)[设目标中有 $m$ 个 1。每个这样的格子上，$L_i=1-G_i$ 是奇数，故 $abs(L_i)≥1$。仅这些格子就有
$ norm(L)_F^2≥m=norm(Y)_F^2. $
因 $m>0$，两边开方后能除以 $sqrt(m)$。令 $G=0,L=Y$ 即可使相对误差为 1。]

#drill(9,9,true)[设 $Y$ 有 $m$ 个 1。则 $norm(Y)_F^2=m$。修正 $L$ 只在擦去的 $k$ 个位置是 1，其余为零。所以 $ε^2=norm(L)_F^2/norm(Y)_F^2=k/m$。若允许把原来的零也改动，分子就未必等于 $k$。]

#drill(9,10,true)[写成 $u_i v_j$，由 $u_j v_j=1$ 得 $v_j=1/u_j$。于是第 $j+1$ 行第 $j$ 格为 $u_(j+1)/u_j$。例如三阶时 $(u_2/u_1)(u_3/u_2)=u_3/u_1$，恰好是右上角 $u_1/u_3$ 的倒数。对一般的 $r$，把这 $r-1$ 个数相乘，中间因子消去，得到 $u_r/u_1=2^((r-1)q)k$，其中 $k$ 是非零整数。右上角是它的倒数，最简正分母为 $2^((r-1)q)abs(k)$。把分母写成 $2^b$ 后再约分，最简分母必定整除 $2^b$。所以 $abs(k)$ 也只能是 2 的幂（包括 1），且 $2^((r-1)q)$ 整除 $2^b$，即 $b≥(r-1)q$。]

#ans(10,[行列式与矩阵秩下界])

#drill(10,1,true)[从 3 往右看，1 和 2 比它小。从 4 往右看，2 比它小。共三个逆序，符号为负。按行从上到下选第 3、1、4、2 列，得到 $-a_(1 3)a_(2 1)a_(3 4)a_(4 2)$。]

#drill(10,2,true)[第 1 列全为零，保留第 2、3 列。第 1、2 行又成比例，换选第 1、3 行，得到 $1 times 3-2 times 1=1$。故秩至少为 2。第 1 列全零又保证秩至多为 2，恰为 2。]

#drill(10,3,true)[核的方程是 $x+y+z=0$。先让第三个分量为零，取 $(1,-1,0)$。要使另一支向量同它垂直，还要有 $x-y=0$。取 $x=y=1$，代回核的方程求得 $z=-2$，于是第二支可取 $(1,1,-2)$。两者点积为 0，分别除以 $sqrt(2)$ 和 $sqrt(6)$ 就得到所求单位向量。$I_3-B$ 有三个对角格为 $2/3$，其余六格全为 $-1/3$，所以
$ norm(I_3-B)_F^2=3 times 4/9+6 times 1/9=2. $
又因 $B$ 的秩为 1，故 $3-rk B=2$，取得等号。]

#sub[概念辨析]

#drill(10,4,true)[令第 1、2 行分别是 $(1,0,0),(0,1,0)$，第三行取它们的和 $(1,1,0)$。三行没有两行成比例，但行相关，行列式为零。也可观察到第三列全为零。]

#drill(10,5,true)[取 $U=mat(1,0;0,0),V=mat(0,0;0,1)$。两者的行列式都是 0，和为 $I_2$，行列式为 1。固定第二行 $w$，用 $D$ 表示按行写的行列式，正确的公式是 $D(u+v,w)=D(u,w)+D(v,w)$。]

#drill(10,6,true)[从等式看出 $Z=I_r-G$ 必为整数表。按排列展开行列式，顺序排列的乘积是奇数，其他排列至少用到一个非对角格，乘积为偶数。奇数加减偶数仍为奇数，故秩为 $r$。]

#sub[方法选择]

#drill(10,7,true)[若 $R>5$ 已经足够。若 $R≤5$，把已知的上界和整除下界放在一起，
$ 2^(20-5R)≤abs(D)<2^5. $
所以 $20-5R<5$，即 $R>3$。秩是整数，至少为 4。若题目只说绝对值不超过 32，$R=3$ 就没有被这一步排除。]

#drill(10,8,true)[已知的是全部格子的平方和，适用第 10.6 节。行列式绝对值至多为 $(6/sqrt(4))^4=81$。取 $3I_4$，各行等长且垂直，F 范数是 $sqrt(4 times 9)=6$，行列式正是 81。]

#drill(10,9,true)[第 10.4 节给出 $20-rk B≤2.25$。左边是整数，至多为 2。要试能否保住 19，先擦掉两个对角格，还差 $0.25$ 的误差平方。把另一个对角格从 1 改成 $1/2$，便恰好补齐。所得矩阵的秩只有 18。]

#sub[独立证明]

#drill(10,10,true)[由 $0≤r-rk B≤norm(E)_F^2<1$，得 $rk B=r$。方阵满秩意味着像为整个空间且核为零，故每个输出有唯一原像，$B$ 可逆。一阶时取 $E=(1)$，就有 $B=(0)$，已不可逆。]

#drill(10,11,true)[若行相关，行列式为零，行长之积为正，不能取等号。若独立，依次减去投影。只要某一行与此前某行不垂直，它在此前各行张成的空间上就有非零投影，减去投影后严格变短。各行新长度都为正，其他长度不增加，故最终之积严格变小。反过来，行本来就两两垂直，由第 10.5 节的乘积公式取等号。]

#drill(10,12,true)[把估计里的分式同除以 $q$。分母 $1+b/q$ 趋向 1，分子中扣除的一项满足
$ 0≤(log_2 (1+ε/sqrt(1-ε^2)))/q
≤log_2 (1+ε/sqrt(1-ε^2))→0. $
连同因子 $1-ε^2$，得到 $R/r$ 的下界趋于 1。于是任给 $δ>0$，从某一项起都有 $R/r>1-δ$。这就证明下极限至少为 1。要断定极限为 1 还缺少上界。

取 $Y=mat(1,1;1,1)$，$G=2^q I_2$，$L=0$，$b=0$，让整数 $q$ 从 2 开始趋向无穷。$Y$ 的秩为 1，$Z=Y-G$ 的行列式为 $(1-2^q)^2-1=2^q (2^q-2)>0$，秩为 2。比值一直等于 2。]

#ans(11,[模比较与传递性])

#drill(11,1,true)[先把分数约至最简，分别比较绝对值和分母。第一项以分母 16 为准，高度 4。第二项有 $2^6<65≤2^7$，取 7。最后一项的分母 64 给出 6。]

#drill(11,2,true)[第一项除去两个因子 2，第二项增加三个。因此输出的整除误差被 $2^10$ 整除。取第一项的输入误差为 $2^12$，第二项的为 0，就恰好剩 10 位。

小误差的绝对值至多为
$ (1/4+8) 2^(-12)=33 times 2^(-14). $
取 $L_x=2^(-12),L_y=-2^(-12)$，前后两项同号相加，正好达到这个值。]

#drill(11,3,true)[$η n=10$，直和份数最多 $2^10=1024$。每份是 $I_2$ 的 200 次张量幂，秩为 $2^200$。把份数用满，直和的秩为 $2^210$。整除和数值精度都要求 $c n=600$ 位。]

#sub[概念辨析]

#drill(11,4,true)[令 $c=9$，这个上界就比要求的 $2^(-9n)$ 大，故资料不足以确认。但上界未必达到，还有可能换另一种算法，也不能否定。]

#drill(11,5,true)[定义要求从某处起的每个正整数。先只给偶数一半的指数额度，奇数 $n$ 最多用 $2 times 2^(η(n-1)/2)$ 份。当 $n≥2/η$ 时，$1+η(n-1)/2≤η n$，所以份数不超过 $2^(η n)$。精度和高度还得另查。]

#sub[方法选择]

#drill(11,6,true)[整除只损失 $2n$ 位，$7n$ 位够了。数值误差却可能放大 $2^(6n)$ 倍，内层只给 $7n$ 位就只保证剩 $n$ 位。两者取较大的损失 6，取内层 $11n$ 位即可。相加后仍有 $5n-1≥4n$ 位。]

#drill(11,7,true)[两端距离为 1，故 $Δ(S)=1,w_m=m$。取 $λ_m=m$，并注意到
$ floor(m/4)≤log_2 (2+h_m)≤floor(m/4)+2. $
代入得 $c_m≥3m/4-o(m)$。若只有 $100m$ 位的保证，精度除以 $m$ 只得到常数 100。它不能保证存在趋于无穷的 $λ_m$，所以不能直接套用。]

#sub[独立证明]

#drill(11,8,true)[取 $η=1/2 log_2 (b/a)>0$。原料允许提供的秩除以 $b^n$ 至多为
$ (2^η a/b)^n=(sqrt(a/b))^n→0. $
目标有 $b^(2n)$ 格，F 范数为 $sqrt(b^n)$。取正整数 $c>1/2 log_2 b$，则相对误差至多为 $(sqrt(b)/2^c)^n→0$。分母位数上限可取某个固定的 $K$ 乘 $n$，故第十章给出的秩比下界趋于 $c/(c+K)>0$，矛盾。]

#drill(11,9,true)[每个地点的映射取 $n$ 次张量幂，便能把一份 $Y_n$ 精确送到 $X_n$。若原来所有局部系数高度至多为 $h$，新矩阵的每格是 $n$ 个旧系数的乘积，绝对值和最简分母均至多为 $2^(h n)$。取 $C=max(1,ceil(h))$，两笔误差都为 0，而且 $1≤2^(η n)$。所有量词都满足。]

#ans(12,[张量网络的边界与误差估计])

#drill(12,1,true)[两张编号清单各有 $4^2=16$ 项，同时出现在两张清单里的有 $3^2=9$ 项。因此有 $16+16-9=23$ 个校验器。每个校验器收一个输入，16 份表供给其中 16 个，还要从边界输入 7 个。每个四值号码占 $log_2 4=2$ 比特，故容量是 14 比特。]

#drill(12,2,true)[从 $y$ 的第一、第二、第三个坐标各减一次 1，依次得 $(1,4,1),(2,3,1),(2,4,0)$。第一格和第三格的第二坐标都是 4，超出盒子。只有第二格接得上，故 $a,c$ 两端留在边界。注意校验编号本身可以有坐标等于 $R+1$。]

#drill(12,3,true)[第一问两个边界接口都作输入。要让 $1+3+b$ 被 6 整除，$b$ 必须填 2。第二问改由 $b,c$ 输入。$b$ 的值从盒内第二格来，边界只需填 $c$。输出的 $a$ 留在边界。每个方向都能计算，边界输入的名单却变了。]

#drill(12,4,true)[一层有 $2^3=8$ 格，层数也是 8，故 $n=64$。有 $N=n/R=32$。每格贡献 $5/2$，共得 $64 times 5/2=160$，也等于 $N w(Y)$。]

#drill(12,5,true)[先选两个位置放 $Z$，再从剩下两个位置中选一个放 $L$，最后一个位置放 $G$。共 $binom(4,2) times 2=12$ 种。比例为 $(1/2,1/4,1/4)$，熵为
$ -1/2 log_2 (1/2)-2 times 1/4 log_2 (1/4)=3/2. $
于是排法数至多为 $2^(4 times 3/2)=64$。若把每个位置独立抽签，合格的 12 种排法总概率恰为 $12/64$，这就解释了为什么上界没有取到。]

#sub[概念辨析]

#drill(12,6,true)[取 $R=2,a=(0,0),b=(2,0),c=(0,2)$。格子 $(1,1,1),(2,1,1)$ 的 $b$ 端分别接到 $(1,2,1),(2,2,1)$。两处位置同为 $(2,1)$，校验编号却不同。若把它们接到同一校验器，光是 $b$ 端就来了两个数，已经改变了关系。]

#drill(12,7,true)[校验应允许任意两个输入。输入 0 和 1 时，“都相等”没有解。反过来，给定一个输入 0，校验允许另外两个号码同为 0 或同为 1，无法唯一确定两个输出。二端时两种关系恰好相同，三端时各自负责不同方向。]

#drill(12,8,true)[同一份表上的等式 $Y=U+L$ 必须经过同一个线性变换。取一格 $Y=1,U=L=1/2$。若只给 $U$ 变号，和就成了 0。无论对原来的 1 怎样变号都得不到它。不同格子的表可以独立选，展开同一份表时却要共用选择。]

#drill(12,9,true)[不能。取 $q=b=1$，$β=1/2$。令 $n$ 为偶数并取 $j=n/2+1$，只能保证 $2j-n=2$ 位。若每个 $G$ 因子恰为 2、其余因子恰为 $1/2$，乘积确实是 4。仅凭这个估计，除以 $N$ 后下界还会趋于 0。]

#sub[方法选择]

#drill(12,10,true)[这里 $β=1/3$。两道门槛需要同时留出正的余量，当且仅当 $α+β<1$，即
$ log_2 (1+3ε)<2/3 quad ⇔ quad 0≤ε<(2^(2/3)-1)/3. $
取 $ε=1/6$，则 $α=log_2 (3/2)$。因 $(3/2)^5=243/32<8$，有 $α<3/5$。可取 $l=3/5,u=7/20$，两者之和为 $19/20$，至少还有 $1/20$ 的位置用 $Z$。]

#drill(12,11,true)[每一处有至多 $(t+1)^3$ 种记录，总比特数上界为 $3R^r log_2 (t+1)$。除以 $N$ 得 $(3R log_2 (t+1))/t$。代入 $t=R$，得 $3 log_2 (R+1)$，这个上界不趋于 0。代入 $R^2$ 得 $(3 log_2 (R^2+1))/R→0$，满足要求。]

#drill(12,12,true)[由 $(9/8)^4<2$ 知 $γ=1/4-log_2 (9/8)>0$。逐格上界为 $2^(A/2-γ R N)≤2^((3-γ R)N)$。要求 $3-γ R≤-20$，取 $R≥ceil(23/γ)$ 即可。若只验证 $γ>0$，还读不出要多少格。]

#drill(12,13,true)[当 $x=1/2$ 时，$h=1$，商为 2。改取 $x=3/4$，有 $z=1/4$，熵为 $2-(3/4)log_2 3≈0.811$，商为 $8-3 log_2 3≈3.245$。熵变小，商反而变大。要估计每次用 $Z$ 的负担，必须把分母一起考虑。]

#sub[独立证明]

#drill(12,14,true)[固定格子编号的和 $i+j=s$。可选的 $i$ 从 $max(1,s-R)$ 到 $min(R,s-1)$，相邻两格共用一个校验，连续排成一条通路。故 $2≤s≤R+1$ 时有 $s-1$ 格，$R+1≤s≤2R$ 时有 $2R+1-s$ 格。沿通路每步位移都是 $(a-b)/R$，有 $k$ 格就走出 $k D/R$ 的端点距离。各通路合计 $R^2$ 格，故总距为 $R D$。]

#drill(12,15,true)[同样有 $1<c^(j-l n)$。补齐二项式以后，除去公共因子所得上界为 $((1+ε+c ε)/c^l)^n$。底数小于 1 的条件是 $l>log_c (1+(1+c)ε)$。当 $c=3$ 时，只须 $7/6<3^(1/4)$。两边四次方，$2401/1296<3$，通过检验。]

#drill(12,16,true)[把每组中的位置依次编号，再把各组接成一长排。各组各选一种合格排法，就得到一个满足总次数条件的长排法，且不同选择给出的长排法不同。为什么可以倒着认出来？因为事先知道各组长度，只要在接好的长排上每到一组的末尾就画一道分隔线，各组原有的排法就全都回来了。因此乘积至多是只限制总次数时的排法数。对长排法直接用第 12.12 节，得上界 $2^(T h(p))$。这个证明甚至用不到各组的具体比例。]

#ans(13,[双误差下的几何下界])

#drill(13,1,true)[由 $1+3ε=4/3$ 得 $α=log_2 (4/3)$。又有 $β=2/8=1/4$，$θ=3/4-log_2 (4/3)$。由于 $(4/3)^2<2$，有 $α<1/2$，故 $θ>1/4$，可以使用。]

#drill(13,2,true)[所需条件为 $1+3ε<sqrt(2)$。代入 $1/7$ 得 $10/7$，平方是 $100/49>2$，原保证不够。代入 $1/8$ 得 $11/8$，平方是 $121/64<2$，这次够了。前一种情形若知道实际误差更小，仍可再试。]

#drill(13,3,true)[周长为 8，半周长 $Δ(S)=4$。对角线也是直径，长 $2sqrt(2)$。故
$ w(Y)=4 log_2 8+2sqrt(2) log_2 2=12+2sqrt(2). $
对角线两端各有 $8 times 2=16$ 种号码对，另两点各有 8 种选择，故 $log_2 D_Y=4+4+3+3=14$。代入得
$ P(Z)≥12+2sqrt(2)-(0.28sqrt(2)+4 log_2 3)/0.99. $
右边约为 $8.025$。精确的下界由上式给出。]

#drill(13,4,true)[四个顶点到中心距离相等，都是 $sqrt(2)$。各下标比特数相加是 14，故搬运费用为 $14sqrt(2)$。扣去目标值，共同上界为 $14sqrt(2)-(12+2sqrt(2))=12(sqrt(2)-1)$。]

#sub[概念辨析]

#drill(13,5,true)[这时 $Z=Y-G$ 是整数表，实际可取 $b=0$，故 $α=β=0$，$θ=1$，熵为 0。代入即得。若允许小误差，在相距 1 的两点取 $Y=I_2$。把第 13.3 节的 32 换成 $d=2^1000$，得
$ Z=mat(1,1/d;d,1), quad G=mat(0,0;-d,0), quad L=mat(0,-1/d;0,0). $
取 $b=q=1000$ 即合格。$L$ 的长度仅 $1/d$，$Z$ 的第二行却是第一行的 $d$ 倍，所以 $P(Z)=0<1=w$。]

#drill(13,6,true)[设两张目标片的 F 范数都为 $H$。两张误差片的平方和为 $H^(2)(1+9)/64$，目标的平方和为 $2H^2$。故 $ε^2=5/64$，$ε=sqrt(5)/8>1/4$。能直接平均的是误差的平方。]

#drill(13,7,true)[有 $β_n=1/4$。虽然 $α_n→0$，$a_n$ 却趋于 $1/4$。第 13.5 节用直径估计时，分子第一项趋于 $3/4$，没有消失。

换用中心。每个顶点有 $2^n$ 种号码，搬运总费用至多 $3n/sqrt(3)$。扣去 $3n/2$，两项修正各有 $K≤n(sqrt(3)-3/2)$。把第 13.2 节两边除以 $n(1-a_n)$，熵至多为 $log_2 3$，因此
$ 3/2-P(Z_n)/n≤(a_n (sqrt(3)-3/2)+3/(2n) log_2 3)/(1-a_n). $
右边趋于 $(sqrt(3)-3/2)/3$。$m_n=n^4$，每份选择费用 $6(log_2 n)/n→0$。由求和法则，
$ liminf_(n→∞) M_n/n≥3/2-(sqrt(3)-3/2)/3=2-sqrt(3)/3>1.4. $
最后用 $sqrt(3)<1.8$ 即可。原来只要换个集合点，仍能排除这种报价。]

#sub[方法选择]

#drill(13,8,true)[相距 1 的两地点满足 $P(Z)=log_2 R$。第 13.2 节的下界约为 $4.697$，换成秩得 $R≥2^(4.6969…)≈25.94$，取整只得 26。第 10.10 节直接给出 $R≥128$，能超过 100。若题目要求证的是多种方案中至少一组的总长，事先并不知道一刀能否量全，就要考虑整张表的谱值。]

#drill(13,9,true)[先在同一尺度上比。$log_2 32=5$，于是 $M_n/n≥1.5-24/1017-7.5/1024$。因为 $24/1017<0.024$，$7.5/1024<0.008$，右端大于 $1.468$。因此可排除每组都只花 $1.46n$。]

#drill(13,10,true)[先算每份承担的选择费用。第一种至多 $1.5/sqrt(n)$，故下极限至少为 $1.5$。第二种的选择费用趋于 $1.5/10$，从 $M_n/n≥P(Z_n)/n-1.5(log_2 m_n)/n$ 得下极限至少为 $1.35$。后者并没有证明 $1.35$ 能够达到。]

#sub[独立证明]

#drill(13,11,true)[第 13.5 节只用到两种误差条件，不限制方案数。因此给定 $δ>0$，对所有充分大的 $n$，
$ 1.5-δ≤P(Z_n)/n≤1.2+1.5(log_2 m_n)/n. $
移项得 $(log_2 m_n)/n≥(0.3-δ)/1.5$。取下极限，再令 $δ$ 趋于零，得到 $1/5$。]

#drill(13,12,true)[要求严格大于，先留一道正的余量。令 $δ=(d-c Δ(S))/2>0$。由第 13.5 节，充分大时 $P(Z_n)/n≥w(Y)-δ$。另一方面按求和法则，$P(Z_n)/n≤w(Y)-d+Δ(S)(log_2 m_n)/n$。消去 $w(Y)$ 得 $Δ(S)(log_2 m_n)/n≥d-δ=c Δ(S)+δ$。因 $Δ(S)>0$，相除再取 2 的幂，便得到严格不等式。]

#drill(13,13,true)[把中心当作原点。记三顶点的位置向量为 $a,b,c$，它们的和为 0，长度均为 $1/sqrt(3)$。令 $u_a=sqrt(3)a$，其余类推，便有三个和为零的单位向量。对任意集合点 $o$，按投影不超过长度，$norm(a-o)≥u_a dot (a-o)=1/sqrt(3)-u_a dot o$。对三个顶点分别写出再相加，含 $o$ 的项恰好抵消，总和至少是 $sqrt(3)$。在中心取等号。]

#danswer("A",[两种误差缺一不可吗])

#drill("13A",1,true)[$-x'$ 在 $-15$ 和 $-15-1/8$ 的中点 $-15.0625$ 左边，故取 $Z=-15-1/8$。仍加 $G=16$，得 $7/8$，还差 $L=1/8$。$1-x≈0.07107$，$Z+x'≈-0.05393$，两者相减，偏差未能抵消。]

#drill("13A",2,true)[两表平方范数为 $5,4$，内积为 4，故 $γ^2=16/(5 dot 4)=4/5$。只差一个 1，故 $ε^2=1/5$，$P(X)=log_2 4=2$。下界给出 $log_2 5-log_(2)(5/4)=2$，正好相等。]

#drill("13A",3,true)[$(1,1,0)$ 这一格乘上 $u_1 v_1 u_0 v_0=u_1^2 u_0^2=1$。丙的两个符号相乘恒得 1，只剩甲乙之间的比较。]

#drill("13A",4,true)[有 $4^n$ 个格子，每格偏差平方至多 $4^(-n)$，总和至多 1。除以目标的平方范数 $2^n$，得到 $ε_n^2≤2^(-n)$。由第 13A.9 节，$P(Z_n)≥n+log_(2)(1-2^(-n))$。又因秩至多 $2^n$，每份谱值趋于 1。]

#drill("13A",5,true)[每四行一组，组内填 $2^(10(i-j))$。最右上角用足 30 位，组外填零，组内下三角用整除修正，上三角用小误差修正。相对误差至多 $1/sqrt(2^20-1)<1/128$，共 8 块，秩为 8。要排除别的构造，再用第 10.10 节。沿用第 13A.4 节的放缩，任一合格矩阵的秩都大于 $32 dot 63/64 dot (10-1/4)/40=2457/320>7$。秩为整数，故最小为 8。]

#drill("13A",6,true)[第 13A.9 节给出 $P(X)≥2 log_(2)(80 dot 15/16)=2 log_2 75$。丢掉 5 个号码，误差平方为 $5/80=1/16$，正好达到下界。改成 81 时，实数下界变成 $2 log_(2)(75+15/16)$。只靠删号码，至少要留 76 个，这种办法给出的上界是 $2 log_2 76$。两界有差距。没有证明任意多地实数表的谱值都只能取 $2 log_2 r$（$r$ 为整数），不能贸然给下界里的数取整。]

#drill("13A",7,true)[全同的下标有 $N$ 种。两两相同而两对不同的，先选两个不同的下标，再在四个位置里选两个给较小者，有 $N(N-1)/2 dot 6$ 种。相加得 $3N^2-2N$。于是 $p≤(3N^2-2N)n^4/N^4$。对称格算一次，有 $2^(n)(2^n-1)/2$ 对。若 $N=n^k$，上界之和至少为 $2^(n)(2^n-1)n^(4-2k)/2$，最终大于 1。这只说明此估计不够强。]

#drill("13A",8,true)[令 $u_n=(log_2 (1+b_n/q_n))/n≥0$，则 $A_n/n=max(0,1-u_n)$。若 $u_n→0$，由普遍下界 $P(Z_n)/n≥A_n/n-1/n$ 便得①。反过来，若 $u_n$ 不趋于零，因各项非负，必有固定的 $δ>0$ 和无穷多个 $n$ 满足 $u_n≥δ$。对全列采用分块构造。在这些 $n$ 上，
$ P(Z_n)/n≤max(0,1-δ)+log_(2)(2n+1)/n. $
右端趋于一个严格小于 1 的数。全列的下极限不可能更大，故①不成立。]

#danswer("B",[半周长与距离的选择])

#drill("13B",1,true)[设隔开甲、乙、丙的价格为 $a,b,c$。有 $2a=5+8-7=6$，所以 $a=3,b=5-3=2,c=8-3=5$。三把刀上分别跨过 $3,5,5$ 比特，得 $3 times 3+2 times 5+5 times 5=44$。按号码算，三人价格为 $3+2+5=10$，乙丙价格为 7，故 $10 times 3+7 times 2=44$。]

#drill("13B",2,true)[第一个号码用 $A U,U V,V C,V D$，第二个用 $B U,U V,V D$。中间一段 $U V$ 与末段 $V D$ 都要收两笔钱，共有 3 比特经过。合计 $2+4+2 times 1+3 times (3+2)=23$。也可按号码算 $11+2 times 6=23$。]

#drill("13B",3,true)[不能这样排除。图 13B-6 只能说明正三角形那张欧氏图补不上路口。若取路口作 $A,B$ 的中点，取 $z=C$，中点平方不等式给出 $1≤4-1=3$，并无矛盾。其余非平凡的中点情形只须交换三家店的名字。同样的检验没有发现矛盾，也不足以证明谱系统存在。]

#drill("13B",4,true)[两人时都是 1。三人时，单人刀只跨了三把，两两分组刀却全部跨过，都是 $3/2$。四人时分别是 2 和 $3/2$。只有最后一种情况较高。也可用三人价格等于三个距离半和来核对第二项。]

#drill("13B",5,true)[两刀单价都是 1，$M=max(2n-3,2n-1)=2n-1$。逐列取最大是 $2n$，故 $E=1$。即使只扣实际的 $E$，也只能推出 $M≥2n-2 log_2 2-1=2n-3$。排除不了，并不表示真有这样的方案。]

#drill("13B",6,true)[用 $f(x,y)=x+y$，四店依次在 $0,3,7,5$。所求下界是 $7+2(7-3)=15$。沿原图第一、二、四、三家的顺序接线，各送一比特，费用 $3+2+2=7$。在两个中间地点只保留两边号码相等的项，就得到四人共享。第二、三家再直接共享两比特，花 $2 times 4=8$。一组合计 15。]

#drill("13B",7,true)[配方得 $(2x+y)^2+4y^2$，取 $F(x,y)=(2x+y,2y)$。图像为平行四边形，两条邻边向量 $(2,0),(1,2)$，半周长是 $2+sqrt(5)$。由第 13B.6 节，这就是所有整平面系统给出的读数。]

#drill("13B",8,true)[单人刀隔开 4 对，二对三的刀隔开 6 对。若两类总价为 $u,v$，有 $4u+6v=10$，故 $5/3≤u+v≤5/2$。五把单人刀各收 $1/2$ 取上端。十把二对三的刀各收 $1/6$ 取下端，因为固定两人被隔开时，二人组要从这两人中挑一人，再从余下三人挑一人，共 $2 times 3=6$ 种。两份价格按比例混合得到整个区间。]

#drill("13B",9,true)[取 $x=(1,0),y=(0,1)$。两向量长度都为 1，和与差的长度都为 $2^(1/p)$。平行四边形恒等式要求 $2 times 2^(2/p)=4$，即 $2/p=1$。反之，$p=2$ 时就是欧氏平面，第 6.8 节已给出存在性。]

#danswer("C",[几何下界何时能够达到])
#drill("13C",1,true)[各段取值数依次为 $3,12,4$。记两种号码为 $i,j$。$C$ 收到左边的 $(i,j)$ 和右边的 $k$，若 $j=k$ 就输出 $e_((i,j))$，否则输出零向量。$B$ 还要核对左右的 $i$，只输出 $j$。总费用 $log 3+2 log 12+log 4=3 log 3+6$。]
#drill("13C",2,true)[两次后减前分别为 $-4,2$，右减左得 $6=2(r-l)$。横线的总数增加 3，故离开后有 10 单位通过。一直穿过此处而不在这里接头的线，前后都算，变化为零。]
#drill("13C",3,true)[精确时最优分组方案的最大组有 $ceil(17/4)=5$ 项，最低费用是 $3 log 5$。每组至多花 6，等价于分组构造中每组至多放四项。定理 13C.5 说明这也给出一般方案的准确门槛，$(1-ε^2)17≤16$，所以 $ε≥1/sqrt(17)$。等号时删去一项即可。]
#drill("13C",4,true)[隔出一个点或两个相邻点，剪断两条线，原料秩与目标秩都是 4。隔出相对两点，剪断四条线，原料秩 16，严格大于 4。没有别的非平凡切割。若能转换，就会按 $w(Y)$ 精确交付不共线的共享号码，与定理 13C.3 矛盾。]
#drill("13C",5,true)[$B$ 把两根短线的号码核对，相同就送到 1，不同就送到 0，可以得到长线。只拿长线，隔开 $B$ 的秩为 1，做不出短线方案在这一刀的 $4^2=16$。这一刀恰好不能用直线把两侧隔开。]
#drill("13C",6,true)[把 $A,B,H$ 放在一边，$K,C,D$ 在另一边。无论 $K D$ 上有多少线，这一刀的原料秩只有 5，目标秩为 6。若允许加 $H D$，使二值号码走 $B H,H D$，三值号码仍沿原路线。$H K$ 的五值线和 $K D$ 的六值线各保留前三种取值，其余基向量在一端送到零。多余的十值线只留一个取值，使它贡献因子 1。]
#drill("13C",7,true)[由 $N=2^100,D=1$ 得 $m≥2^100/2^94=64$。按前六位分组，每组只传后 94 位，输出时各家补上该组的前六位即可。中间两家退出时，两端的秩所给出的下界不变，直接连接两端仍能达到。]
#drill("13C",8,true)[去掉取值数为 1 或只有一位订户的号码。按定理 13C.1，各种号码分开计费，每项都至少为相应的几何下界，故总价取等要求逐项取等。由定理 13C.3，各种号码的订户须分别共线。对其中之一，树上两端间的路径已至少有两端直线距离那么长。还有分岔就多花一段正长度。沿两端连线方向投影，每段的有向投影至多等于自身长度，且只在同向时相等。所以沿路必须始终朝同一方向走。反过来，若每棵子树都是这样的路径，长度就是两端距离，定理 13C.1 直接给出等号。]
#drill("13C",9,true)[两条四值线组成树，费用为 4。反过来，隔开 $A$ 得 $p q≥4$。若 $p q>4$，$p=1$ 时 $q,r≥5$，$p=2$ 时 $q,r≥3$，$p≥3$ 时三者都至少是 3，每种情况都有 $p q r>16$。

若 $p q=4$，$p=1$ 时 $q=4,r≥4$。只剩 $p=q=2$。隔开 $A$ 时输入、输出秩均为 4，所以 $A$ 的操作矩阵 $F$ 可逆。在它的输出上用行向量 $z=(u tensor v) F^(-1)$。按提示，$u tensor v=(1,t^2,t,t^3)$。$z$ 的每个分量都是非零多项式，因为 $F^(-1)$ 的每一列都非零，四项次数各异。四个多项式一共只有有限个实根，选一个避开它们的 $t$。目标在 $B,C$ 之间留下对角元为 $z$ 的矩阵，秩为 4。

原料在 $A$ 被 $z F=u tensor v$ 读过以后，$B,C$ 各多了一个本地向量，真正横跨两点的只剩 $r$ 值线。故秩至多为 $r$，得到 $r≥4$。综上 $p q r≥16$，费用至少为 4。]

#danswer("D",[怎样把有限份数的下界算准])

#drill("13D",1,true)[和向量的长度为 $sqrt(2+2cos 120 degree)=1$。就地权重为 1 时恰好满足判据，为 $1/2$ 时可朝和向量方向移动来节省费用。]

#drill("13D",2,true)[总费用为 $20+10sqrt(13)/3$。因 $13>(18/5)^2$，它大于 32。又 $13<(181/50)^2$，故它小于 $20+181/15<18+10 dot 141/100<18+10sqrt(2)$。]

#drill("13D",3,true)[$Y$ 左右分开是两个 $I_32$ 的积，每一侧还须能拆成两个向量。但 $I_32$ 的秩为 32。也可直接看上下展平，秩为 1024，四向量的积只能给出至多 1。]

#drill("13D",4,true)[第一行沿用第 13.4 节的粗估计 $K_A≤P(A)$（$A≠0$）。也可先用 $P(A)≤20sqrt(17)$，再算 $K_A≤max(0,20sqrt(17)-10)=20sqrt(17)-10$。下界增加 $10(α+β)/θ$。]

#drill("13D",5,true)[竖切分开左右，逐组从左到右分层，辅助点不必相同。于是 $65≤4 dot 2^(W/4)$，故 $W≥4 log_2 (65/4)>16$。]

#drill("13D",6,true)[代入 $n=3,k=6$，两点合并，得 $6sqrt(17)$。直接沿两条水平边各传三位只花 24。左右展平秩为 64，分层给出下界 $4 log_2 64=24$。]

#drill("13D",7,true)[上下两边的编号各自相同且小于 8 时，$E$ 才填 1，故展平后是 $v v^T$。若 $x=c v(v^T x)≠0$，$x$ 必为 $v$ 的倍数。代入 $v$ 可知恰在 $8c=1$ 时不可逆。报告里 $c>1$，秩为 1024。]

#drill("13D",8,true)[$norm(L)_F≤32/128=1/4$，而 $G$ 至少一项绝对值不小于 $2^45$，不可能相消。整数表 $32L$ 的平方和至多为 64。秩为 64 迫使它恰有 64 个非零格，皆为 $±1$，分居不同行、不同列。这给出行列式为 $±1$ 的子式。加上逐格为偶数的 $32G$ 后，子式仍为奇数。故和的秩至少 64，减去秩一的目标仍至少 63，再用分层。]

#drill("13D",9,true)[同样取两次倒影的平均，只须在 $[0,a/2]$ 上使 $4n sqrt(x^2+d^2/4)+k(a-2x)$ 最小。先设 $k<2n$。将 $(x,d/2)$ 与 $(2k,2sqrt(4n^2-k^2))$ 作内积，得下界 $a k+d sqrt(4n^2-k^2)$，等号要求 $x=(d k)/(2sqrt(4n^2-k^2))≤a/2$，即 $k≤k_0=(2n a)/sqrt(a^2+d^2)$。从 $k_0$ 起两点合并，取 $x=a/2$，费用恒为 $2n sqrt(a^2+d^2)$，降低到临界位数即知不能更省。取 $a=4,d=1$ 得命题 13D.2。取 $k=0$ 得 $2n d$，只付两条竖边上的费用。]

#danswer("E",[张量秩与算术近似])
#drill("13E",1,true)[地点改变，表中各项不变，秩仍为 2。上排谱值 2，下排 3，半周长都是 3，商分别为 $2/3$ 和 1。]
#drill("13E",2,true)[总指数分别为 $6(0+4-6)=-12$ 和 $6(0+4-2)=12$。两格都在对角线外，前者填 $2^(-12)$，记 $L=-2^(-12)$。后者填 $2^12$，若 $q≤12$，可记 $G=-2^12$。]
#drill("13E",3,true)[等式四张表须用同一次线性操作，否则等式未必保留。固定行、列，在第三个下标的两个位置各填 1，其他全填 0。全用正号时范数从 $sqrt(2)$ 变成了 2。]
#drill("13E",4,true)[此时 $u_n=n-floor(sqrt(n))$，所以 $u_n/n→1$，但 $A_n=floor(sqrt(n))$。任何一列合格近似的秩的对数最终都至少为 $floor(sqrt(n))-1$，趋于无穷。]
#drill("13E",5,true)[$u_n=log_(2)(9/8)$，除以 $n$ 后趋于零。$β=1/9$，故 $β/(1-β)=1/8$。重复第 13E.7 节的估计，下界为 $3/2-(sqrt(3)-3/2)/8$，强于收缩所得的 1。]
#drill("13E",6,true)[每个三角形至多切到两条边。把共用点单列，其余四点放到另一侧，就能切到四条。任一方向上的每一小段，跨过它的边至多四条，乘段长相加，再对方向积分，便得所求。]
#drill("13E",7,true)[从共享表出发，把第 $j$ 个基向量分别送到第 $j$ 块的三个因子。反向时每块在各地各挑一个因子不为零的坐标，编号可以不同。每地保留这些坐标并除以所选分量，得到共享表。即使只有一块，$e_1 tensor e_2 tensor e_3$ 也说明对角格可以全零。]
#drill("13E",8,true)[用第 13C.8 节的随机符号消去两人，仍得 $A_n-1$ 的下界。上界用提示的进制，$h=ceil(sqrt(r)),d=h+5$，分组计数不变。若三向量的平均也在同一球面，三向量到平均点的距离平方之和等于三者平方和的总和减去平均点平方和的三倍，即为零，故三者相同。编码小于 $2^((h+2)(h+5))≤2^(r+9sqrt(r)+18)$。取 $t=max(q_n,3n)$，相对误差至多 $N^(3/2) 2^(-t)≤2^(-n)$。因 $3t≤9n q_n$，把 $c_n$ 改为 $9sqrt(n)+19+log_(2)(9n)$ 便保证 $3t M≤b_n$（$r_n>0$ 时）。仍有 $c_n/n→0$，同样夹出结论。]
#drill("13E",9,true)[投影时每段所跨边权之和至多为 $K$，对方向积分即得上界。取一种达到 $K$ 的分法，两侧顶点分别在 0 和 1 附近聚集，商便趋于 $K$。两条独立边的 $K=2$。每条边长都不超过半周长，若两条都达到半周长，其余点必须同时在线段内（否则组成的三角形半周长更大）。两条线段只能重合，与四点互异矛盾。]

#ans(14,[绝对值与乘积公式])
#drill(14,1,true)[分解 $18=2 dot 3^2$，$35=5 dot 7$。通常读数为 $18/35$，在 2、3、5、7 处依次为 $1/2,1/9,5,7$。因此
$ 18/35 dot 1/2 dot 1/9 dot 5 dot 7=1. $
正对数只来自 5 与 7 两处，高度为 $log_2 35$。若直接用既约分数的公式，取分母与分子绝对值中的较大者，也是 35。]

#drill(14,2,true)[分母是 $8=2^3,12=2^2 dot 3,6=2 dot 3$。只需为每个素数取最高次，故公分母为 24，分子依次是 $9,10,-4$。最大通常绝对值小于 1，第二项对数为零，$sizeop=log_2 24$。]

#drill(14,3,true)[由等比求和，
$ S_n=(4^n-1)/3, quad S_n+1/3=4^n/3. $
差的 2 进绝对值为 $2^(-2n)$，趋于零，所以极限是 $-1/3$。要严格小于 $2^(-8)$ 就要 $2n>8$。从第 5 项起符合要求。第 4 项只取到等号。]

#drill(14,4,true)[把差改写成 $x+(-y)$。取负不改变读数。两个读数不等，强三角不等式取等号，所以结果为 9。若都为 9，取 $x=y=1/9$，差的读数为零。取 $x=1/9,y=2/9$，差的读数又为 9。单靠原读数不能确定答案。]

#drill(14,5,true)[两项的 3 进绝对值是 $1/9,1/3$。和为 12，读数为 $1/3$，已经大过 $1/9$。提公因子只能保证共同含有一个 3。又因为 $3^(-k)$ 随 $k$ 减小而增大，次数的较小者对应读数的较大者。]

#drill(14,6,true)[把 $x$ 写成既约分数 $a/b$。次数条件保证 $a$ 是 72 的非零倍数，并排除了分母中的 2 和 3。10、9、8 各含因子 2 或 3，7 与 6 互素。因此分母最大只能是 7。故 $abs(x)_infinity>=72/7$，$72/7$ 能达到。直接取 10 得到的 $72/10$ 也是下界，却达不到。]

#drill(14,7,true)[从 $x=2$ 开始。若 $x^2-7$ 是 $m$ 的倍数，试 $x+m t$，其中 $t=0,1,2$。把平方减去 7 再除以 $m$，最后一项 $m t^2$ 已被 3 整除，只须让 $(x^2-7)/m+2x t$ 也被 3 整除。

依次取 $m=3,9,27$。第一次由 $-1+4t$ 取 $t=1$，得 5。第二次由 $2+10t$ 取 $t=1$，得 14。第三次由 $7+28t$ 取 $t=2$，得 68。检验 $68^2-7=81 times 57$。]

#drill(14,8,true)[若 $d_p (z,x)<=r$，把 $x$ 当作中间点，$d_p (z,y)<=max(d_p (z,x),d_p (x,y))<=r$。交换 $x,y$ 可得反向包含，所以两组点完全相同。]

#drill(14,9,true)[每处都把 $abs(x)_v$ 和 $abs(y)_v$ 分别放大到至少 1。两个放大后的数之积既不小于 1，也不小于 $abs(x y)_v$，因此它大于或等于 $max(1,abs(x y)_v)$。取以 2 为底的对数并相加即得结论。取 $x=2,y=1/2$，左边是 0，右边是 2。]

#drill(14,10,true)[假设 $a!=b$，令 $r=abs(a-b)_5>0$。分别取使两列距离小于 $r$ 的起始下标，以较大的一个为共同起点。此后两条距离 $abs(a-x_n)_5,abs(b-x_n)_5$ 都小于 $r$。强三角不等式推出 $r<r$，矛盾。对任何素数同理。第 14.6 节的例子中 $x_j^2$ 一面趋于 2，一面若有 $x_j->a$ 又趋于 $a^2$，故 $a^2=2$。]

#ans(15,[数域的迹与有理逼近])
#drill(15,1,true)[依次计算乘以 1 和乘以 $sqrt(3)$ 的结果。两列坐标并排得
$ M_x=mat(2,3;1,2). $
迹为 4，范数为 $4-3=1$。所以 $x^(-1)=2-sqrt(3)$。其矩阵为 $mat(2,-3;-1,2)$，与原矩阵相乘得到 $I_2$。一般有 $x^(-1)=x'/N(x)$。这里能直接把共轭当作倒数，是因为范数为 1。]

#drill(15,2,true)[乘开后常数项是 $2A-3B$，取迹得 $4A-6B$。若乘数为 $u+v sqrt(3)$，要使 $2u=3$ 和 $6v=-2$。故可取 $3/2-sqrt(3)/3$。第二问没有要求这两个系数为整数。]

#drill(15,3,true)[展开得到 $49+48-56sqrt(3)=97-56sqrt(3)$。所以 $1-delta^2=-96+56sqrt(3)$，两个系数都是偶数。乘到任意整数系数的 $x$ 上，域迹都是 4 的倍数。]

#drill(15,4,true)[取 $x=sqrt(3)$ 即有 $tr(x)=0$ 而 $x!=0$。写 $x=a+b sqrt(3)$，两个条件分别是 $2a=0$、$6b=0$，合在一起才迫使 $x=0$。]

#drill(15,5,true)[由 $A+G+R=Y$，有 $Z+G+R-Y=Z-A$。这个差的左上角是 $13-1/16-(12+xi)$，其中含非零的根号项，故不为零。必须把 $A-Z$ 放入新误差，才能恢复逐格相等。]

#drill(15,6,true)[对 $a=1,b=0$，要求 $12$ 整除 $2u$，即 $u$ 是 6 的倍数。对 $a=0,b=1$，要求 $12$ 整除 $6v$，即 $v$ 是 2 的倍数。反过来，设 $u=6r,v=2s$，一般式变为 $12(r a+s b)$，所以两条条件合在一起就足够了。这里先让一个系数为零，目的是排除两项相加恰好整除的干扰。]

#drill(15,7,true)[先统一分母，仍可用的误差为 $4/64-1/64-1/64=1/32$。要求 $20norm(E_1)_F<=1/32$ 即可。因此 $norm(E_1)_F<=1/640$ 足够。若实际放大倍数较小，可能还有更多余量。]

#drill(15,8,true)[第一种上界约为 $0.07180+0.01293=0.08473$，第二种约为 $0.00515+0.19299=0.19814$。若只凭这个保证选择，第一种较好。上界无法排除第二种的实际误差更小，因为两项可能抵消。]

#drill(15,9,true)[取 $d=1-xi!=0$。它和共轭的乘积是非零整数，故 $abs(d')>=1/abs(d)>1/epsilon$。由 $d'=1-xi'$ 得 $abs(d')<=1+abs(xi')$，移项即得。证明中只用了整数系数与 $d!=0$，故即使去掉迹的整除条件，这个下界仍成立。]

#ans(16,[插值与数域转移])
#drill(16,1,true)[两次的非对角元都进到 1。第一次右下角 $9/16$ 也进到 1，得到全 1 的表，秩仍为 1。第二次右下角 $4/9$ 舍到 0，行列式为 $-1$，秩从 1 升到 2。]

#drill(16,2,true)[按 $A,B,C$ 前面的系数分别列方程，$a+b+c=1$，$b+2c=2$，$b+4c=-3$。后两式相减得 $c=-5/2$，再得 $b=7,a=-7/2$。代回三式核对即可。]

#drill(16,3,true)[代入 $s=16$，$g=1/4$，$Q=2 dot 16 dot 256=8192$。权重减半，精度指数要加倍，变成 $16384$。这只是核算一个条件。]

#drill(16,4,true)[证书的上界必须对每个参数值都成立。$Psi(0)=I_2$，谱值为 1，这个公式不合格。换用 $Phi$ 即可，因为 $Phi(1)=Psi(1)$，且 $Phi$ 的每个取值都有秩 1。把这个固定例子逐次重复，总次数至多为 2，系数绝对值之和均为 1，给定参数 1 的对数是 0。取 $B(J)=2$ 就够了。]

#drill(16,5,true)[复数上的行列式为 3，秩为 2。计算余数时把非零的 3 变成了 0。若要套用第 16.8 节，仍需另找复数上的表示。]

#drill(16,6,true)[节省量为 $t/8$。求和损失为 $2log_2 (2^(t/16))=t/8$，差为零。单靠这一条上界只能得到 $P(Z)<=t w$，不足以推出严格小于。]

#drill(16,7,true)[两个乘积各有两项一次误差和一项二次误差。用 $r$ 表示每格最大的改动，则总变化至多为
$ 2(50r+r^2). $
令 $r=0.005$，上界为 $0.50005$，小于 $1/1.22$，所以仍然矛盾。令 $r=0.01$，上界为 $1.0002$，比 $1/1.22$ 大。两个区间有重叠，原估计无法排除。这并没有构造出满足条件的矩阵。]

#drill(16,8,true)[从 $k$ 次开始删，每格误差至多 $40/2^k$，故需 $2^k>=40000$，首次在 $k=16$ 成立。100 格的平方和再开方至多为单格上界的 10 倍，改为 $2^k>=400000$，首次在 $k=19$ 成立。]

#drill(16,9,true)[把 $W(1)$ 与 $W(-1)$ 相加，奇次项消失。因此
$ C=(W(1)+W(-1))/2-W(0). $
对任意非零同形表 $E$，在 $W(t)$ 上加 $(t^3-t)E$。在三个指定点的值都不变，一次项系数却由 $B$ 变成 $B-E$。这直接构造了无法区分的两个答案。]

#drill(16,10,true)[第三个数 $u$ 应满足 $2+3u=0$，取 $-2/3$。让二次插值式与原式在三点相同。两式之差为 $(x-1)(x-2)(x+2/3)$ 乘常表，一次项为零。用二次插值取一次项，得到
$ B=4/5 W(1)-1/8 W(2)-27/40 W(-2/3). $
也可依次代入 $1,x,x^2,x^3$，核对右侧分别为 $0,1,0,0$。]

#ans(17,[局部谱值与整体高度])
#drill(17,1,true)[由 $i^4=1$，任一处都有 $abs(i)_v=1$。通常大小是 3，在 3 上方是 $1/3$，其余有限处是 1。每一组上方的权重之和为 1，故总和是 $ln 3+ln(1/3)=0$。]

#drill(17,2,true)[同乘 105 得 $(14,20,0)$，除以公因数 2 得 $(7,10,0)$。无一质数能同时整除 7 和 10，故所有有限处长度都是 1，高度为 $ln sqrt(49+100)=ln sqrt(149)$。]

#drill(17,3,true)[无穷处读数为 $2 ln(3/2)$。在 2 上方，$abs(3/2)_v=2$，读数为 $2 ln 2$。在 3 上方，$abs(3/2)_v=1/3$，读数为 $-2 ln 3$。其余处读数为零。三组各自的权重和是 1，所以
$ h_F (T)=ln(3/2)+ln 2-ln 3=0. $
单格非零表的 $H$ 为零，每处都有 $italic("P")_v (T)=2 ln F_v (T)$，故每处偏差也为零。]

#drill(17,4,true)[张量积只有 $1 times 1$ 一个格子，读数为零。两地同时分块得到 $I_2$，两个标量块读数皆为零，尺度为 2，故读数为 $2 ln 2$。两个运算产生的坐标数也不同。]

#drill(17,5,true)[先算期望 $10/4+18/4=7$，再减 8，最后乘 $1/2$，得到 $-1/2$。权重 $1/2$ 乘在期望与 $H(T)$ 的差上。两种泛函的抽取概率分别为 $1/4$ 和 $3/4$。单个负贡献允许由别处的正贡献抵消。]

#drill(17,6,true)[先得 $EE D_v<=0.48$，再除以 2 得概率至多 0.24。若除以 $1/4$ 得 1.92，超过 1，因而只能使用概率本来就不超过 1 的事实。]

#drill(17,7,true)[若两处各有 $4%$ 的机会出现至少 1 的偏差，每处的期望就至少是 $0.04$，加权合计至少是 $0.04/2+0.04/2=0.04$。仅这两处就超过了 $0.03$，所以不可能。单看第一处，期望至多是 $0.03/(1/2)=0.06$，由马尔可夫不等式，偏差达到 1 的概率至多为 $6%$。]

#drill(17,8,true)[记新表为 $U$。无穷处的两个标量大小为 1 和 $sqrt(2)$，直和尺度是 2，得 $italic("P")_infinity (U)=2 ln(1+sqrt(2))$。在 2 上方，第二个大小变为 $1/sqrt(2)$，尺度为 1，所以 $italic("P")_v (U)=ln(1+1/2)=ln(3/2)$。别的有限处读出 $ln 2$。

秩仍为 2，所以 $H(U)=ln 2$。无穷处的系数长度为 $sqrt(3)$，各有限处都为 1。两组非零偏差分别是
$ ln 6-2 ln(1+sqrt(2)), quad ln 2-ln(3/2). $
每种量法在这张表上都相同。加权求和得 $ln(8/(1+sqrt(2))^2)$，小于高度给出的上界 $ln 3$。]

#drill(17,9,true)[整体数乘保持 $H$，在 $lambda ln F_v$ 与局部谱值中都加上 $lambda ln abs(c)_v$，相减时抵消。若只给第二行乘 $1/2$ 就得到 $I_2$。此时 2 上方的偏差为零，原先却为 $ln(8/5)$。]

#drill(17,10,true)[有限处所有 $abs(T_j U_k)_v$ 的最大值等于两张表最大值之积，取各自的最大格就能达到。无穷处的平方和为 $(sum_j abs(T_j)_v^2)(sum_k abs(U_k)_v^2)$。两类都有 $F_v (T tensor U)=F_v (T) F_v (U)$，取对数加权得到高度相加。再用 $H$ 和同一个局部泛函各自对张量积相加，代入偏差定义便得结论。]

#drill(17,11,true)[选绝对值最大的非零格子 $c=x_j$，令 $y=x/c$。则 $F_v (y)=1$ 且 $y_j=1$。映射 $t mapsto t y$ 保持长度，取第 $j$ 个坐标的投影不会增长度。两者把 1 送到 $y$ 再送回 1，故 $italic("P")_v (y)=0$。乘回 $c$ 后读数为 $lambda ln abs(c)_v=lambda ln F_v (x)$。]

#ans(18,[阿贝尔码与切割秩])
#drill(18,1,true)[行号为 0 和 1。列号为 $000,001,010,011,100,101,110,111$，每个都唯一决定第一张牌。故 $L=2,R=8,abs(C)=8$，秩为 $2 times 8/8=2$。]

#drill(18,2,true)[模 3 时 $a=2(1+2)=0$，$b=2(1-2)=1$。模 4 时 $2a$ 必须与 3 同余，偶数除以 4 不可能余 3，所以这对后两位根本不会出现。]

#drill(18,3,true)[第一步得 $L=6,R=6,abs(C)=12$，故有三块。添牌后变为 $12,6,24$，仍有三块。两次都只有 $s$ 需要核对。]

#drill(18,4,true)[按 0、1 排行列，得到
$ mat(1,1;0,1). $
行列式为 1，秩是 2。直接代公式会得 $2 times 2/3=4/3$，连整数都不是。两行的末列都有 1，首列却只有上一格为 1。按模 2 计算 $11-01+00=10$，偏偏 $10$ 没被保留，所以左下角无法补上。]

#drill(18,5,true)[不必。对任意码字 $u$，正整数倍 $u,2u,3u,...$ 都在码内，有限性迫使两项重复，在所有位置的符号群组成的乘积群里相减得 $k u=0$，其中 $k>0$。这一步相减只用到所有位置的符号群组成的乘积群的规则。回到码里，$k u$ 是 $k$ 个 $u$ 相加，加法封闭就保证了零串也在码内。若 $k>=2$，则 $(k-1)u=-u$ 也在码内。若 $k=1$，则 $u=0$。现可用加法得到任何差。]

#drill(18,6,true)[牌名按模 2 加减，系数可以另选实数域。表是 $I_2$，在两个域里秩均为 2。一般也一样，全 1 的非空块有秩 1，分开的块各留一行一列仍得到单位矩阵。]

#drill(18,7,true)[把末位减 1，便是总和为零的阿贝尔码。前四位任取，末位唯一，所以 $|C|=3^4$。左边两位可以任取，右边三位也能任取，故
$ L=3^2, quad R=3^3, quad r=3^2 dot 3^3/3^4=3. $
任何非空的两侧都可各留一位来补足总和。若一侧有 $j$ 位，秩就是 $3^j 3^(5-j)/3^4=3$。从 0 到 8 每段的台阶高度都是 $log 3$，谱值为 $8 log 3$。]

#drill(18,8,true)[长方形的两条对角线都长 5，所以谱值为 $10 log 3$。第二个图形虽然换了边长，两条对角线仍相交。把一对相对顶点和另一对相对顶点分到直线两边，会要求同一个交点同时在直线的两侧。因此数对角线的办法仍可用。两条长度分别是 $sqrt(3^2+3^2)=3sqrt(2)$ 和 $sqrt(4^2+3^2)=5$，答案为 $(3sqrt(2)+5)log 3$。

点依次记为 $A,B,C,D$。把 $C$ 移到 $(1,1)$，四点的 $x+y$ 依次是 0、4、2、3。用 $x+y=5/2$ 分开 $A,C$ 和 $B,D$，两条对角线都没切开，秩却为 9。

这回 $C$ 在三角形 $A B D$ 内，因为两坐标都为正且 $1/4+1/3<1$。一条直线无法只隔出 $C$。要使隔开任一外顶点时都恰好切开一段，试从 $C$ 分别连到三个外顶点。若分成两对，和 $C$ 异侧的恰有两点，正好切开两段。由第 18.7 节，谱值为 $(sqrt(2)+sqrt(10)+sqrt(5))log 3$。]

#drill(18,9,true)[按第 18.8 节续页的坐标，$D$ 读作 $-1$，$A,C$ 都是 0，$B$ 是 1。两段开区间各隔开一个顶点，积分为 $2 log 3$。重合处没有正长度的空隙。对角线 $A C$ 的影长为零，$B D$ 的影长为 2，结果相同。]

#drill(18,10,true)[两种输入有相同输出，当且仅当两者之差为 $(u,u)$ 且 $2u$ 是 $m$ 的倍数。在 $0<=u<m$ 中，奇数 $m$ 只许 0，偶数 $m$ 还许 $m/2$。每个已出现的输出都有相同的来源数，分别是 1 与 2。故 $R$ 分别为 $m^2,m^2/2$。又 $L=abs(C)=m^2$，秩就是 $R$。]

#drill(18,11,true)[取 $d in D$，令 $C=D-d$。两串 $u-d,v-d$ 之差可写为 $(u-v+d)-d$。括号内在 $D$ 中，故差在 $C$ 中。又 $C$ 含零串，所以是阿贝尔码，且 $D=C+d$。反过来，写三串为 $a+d,b+d,c+d$，则 $u-v+w=(a-b+c)+d in C+d$。]

#ans(19,[向量配置与最大权基])
#drill(19,1,true)[先取第 3 列 $e_1$，再取第 4 列 $e_1+e_2$，两列独立且得分为 15。第 1 列与第 3 列相同，两列无法同时入选。]

#drill(19,2,true)[第一串的 4 需跨过 2 和 3，结果为 $e_1 ∧ e_2 ∧ e_3 ∧ e_4$。第二串有两个 4，结果为零。两对互换，相当于四次相邻交换，符号不变，零也仍为零。后一问，4 要跨过三项，原式是 $-e_1 ∧ e_2 ∧ e_3 ∧ e_4$，交换两块后为正。两块各有 $r,s$ 项时要交换 $r s$ 次。]

#drill(19,3,true)[次序为 $2,5,1,3,4$。2 越过 1，5 越过 1、3、4，共有四个逆序对，故符号为正，格子里填 1。第一张纸有 $binom(5,2)=10$ 种，每张恰有一个搭档。全表秩为 10。两地点相距 2，故 $P_x=2 ln 10$。]

#drill(19,4,true)[总数为 4，恰好够。两轮都只选第 1、3 列，列相同，无法构成基。唯一一种分配也只填得零，整张表为零。]

#drill(19,5,true)[共用一次，最高分就是 $Z$，超过零的概率为 $1/2$。独立抽两次，两个都不超过零的概率为 $1/4$，故最高分超过零的概率为 $3/4$。相同地点共用一次投影十分关键。]

#drill(19,6,true)[门槛在 $[0,1/2),[1/2,1),[1,2)$ 内时，分别有 4、3、2 张超过它，故均值为 $(4/2+3/2+2)/6=11/12$。直接算 $((1/2)+1+2+2)/6$ 相同。]

#drill(19,7,true)[记指数化的第 $k$ 项为 $U_k=binom(8,k)2^k$。则 $U_(k+1)/U_k=2(8-k)/(k+1)$。在 $k<5$ 时大于 1，在 $k=5$ 时恰为 1，此后小于 1。故 $k=5,6$ 都最佳。]

#drill(19,8,true)[第一列和第三列仍只留 $m=max(ln 3,z)$，它仍不小于另外两个分数 $ln 2,z$。抽到 $z$ 后最高分为 $m+max(ln 2,z)$。取平均，
$ F=ln 4+ln 3=ln 12. $
只选一轮时，固定次数就固定了两列。每份合法的表只剩一格，读数为 0。原分数最高的一组是第一、二列，所以 $M_1=ln 3+ln 2=ln 6$。地点跨度为 1，定理允许的差为 $4 ln 2$。实际差 $ln 2$ 落在范围内。]

#drill(19,9,true)[任一合法次数都有 $sum_i k_i=n r$，所有候选总分同增 $n r c$，因此最大值也同增这么多。除以 $n$ 再取极限便得 $r c$。也可以直接用期望公式，每次抽签后每组基都选足 $r$ 列，增加 $r c$。先取最大再取平均，增量仍是 $r c$。]

#drill(19,10,true)[固定 $k$ 后，谱值为 $d ln binom(n,k)$。把得分也除以 $d$，就回到单位距离、分数为 $a/d,b/d$ 的题。第 19.7 节的估计乘回 $d$，得到
$ 0<=d ln(e^(a/d)+e^(b/d))-M_n/n \
<=d (ln(n+1))/n. $
所以极限为 $d ln(e^(a/d)+e^(b/d))$。若 $d=0$，两列放在同一处，非零表的谱值为 0。每轮只挑分数高的那列，极限为 $max(a,b)$。]

#drill(19,11,true)[抽到 $z$ 时三个分数为 $-z,c,z$。由于 $c>=0$，两端至多有一项严格超过 $c$。因此最高分恰为
$ c+max(0,z-c)+max(0,-z-c). $
把均匀变量 $U$ 换成 $1-U$ 可知 $-Z$ 与 $Z$ 同分布。按第 19.8 节计算，两项额外收入的期望各为 $ln(1+e^(-c))$。相加即可。]

#ans(20,[三角形上的渐近构造])
#drill(20,1,true)[公差 2 的首项从第 9 号开始，故第 10 号是 $(1,3,5)$。公差 3 的首项从第 14 号开始，第 14、16 号分别是 $(0,3,6),(2,5,8)$。四份只需十六行，按顺序删第 16 号。]

#drill(20,2,true)[清单为 $(00)_3,(01)_3,(10)_3,(11)_3$，即 $0,1,3,4$。共有 $9 times 4=36$ 行。$2^5<=36<2^6$，可截取五份。]

#drill(20,3,true)[数字只能是 0、1、2，平方只能是 0、1、4。要用三个平方凑成 6，只能取 $4+1+1$。把 2 放在三个位置，分别得到
$ (2,1,1), quad (1,2,1), quad (1,1,2). $
对应整数是 $2 times 36+6+1=79$、$36+12+1=49$ 和 $36+6+2=44$。按大小排成 $44,49,79$，相邻差分别为 5、30，不构成等差数列。]

#drill(20,4,true)[取 $(i,j,k)=(0,0,4)$，三个读数分别为 0、4、2，全在清单上，可是前后两段的差不相等。记录 $(0,0,0)$ 也通过，且第一个人看到的都是 $(0,0)$。他无法给这两行编两个不同的号码。若只凭这两张牌删掉坏行，好行也会被删掉。]

#drill(20,5,true)[可以取 $13,22,31$，它们的间隔都是 9。再限数字和为 5，可改取 $14,23,32$，间隔仍为 9。没有进位能把问题化到坐标上，坐标本身还可能容许等差。]

#drill(20,6,true)[中点的平方和较小，这一结论仍对等半径的两端成立。可现在较小也合格。在原圆内取 $(0,1),(1,1),(2,1)$。三者的平方和是 $1,2,5$，都小于 10，第二点恰为另两点的中点。若还想让两端等长，可取 $(0,2),(1,1),(2,0)$，平方和为 $4,2,4$。]

#drill(20,7,true)[只有三个数，两个间隔 2 和 1 不等，故清单合格。公差为 $a$ 时首项可取 $0$ 到 $10-2a$，分别有 9、5、3 行，共 17 行。三人各自算出首项与公差，先去掉不在上述范围内的牌，再统一删掉 $(i,a)=(2,4)$，便只留十六行。]

#drill(20,8,true)[写 $n=41h+b$，其中 $0<=b<=40$。总费用为
$ 81h+2b=2n-h. $
平均费用小于 1.98，等价于 $h/n>1/50$，即 $9h>b$。只要 $h>=5$，就有 $9h>=45>40$。因此 $n>=205$ 一定够。还可以找更早的起点吗？$n=204$ 时有 $h=4,b=40$，条件不成立，所以 205 正是最早的统一起点。]

#drill(20,9,true)[每位的和最大为 $2r-2$，比 $2r-1$ 小，仍不进位。若 $r=3$ 改用四进制，$(000)_4+(010)_4=2(002)_4$，个位的两边却分别是 0 和 4。这个例子只说明逐位比较的理由失效，三个数并非来自同一堆。再看六进制的三串，恰是 0、1、2、3 的排列，平方和都为 14。换成十进制是 231、336、441，两个间隔同为 105。这一次，连同一堆里都出现了三项等差数列。]

#drill(20,10,true)[每一条通过检查的记录必为 $(i,i+a,i+2a)$，其中 $a in L$。对固定的 $a$，首项取 $0$ 到 $N-1-2a$，恰有 $N-2a$ 种，全部都通过。按公差相加便得公式。三人各自从两项恢复 $i,a$。按公差升序，给出编号 $i+sum_(b in L,b<a)(N-2b)$。不同记录的编号互异，三人算出的编号相同。]

#drill(20,11,true)[清单在 $0$ 到 $M-1$ 中，故左端非负。由 $r^3+1<=2r^3$ 得 $log abs(L)>=r log r-1-3log r$。用 $log M=r(1+log r)$ 减去这个下界再相除，得到所需右端，它趋于零。故产出 $floor(log M+log abs(L))$ 除以 $log M$ 趋于 2，费用 $3log(3M)$ 除以 $log M$ 趋于 3，平均趋于 $3/2$。]

#drill(20,12,true)[记 $s=(a+b+c)/2$。隔开 $A,B,C$ 的三式分别乘 $s-b,s-c,s-a$。三角不等式保证它们非负，和为 $s$，每条边的系数恰是边长，故费用至少为 $n s$。清单照旧，三边合计 $(a+b+c)log N$，单位费用趋于 $s$。任给 $epsilon>0$，先取每份至多 $s+epsilon/2$ 的一批，批量 $k$。余下不足 $k$ 份沿 $A B,B C$ 各放一根二值线，总费用增加至多 $k(a+b)$。令 $n>2k(a+b)/epsilon$，平均费用便低于 $s+epsilon$。]

#ans(21,[等比数列中的完全幂])

#drill(21,1,true)[$N_(4)(3)=40=2^3⋅5$，因 5 只出现一次，排除一切完全幂。$N_(5)(3)=121=11^2$，11 出现两次，只能排除 $q>=3$。]

#drill(21,2,true)[$7^4-1=2400=2^5⋅3⋅5^2$，故 $E=15$，不整除 $6$。$N_(4)(7)=400$ 中的 5 只出现两次，不符合第 21.3 节的假设。]

#drill(21,3,true)[甲错。$2^4⋅3^5$ 中的指数 5 既非偶数又非 3 的倍数。乙对。所有次数都被 4 整除，就可以把每个次数除以 4，再把所得整数取四次方还原。四次方一定是平方。]

#drill(21,4,true)[正向成立，因为正的素因子不超过原数。反向不成立，30 的最小素因子只有 2。若 $n<30$，仍有 $n=29$ 要另行排除。]

#drill(21,5,true)[代入 $n=14$ 得 $0.042<0.189/ln x$，所以 $ln x<4.5$，于是 $x<e^4.5<91$。]

#drill(21,6,true)[从 $2<3$ 和 $2<4$ 推不出 $4<3$。要用已知的上界约束 $H$，应把不等式左边换成下界。由 $ln |C|>H-0.0002$，可换成 $H-0.0002$，因为该项的系数为正。]

#drill(21,7,true)[每个 $x^i-1$ 都被 $x-1$ 整除，故 $N_(n)(x)-n$ 也被它整除，公因数相同。被选中的 $p$ 整除 $x-1$，却不整除 $N_(n)(x)$，否则总次数至少是 3。若 $p∣n$，由前一结论又有 $p∣N_(n)(x)$，矛盾。]

#drill(21,8,true)[积分得下界 $L=2 sum_(j=0)^11 t^(2j+1)/(2j+1)$。余项是 $2u^24/(1-u^2)$ 的积分，小于 $2t^25/(25(1-t^2))$。代入得 $0.69314718<ln 2<0.69314719$，$1.09861228<ln 3<1.09861230$。分别计算 $0.32257 ln 3-0.235 ln 2$ 和 $0.64514 ln 2-0.235 ln 3$，正项用下界，负项用上界，即得表中结果。]

#ans(22,[从 Beal 猜想到费马大定理])

#drill(22,1,true)[第一个数不符合，因为 2 只出现了三次。第二个数符合，素数 3 是允许的例外。第三个数也符合，因 $16^3=2^12$。]

#drill(22,2,true)[将 $S$ 的元素加倍依次得到 $2,32,64,128,162$。其中 32 和 64 在 $V$ 里，对应 $(16,16)$ 和 $(32,32)$，都不互素。]

#drill(22,3,true)[相同指数 $n$ 时，同除底数相当于各项都除以 $p^n$，等式保持。不同指数时不保证如此，例如 $2^3+2^3=2^4$ 的底数若都除以 2，就会得到错误的 $1+1=1$。]

#drill(22,4,true)[$ln |C|<=H$，代入会把左边增大，原不等号未必保持。改用 $H-ln 4$ 作下界，上界变成 $(0.2182+0.05112 ln 4)/(0.17311-1/6)$，约为 $44.86$，超过 $57 ln 2$。这条估计已不足以得出原结论。]

#drill(22,5,true)[$v-u=3^(6)(9-1)=18^3$。因 $18^3$ 中的 2 恰好出现三次，它不可能写成指数至少为 4 的幂。因此 $3^6+18^3=3^8$ 的两个加数不能同时从 $S$ 选出。改用 $v-u$ 就能找到它。]

#drill(22,6,true)[可取 $d=3,4,5,7$，底数依次为 $z^4,z^4,z^5,z^11$。正整数和它的正整数次幂有同样的素因子，因此互素条件得以保留。]

#drill(22,7,true)[设 $r^3=a/q$ 为最简分数，$q>0$。则 $s^5=(q-a)/q$ 也最简。最简分数的幂仍最简，故分母 $q$ 同时是立方和五次幂，每个素因子的次数都被 3 和 5 整除，也就被 15 整除。移项后得到三个两两互素的正整数幂，其中 $q$ 可作十五次幂。这与比尔猜想的结论矛盾。]

#drill(22,8,true)[由 $(u+v)(u-v)=1$ 得 $u-v=1/t$。故 $u=(t+1/t)/2$，$v=(t-1/t)/2$。二者都为正，且不同的 $t$ 给出不同的和，所以有无穷多组解。]

#ans(23,[连续的强幂数])
#drill(23,1,true)[$72=3^2 dot 2^3$，$108=2^2 dot 3^3$，$200=5^2 dot 2^3$。第二个的 $s=3$ 最大。]
#drill(23,2,true)[$1023=3 dot 11 dot 31$，故 $Q=1023$。三个奇素数都只出现一次，因而都合要求。]
#drill(23,3,true)[$Q(10)=10$，$Q(12)=3$，合并后 2 的指数为 3，故 $Q(120)=15$。还可取 2 与 18，乘积 36 是平方。]
#drill(23,4,true)[不能。$8^2-1=63=3^2 dot 7$，而 $p-1=2$。只知道可整除，无法排除再多一个因子。]
#drill(23,5,true)[因 $s$ 为奇数且 $s^3<=100$，只有 $s=1,3$。得 $1,9,25,49,81$ 和 27。只有 $25,27$ 相差 2，第三项 23 是素数。]
#drill(23,6,true)[每个素数至多贡献 $(L/t) 2t ln a=2L ln a$。若 $L>=1$，同样相加得到 $M_a (X)>0.0595(L+1)-4.92$，已随 $X$ 趋于无穷。]
#drill(23,7,true)[可整除迫使 $e ∣ m$。设 $m=e k$，则 $a^m-1$ 等于 $a^e-1$ 乘一个模 $p$ 余 $k$ 的几何和。第一因子已有一个 $p$，故总指数为 1 恰好要求第一因子只有一个 $p$，且 $p$ 不整除 $k$。]
#drill(23,8,true)[$N$ 与 $N-D$ 互素，所以对任意 $p ∣ g$，两者中至少有一个不含 $p$。乘回 $g$ 后该项为强幂数，故 $v_p (g)>=2$。反过来，约分后只出现一次的素因子必整除 $g$。两端的公因子整除 2，若两端皆偶，则 $N,D$ 皆奇，两端相差 $2D$，其中恰一个被 4 整除。故 2 不会重复，中项又与两端互素。于是 $U$ 整除 $g$ 的不同素因子的积，该积至多为 $sqrt(g)$。]

#ans(24,[abc 猜想与位置的代价])
#drill(24,1,true)[$80=2^4 dot 5$，$81=3^4$。故 $r=30$、$Q=5$。因 $81^4=43046721>30^5=24300000$，这一组是例外。]
#drill(24,2,true)[$f(1)approx 0.004988$，$f(2)approx 0.002498$，$f(1.01)approx 0.004939$。故 $e approx 0.003743$，$d approx 0.000049$。若按 $ell=0.01$ 付费，已超过 $e$。]
#drill(24,3,true)[不行。$K_epsilon$ 也随 $epsilon$ 改变。若沿某列趋于零的 $epsilon$ 可统一取常数 $K$，对每个固定三元组取极限便得 $c<=K r(a b c)$，与第 24.2 节矛盾。]
#drill(24,4,true)[只有 $M$ 能读到每个因子的组号。其余三点没有这份记录，无法仅凭各自的下标照搬 $M$ 的筛选并写出 $k$。若四点已有记录，直和代价也得计入。]
#drill(24,5,true)[可取 $epsilon=1/6$。得 $z^(n-7/2)<K_(1/6)$。因为 $n-7/2>=1/2$ 且 $z>=2$，先后限制了 $z,n$，又 $x,y<z$。]
#drill(24,6,true)[$k=1,2,3,5$ 对应 $C U U U,U C U U,U U C U,U U U C$，恰为 $X_4$。每个 $j$ 分两组，共 10 组。]
#drill(24,7,true)[若 $j'>=j+L$，相应高度比严格大于 $2^(j'-j-1)>=Lambda$。所以从 $j_0$ 起，按模 $L$ 的余数分组，每组至多 $M-1$ 个。再加前面的至多 $j_0$ 个即得。]
#drill(24,8,true)[超过新门槛有 $c<=r^(1+epsilon/2)$，这里 $r=r(a b c)$。故 $c/r^(1+epsilon)<=c^(-epsilon/(2+epsilon))<2^(-epsilon)$。取两道门槛的最大值并向上取整，枚举到此为止。若 $epsilon=u/v$，取比值的 $v$ 次幂，比较 $c^v/r^(u+v)$，交叉相乘即可。]

#ans(25,[三角形与 p 进对数])
#drill(25,1,true)[$v_(5)(10)=1$，第 $k$ 项赋值仍为 $k-v_(5)(k)$，$k≥3$ 时至少是 3。前两项给出 $10-100/2=-40≡85$（模 $125$）。]
#drill(25,2,true)[斜边各长 $sqrt(1/4+9/64)=5/8$，半周长为 $9/8$，故 $γ=1/8$。折线长 $5/4$，比底边多 $1/4=2γ$。]
#drill(25,3,true)[第三个是前两个的和，满足非零多项式 $Z-X-Y=0$。只取两个未知数，三格依次换成 $X,Y,X+Y$。]
#drill(25,4,true)[未减前 $p$ 给出 $(1,1,2)$，各减 $4/3$ 得 $(-1/3,-1/3,2/3)$。虽然和为零，却破坏了原来的零列。应依次减去 $1,1,2$。]
#drill(25,5,true)[$n log_(2)(1+3ε)≤3/(n ln 2)$。再看 $n b/(b+q)$，三个选项依次为 $n/2,n/(1+n),n/(1+n^2)$。从第二个选项起，$n δ$ 有界且 $δ→0$，故选 $n^2$。]
#drill(25,6,true)[$γ/U^(-40)→1$，若 $t=U^41$，则 $(t γ)/(2U)→1/2$，未必超过 $C$。指数取 $42$ 时，这个比值趋于无穷。]
#drill(25,7,true)[若像为零，则 $x=(sum_v x_v)d/N$，所以 $x$ 是 $d$ 的倍数。反之由 $sum_v d_v=N$，$d$ 的像为零。前 $g-1$ 个坐标向量的线性组合末位为零，而 $d_g>0$，故这样的组合若在核中就只能为零。其像线性无关，个数等于超平面维数，足够。]
#drill(25,8,true)[取 $a=1,b=0$，得到上三角矩阵，对角元全为 1。行列式多项式不恒为零，故原矩阵可逆。取 $a=b=1$ 时前两行相同，行列式的一个零点不能用来判断它是否恒为零。]

#ans(26,[从指数函数到代数独立性])
#drill(26,1,true)[取 $1,i π$ 为有理基，秩为 $2$。函数值依次为 $e,e^2,-1,-1$。生成的域是 $QQ(i π,e)$。这里没有另添 $i$，不能从乘积 $i π$ 直接拆出两个因子。]
#drill(26,2,true)[终点是 $-1$，积分为 $3π i$。与上半圆的积分相差 $2π i$，逆时针多绕一圈。]
#drill(26,3,true)[前三个有理线性无关，因为 $a X+b Y+c X Y$ 只能在系数全为零时恒等于零。第四个是前两个的和，故最多选三个。全部数在 $QQ(x,y)$ 中，超越次数为二，最多选两个代数无关的数。]
#drill(26,4,true)[第一组的阶分别为 $0,10$，平均 $5$。第二组都是 $0$。二者张成同一空间，但第二组把消失的方向藏在了两项之差里。适合滤过的基要求每一层都由其中一部分基向量张成。]
#drill(26,5,true)[设 $f(x)=(ln x)/x$。在 $x>e$ 时，$f'(x)=(1-ln x)/x^2<0$，所以 $1/e>(ln π)/π$。乘以 $e π$ 后取指数，得 $e^π>π^e$。这一步无须采用任何研究稿的结论。]
#drill(26,6,true)[需要 $5d-75>4d$，即 $d>75$。取 $d=75$ 时两个界可以相等，从 $76$ 起才矛盾。]
#drill(26,7,true)[取 $i π,ln 2,ln 3$。有理关系先比较虚部，再清分母取指数，得 $2^a 3^b=1$，素因数分解迫使 $a=b=0$。三个终点为 $-1,2,3$，故添入 $i$ 后 $QQ(i,π,ln 2,ln 3)$ 的超越次数至少为三。由第 26.3 节即得结论。]
#drill(26,8,true)[记 $S=e+π,R=e π$，则 $e,π$ 都是 $X^2-S X+R$ 的根。在 $QQ(S,R)$ 中添入这两个根不增加超越次数，所得域却是 $QQ(e,π)$，按第 26.4 节超越次数为二。故 $S,R$ 代数无关。]

#ans(27,[奇数点的 ζ 值与多重求和])
#drill(27,1,true)[要 $M(M+1)>10^6$。$999 dot 1000$ 不够，$1000 dot 1001$ 足够。这里求的是用这条估计保证精度所需的最小项数。]
#drill(27,2,true)[$(2,2,2,2)$ 和 $(2,3,3),(3,2,3),(3,3,2)$。$d_8=d_6+d_5=2+2=4$。]
#drill(27,3,true)[当 $m<n$ 时，$1/(m^2 n^3)$ 与 $1/(m^3 n^2)$ 的比是 $m/n<1$。把第二项也换成第一项，结果偏小。]
#drill(27,4,true)[取 $1,sqrt(2)$。非平凡有理线性关系会推出 $sqrt(2)$ 有理，然而第二个数满足 $Y^2-2=0$。即便是一次项与常数项之外的简单关系，线性检验也未必查得出来。]
#drill(27,5,true)[全异时有六种排列。恰有两个相同，先选哪个编号单独出现，有三种选择，再分相同的两个较小或较大。故和为 $6ζ(3,3,3)+3ζ(6,3)+3ζ(3,6)+ζ(9)$。]
#drill(27,6,true)[去掉前 $r-1$ 个编号的次序限制，得到上界 $(sum_(m<n) 1/m)^(r-1)/n^2$。在第 $j$ 组，内和至多为 $j+1$，因为从 1 起的每个二进分组之和至多为 1。该组有 $2^j$ 项，贡献至多 $(j+1)^(r-1)/2^j$。相邻上界的比趋向 $1/2$，从某组起小于 $3/4$，可与等比级数比较。]
#drill(27,7,true)[能。若 $f(x)=0$，先得 $f(x+1)=0$。将假设用于有理系数多项式 $f(X+1)$，又得 $f(x+2)=0$。反复平移得到无限多个不同的根。]

#ans(28,[量子计算中的稳定子秩])
#drill(28,1,true)[$Y=mat(0,-i;i,0)$，特征值 $±1$ 对应 $(e_0±i e_1)/sqrt(2)$。内积为 $(1∓i e^(i π/4))/2$，模平方为 $(2±sqrt(2))/4$。]
#drill(28,2,true)[$y=sqrt(0.6864)≈0.8285$，$W≈2.777$，故 $log_2 r≥22-W/3.12>21$。]
#drill(28,3,true)[展平第一位后有两个独立的行，给出下界 2，原式给出上界 2。$Z tensor Z tensor I$ 与 $I tensor Z tensor Z$ 要求三位相同，$X tensor X tensor X$ 要求两个系数相等。这三个变换可交换，公共固定空间为一维。]
#drill(28,4,true)[记单位方向向量为 $u$，单位目标为 $z$。只能选模为 1 的系数，调节相位使内积为非负实数，最小距离平方变为 $2-2abs(⟨u,z⟩)$。它与原式相差 $(1-abs(⟨u,z⟩))^2$。]
#drill(28,5,true)[四点上多付 $2W log_2 r$，分开算付 $2(1+x) log_2 r$。这里 $W>1+x$，故 $r>1$ 时先在各自的三角形上估计更好。]
#drill(28,6,true)[令 $d=1-a^2-b$。比较推出谱值比的上确界至少为 $d$。当 $d>0$ 时，$sup_H H(M)≥4q+2h+W log_2 d$，故 $log_2 r≥((1-x)h+W(log_2 d)/2)/(1+x)$。当 $d≤0$，这一步不能给出有限的对数下界。]
#drill(28,7,true)[两项稳定子态相乘仍为稳定子态。把各自的固定矩阵在另一组比特上补单位矩阵，公共固定空间正是原来两条直线的张量积。把两个最短的和相乘展开就得上界。所得不等式方向与所需的下界相反。]

#ans(29,[黎曼 ζ 函数与欧拉乘积])
#drill(29,1,true)[令 $q=-1/3$。错位相减，得 $S_k=(1-q^(k+1))/(1-q)$。极限为 $3/4$，差的模为
$ 3/4 dot (1/3)^(k+1)=1/(4 dot 3^k). $
要使 $3^k>25$，最小可取 $k=3$。这时一共加了四项。]
#drill(29,2,true)[分子分母同乘 $1-2i$。分子变成 $1-7i$，分母变成 5。商的模为 $sqrt(50)/5=sqrt(2)$，正好是 $sqrt(10)/sqrt(5)$。乘 $i$ 是逆时针转直角，坐标由 $(1/5,-7/5)$ 变成 $(7/5,1/5)$。]
#drill(29,3,true)[表里的九项有两种加法。逐格取平方倒数是一种，先把两个短括号算完再相乘更快。
$ (1+1/4+1/16)(1+1/9+1/81) \
=21/16 dot 91/81=637/432. $
把两个括号都加到无穷，$E_3 (2)=(4/3)(9/8)=3/2$。所以差 $11/432$。这里少算的第一项来自 $2^3=8$，尽管表中已经有 36。]
#drill(29,4,true)[每翻一倍，乘一次 $-i/4$。公比的模为 $1/4$，能用等比级数公式。分子分母同乘分母的共轭，便得到
$ 1/(1+i/4)=(1-i/4)/(1+1/16)=(16-4i)/17. $
实部为 $16/17$，虚部为 $-4/17$。模为 $sqrt(16^2+4^2)/17=4/sqrt(17)$，也等于 $|1+i/4|$ 的倒数。]

#drill(29,5,true)[设 $S_n -> S$。因 $a_n=S_n-S_(n-1)$，有 $a_n -> S-S=0$。反过来，$1/n ->0$，而从 $2^j+1$ 加到 $2^(j+1)$ 至少得到 $1/2$。这样的整组任意多，调和级数发散。]
#drill(29,6,true)[单凭上界只能得到通项趋于零。取 $a_n=1/n$ 或 $a_n=1/n^2$，两者同时满足两个界，第一列的级数发散，第二列的级数收敛。要证发散，可找一个发散的非负项级数，从某一项起逐项不超过 $a_n$。把不等式逐项相加，便知道原级数的部分和也没有上界。]
#drill(29,7,true)[每个比值各自比 1 小，仍可能无限靠近 1。取 $a_n=1/n$，若能压在一个收敛的等比级数下，就与发散相矛盾。加上从某个 $N$ 起所有比值都不超过同一个 $r<1$，便得 $a_(N+j)<=a_N r^j$。]
#drill(29,8,true)[$E_3 (2)=3/2$。前三项的和是 $1+1/4+1/9=49/36$，较小。$E_(3)(2)$ 的展开还包括 $1/4^2$、$1/6^2$ 等正项，分别来自 $2^2$ 和 $2 dot 3$。一般复数没有这种大小次序，添一根箭头也可能缩短总箭头。]

#drill(29,9,true)[看见指数和阶乘，先相除。第一题的分母消去 $2^n$ 后只剩下 2，第二题的分母用 $(n+1)!=(n+1)n!$ 化简。于是
$ ((n+1)^2)/(2^(n+1)) dot 2^n/n^2=(1+1/n)^2/2 ->1/2, $
$ 2^(n+1)/((n+1)!) dot (n!)/2^n=2/(n+1) ->0. $
两个极限都小于 1，因而后面的项能分别压在等比级数下面，故都收敛。]
#drill(29,10,true)[相邻项之比为 $n/(n+1)$ 乘 $sqrt((ln n)/(ln(n+1)))$，极限仍为 1。对应函数连续、正、递减，取 $u=ln x$，面积变成
$ integral_(ln 2)^(ln b) 1/sqrt(u) dif u. $
还有更短的做法。从 $n>=3$ 起，$sqrt(ln n)<=ln n$，原项不小于 $1/(n ln n)$，故发散。若继续算积分，也可以从 $u=1$ 起用 $1/sqrt(u)>=1/u$，所以面积至少按 $ln(ln b)$ 增长，级数发散。不必算出准确面积。]
#drill(29,11,true)[只看长度。从 $N+1$ 加到 $M$，沿用第 29.10 节的拆分，
$ sum_(n=N+1)^M 1/n^2<=1/N-1/M. $
让 $M$ 趋于无穷，误差的模至多为 $1/N$。取 $N=500$ 就够了。$E_(500)$ 已经收进前 500 个正整数，还收进了一些更大的数。遗漏项的长度总和仍不超过 $1/500$。这里估计的是长度的总和，不能断言多加几根箭头后实际误差一定更小。]

#drill(29,12,true)[函数 $x^(-sigma)$ 在 $x>=1$ 上连续、正、递减。第 $n$ 项的长方形放到左边，得
$ sum_(n=N+1)^M n^(-sigma)<=integral_N^M x^(-sigma) dif x. $
放到右边则不小于从 $N+1$ 到 $M+1$ 的积分。代入题给公式，让 $M$ 增大，尾和在 $(N+1)^(1-sigma)/(sigma-1)$ 与 $N^(1-sigma)/(sigma-1)$ 之间。]
#drill(29,13,true)[从 $j=1$ 起，看 $2^j<n<=2^(j+1)$ 的 $2^j$ 项。取 $n=2^j$ 和 $n=2^(j+1)$ 分别估计每一项的上、下界，再乘以组内项数 $2^j$。组和 $B_j$ 满足
$ 1/(2((j+1)ln 2)^a)<=B_j<=1/((j ln 2)^a). $
左端的 $1/2$ 来自 $2^j/2^(j+1)$。去掉与 $j$ 无关的常数，两边的级数都归结为第 29.3 节的幂倒数和。$a>1$ 时上界可求和，$0<a<=1$ 时下界发散。首项 $n=2$ 单独拿出即可。于是一次对数不够，二次够用。]
#drill(29,14,true)[取 $x=p^(-sigma)$。三角不等式给出
$ |1-p^(-s)|<=1+x=(1-x^2)/(1-x). $
把两边取倒数，得到 $1/|1-p^(-s)|>=(1-p^(-sigma))/(1-p^(-2sigma))$。分子对应 $E_(N)(sigma)$ 中的因子的倒数，分母对应 $E_(N)(2sigma)$ 中的因子的倒数。对所有 $p<=N$ 相乘，得 $|E_N (s)|>=E_N (2sigma)/E_N (sigma)$。分母趋向正数，可取极限。新下界是第 29.9 节下界的 $zeta(2sigma)$ 倍，后者严格大于 1。]

#ans(30,[解析延拓与临界带])
#drill(30,1,true)[令 $w=z+1$，则 $1-z=2-w$。提出 2，剩下的分式可以按等比级数展开。
$ 1/(1-z)=1/2 sum_(k=0)^infinity ((z+1)/2)^k, quad |z+1|<2. $
当 $z=-2$，公比为 $-1/2$，和为 $1/3$。当 $z=-3$，公比为 $-1$，部分和在 $1/2$ 与 0 之间来回跳。此时分式的值仍是 $1/4$，只能换一条公式去算。]
#drill(30,2,true)[把分母写作 $(1-a)-(z-a)$，得到
$ 1/(1-z)=1/(1-a) sum_(k=0)^infinity ((z-a)/(1-a))^k. $
半径为 $|1-a|=sqrt(5)/2$。目标 $-1$ 到 $i/2$ 的距离也是 $sqrt(5)/2$，恰在圆周上。公比的模为 1，各项不趋于零。]
#drill(30,3,true)[配对后至多 $sqrt(2)/101^2<0.00014$。先取模会得到 $1/101+1/102>0.019$。后者抹掉了两根箭头长度和角度都接近的条件。]
#drill(30,4,true)[取共轭得 $2/5+7i$。代入 $1-rho$ 得 $3/5+7i$，再取共轭得 $3/5-7i$。下一章需要实部大于 $1/2$、虚部为正，所以取 $3/5+7i$。]

#drill(30,5,true)[取 $z=2$，部分和为 $2^(k+1)-1$，趋于无穷。正确说法是，盘内的和函数有一个延拓 $1/(1-z)$，这个延拓在 2 处的值为 $-1$。延拓要求新旧函数在原区域相等，没有要求原级数在新区域收敛。]
#drill(30,6,true)[取 $z$ 和 $z^2$，在 0 相等，在 2 不同。再取两只互不相接的开盘，一函数恒为零，另一函数在第一盘为零、第二盘为 1。常数在每一点都能展开，所以两者都解析。相等的区域够大，也还要考虑连通性。]
#drill(30,7,true)[固定误差后，逐点要求是“每个 $s$ 对应某个 $N$”，一致要求是“存在一个 $N$ 适用于每个 $s$”。不能仅凭前句交换次序。例如盘 $|s|<=1$ 上，让误差在 $s=1/n$ 为 1、其余点为零。每点至多碰到一次，每一步却都有误差为 1 的点。这里只举一般函数的反例。]
#drill(30,8,true)[两函数的指数为 $2,-1$。乘积指数为 1，商指数为 $-3$，分别是一阶零点和三阶极点。$s=0$ 处 $Lambda(1-s)$ 的指数为 $-1$，$Gamma(s/2)$ 也给出 $-1$，$pi^(-s/2)$ 给出 0。因此 $zeta$ 给出 0，解析且非零。]

#drill(30,9,true)[前两项之和是严格下界，$eta(1/2)>1-1/sqrt(2)$。除以负数 $1-sqrt(2)$，不等号反向，得到
$ zeta(1/2)<(1-1/sqrt(2))/(1-sqrt(2))=-1/sqrt(2). $
若取偶数 $N$ 项，真实的交错级数和夹在第 $N$ 和第 $N+1$ 个部分和之间，误差至多 $1/sqrt(N+1)$。再除以 $sqrt(2)-1$，误差上界变为
$ (sqrt(2)+1)/sqrt(N+1). $
取 $N=600$ 即可，因为 $100(3+2sqrt(2))<600$。]
#drill(30,10,true)[有 $2^(1-a)=e^(-4 pi i)=1$，分母为零。第 30.6 节说明 $1-3^(1-a)!=0$。在那一节的交叉相乘等式中代入 $a$，得 $0=eta(a)(1-3^(1-a))$，所以 $eta(a)=0$。根据第 30.9 节，$a$ 在右边界上却不同于 1，故 $zeta(a)!=0$。单看商式的 $0/0$ 得不到最后这个结论。]
#drill(30,11,true)[要有 $-1<a<1$。新盘在实轴上截出开区间 $(2a-1,1)$。要容下目标，需 $2a-1<-5/2$，即 $a<-3/4$。因此恰为 $-1<a<-3/4$。等号会把目标推到圆周上。]
#drill(30,12,true)[盘内 $sigma>=1$ 且 $|s|<=sqrt(5)+1<4$。留下 $N>=1$ 对以后，余下各对起点是 $2N+1,2N+3,dots$，每对的模至多 $(sqrt(5)+1)/m^2$，其中 $m$ 是该对的起点。把偶数起点也算进去，由第 29.10 节得上界 $(sqrt(5)+1)/(2N)$。取 $N=50$，得到严格小于 $4/100=0.04$ 的估计。]

#drill(30,13,true)[若 $2^(1-s)=1$，平方得 $4^(1-s)=1$。所以换成 4 时，原来分母为零的点仍使新分母为零。换成 5，非实的共同缺口会导致 2 和 5 各有一个正整数次幂相等，矛盾。
记 $u_j=j^(-s)$。每组由 $a=5j+1$ 起，系数为 $1,1,1,1,-4$。可把组和写成
$ sum_(h=1)^4 h(u_(a+h-1)-u_(a+h)). $
各对估计相加至多 $10|s|a^(-1-sigma)$。在右半平面内每个闭盘上一致可求和，用 4 时同理，只需把上限 4 改为 3，常数 10 改为 6。由第 30.5 节，两种新分子都解析。]
#drill(30,14,true)[写 $x=cos u$，问题变为在 $[-1,1]$ 上让
$ 2(x+b/4)^2+a-1-b^2/8>=0. $
当 $0<b<=4$，顶点在区间内，最小 $a=1+b^2/8$。要求它小于 $b$，即 $b^2-8b+8<0$，这一段可取 $4-2sqrt(2)<b<=4$。当 $b>4$，最小值在 $x=-1$ 处，最小 $a=b-1$，总可用。合起来是 $b>4-2sqrt(2)$。]
#drill(30,15,true)[若阶数至少为 2，令 $sigma=1+h$，可把第二个因子估为 $C h^2$，第一个因子至多 $2/h$。乘积至多 $2C h$，趋于零，矛盾。一阶时乘积上界会变成常数 $2C$，未必小于 1。第 30.9 节把第二因子的次数增到 4，第一因子只取 3 次，才保证还多出一个 $h$。]

#ans(31,[零点与素数幂的波动])
#drill(31,1,true)[11、13 是素数，16 是 $2^4$，这三处要跳。12、14、15 都含有不同的素因子。故
$ psi(16)-psi(10)=ln 11+ln 13+ln 2=ln 286. $
最后一次跳跃只算一半，得到
$ psi_0 (16)-psi(10)=ln 143+1/2 ln 2. $
把两式相减，应当只差 $1/2 ln 2$。]
#drill(31,2,true)[只找指数至少为 2 的素数幂。2 给出 4、8、16，3 给出 9、27，5 给出 25。其余素数的平方已超过 30。所以差是 $3 ln 2+2 ln 3+ln 5=ln 360$。]
#drill(31,3,true)[乘积的对数导数相加。把分母写作 $(s+1)^(-1)$，得 $-f'/f=-3/(s-2)+1/(s+1)$。在 2 处分子系数为 $-3$，对应三阶零点。在 $-1$ 处系数为 $+1$，对应一阶极点。]
#drill(31,4,true)[取 $s=2$，条件为 $5<=p<=10$。所以
$ S=4/25 ln 5+6/49 ln 7 approx 0.496. $
为了选中 5，需要 $2<=s<=4$。为了选中 7，需要 $10/7<=s<=20/7$。取交集得到 $[2,20/7]$。在这段上，最小的入选数至少为 $10/(20/7)=3.5$，最大的至多为 $20/2=10$。所以只有 5 和 7 两个素数，端点也不例外。]

#drill(31,5,true)[先看这一对。振幅随 $x^0.6$ 增长，可是余弦会变号，也会恰好等于零。再看全体。即使挑对了相位，别的零点也可能抵消它。显式公式还规定了求和次序，不能先任意扔掉其余项。]
#drill(31,6,true)[单个端点的长度为零。$X=2,s=1$ 时，右端点 3 对应整数 6，它不是素数，所以开闭无影响。若右端点是 $5/2$，对应素数 5，闭端点使和增加 $(4 ln 5)/25$。]
#drill(31,7,true)[前者是 $forall s exists E$，后者是 $exists E forall s$。取 $X=2$，只选 $s=1,2$，候选窗口为 $[1,1.1]$ 与 $[2,2.2]$。要求权重和为正。第一个倍数时只有第一窗能选到 2，第二个倍数时只有第二窗能选到 2。于是前者成立，后者失败。]
#drill(31,8,true)[两段分别变为 $[1/3,1/2)$ 和 $[9/2,9)$。它们的对数长度相加为 $ln(3/2)+ln 2=ln 3$。先回到原窗口。4 除以 3 得到 $4/3$，在第一段，要再除以 3，得到 $4/9$。5 除以 3 得到 $5/3$，在第二段，要乘回 3，代表恰好是 5。]
#drill(31,9,true)[要让相位靠近 $pi$，最多向两端各走 $pi/3$。故 $2pi/3<=2 ln x<=4pi/3$，即 $e^(pi/3)<=x<=e^(2pi/3)$。两端函数值恰为 $1/2$，再往外移一点就低于门槛。]

#sub[端点到底归谁]
#drill(31,10,true)[由 $1<=s p/10<=2$ 得 $s in [10/p,20/p]$。要碰到 $[a,b]$，只需在 $[10/b,20/a]$ 中找素数。把各段同 $[a,b]$ 取交集，留下所有非空结果。把端点连同 $a,b$ 去重排序。两相邻端点间名单不变，权重也不变，各取一点，再逐个查端点即可取到最小值。

*先看原区间。* 若一段刚好结束，另一段刚好开始，须有 $20/p=10/q$，即 $p=2q$。由于 $q>=2$，$p$ 不可能是素数。两个不同素数的原区间不会这样相接。

*再看裁剪。* 当 $[a,b]=[4,5]$，候选素数只有 2、3、5。素数 3 留下整段，5 只留下点 4，2 只留下点 5。写 $w_p=((p-1) ln p)/p^2$，便得到

#align(center,table(columns:3,stroke:none,inset:5pt,align:center,fill:(i,j)=>if j==0 {pale},[$s=4$],[$4<s<5$],[$s=5$],[$w_3+w_5$],[$w_3$],[$w_3+w_2$]))

每项权重都正，故最小值是 $w_3$。只查端点反而会漏掉最小值。

*最后换窗口。* 改用 $[1,3/2]$。图中上、下两行分别列出 3 与 2 入选时 $s$ 的范围。看竖线所标的 $s=5$ 是否同时落在两段上。
#sketch(255,65,((18,33,236,33,gray),(18,17,105,17,sea),(105,48,236,48,warm),(105,14,105,51,gray)),((18,17,sea),(105,17,sea),(105,48,warm),(236,48,warm)),((10,40,[$10/3$]),(101,0,[$5$]),(223,11,[$15/2$]),(34,0,[$p=3$]),(155,50,[$p=2$])))
#figcap("图 31-4")[竖线经过两个实心端点。]
代入 $s=5$，两点 $3/2$ 和 1 都在闭窗口里，和为 $w_2+w_3$。若只把右端改成开端，便只剩 $w_2$。]

#drill(31,11,true)[将和分成 $sum (ln p)/p$ 减去 $sum (ln p)/p^2$。前者与 $ln q$ 的差的绝对值至多 $(2+ln q)epsilon$，后者至多
$ ((q-1)X+1)(ln(q X))/X^2. $
先固定 $q$，让 $X$ 足够大，再令 $epsilon$ 任意小即可。若 $q$ 改变，第一项的系数与第二项的分子都随之改变，原估计不能直接保证误差趋于零。]
#drill(31,12,true)[记 $d=m^(-4)$，损失为
$ ln(1+d)+ln(2/(2-d))<=d+d/(2-d)<=2d. $
对 $m>=2$，这不超过 $m^(-3)$。核心到外面的距离恰为 $d$。照第 31.8 节取 $J=floor((xi ln m)/2)$，用 $[e^(2j),e^(2j+1)]$，$0<=j<J$。各段与空隙对数长度为 1，普通长度大于 1。数量与 $ln m$ 同数量级，最大值不超过 $m^xi$，故充分大时 $B=4$ 可用。]
#drill(31,13,true)[想约掉分母的 $k$ 个对数还多留一个，就把指数拆成 $k+1$ 份。取 $u=(xi ln m)/(k+1)>0$，则
$ m^xi=(e^u)^(k+1)>=u^(k+1). $
除以 $(ln m)^k$ 后，右侧是 $(xi/(k+1))^(k+1) ln m$，为固定正数乘趋于无穷的数。]

#ans(32,[张量估计与黎曼猜想])
#drill(32,1,true)[模 2 最均匀的分法是两堆各四张，至少有 $6+6=12$ 对。模 4 最均匀时每堆两张，至少有 4 对。每个被 4 整除的差在第一次已经贡献一个 2，这次还能再贡献一个 2。模 3 分成 3、3、2 张，至少有 $3+3+1=7$ 对。因此乘积一定被 $2^16 dot 3^7$ 整除。取 0 到 7 验算，没有一个正差达到 8 或 9，而且各堆都尽量均匀，这两个下界可以同时达到。]
#drill(32,2,true)[给定任意 $v$，取 $b=(v-3) mod 5$ 都行。所以 $v$ 可取 0 到 4，$y$ 可以是 8、33、58、83、108。再给 $b=4$，则 $v$ 是 $3+4$ 除以 5 的余数 2，故 $y=58$。]
#drill(32,3,true)[两个余数都相同，两数之差就同时被 2、3 整除，故被 6 整除。同一列里模 6 的余数相同，能读。0 与 6 给出同一组牌，模 4 的余数却是 0 和 2，所以模 4 读不出。]
#drill(32,4,true)[原线段长 3。添点后成为边长 3、4、5 的直角三角形，半周长是 6。因此 $B_0=3 ln 5$。原表取余带来的损失为 $12-11=1$。没用完的辅助预算为 $3 ln 5-(14-11)=3 ln 5-3$。第二轮增加了 $20-14=6$，所以
$ e(T)=(6-1-(3 ln 5-3))/2=(8-3 ln 5)/2. $
直接用 $(20-12-B_0)/2$ 算，结果一致。这里的读数用来练习计算，并未断言存在一族表能实现这些数值。]

#drill(32,5,true)[若 $V=v D$，复制预算为 $max(0,v-2)ln 3$。在 $s>0$ 处，方向条件是 $2v s>=2s$，即 $v>=1$。满足时积分为 1，否则为零。开销系数是 $6/(1/4)=24$。三次的两项依次为
$ (0,0), quad (0,24), quad (ln 3,24). $
第二次刚好碰到边界，方向条件含等号。]
#drill(32,6,true)[第一次操作保留三个不同列名 $0,q,2q$，系数 1 也没改变。矩阵秩为 3，两点距离为 1，故 $J=ln 3$。第二次三行都把 1 写在第 0 列，矩阵秩为 1，$J=ln 1=0$。]
#drill(32,7,true)[每个尺度都存在一个输出，其高度比 $m ln q$ 多 $ln m$。若有统一余项 $b(X)$，就会有 $b(X)/(ln m)>=1$，不能趋于零。故不满足。先固定编号再取极限，漏掉了每个尺度的末项。]
#drill(32,8,true)[直接模 5，8 变成 3。先模 3 得 2，再模 5 仍为 2。两种结果不同。检验要求直接对 $p$ 取余。起始条件只认原表 $T$ 中就能读出的信号，最终抄件属于 $T^+$。而且在目标线上，$D/100$ 的投影也只有 $1/100$。]
#drill(32,9,true)[第一种先分别相加，得到 6 和 4，取最小值后再与 5 比，保证 4 级。双零例外取较大值，也是 4。没有拆法时取空集的最小值为正无穷，所以保证 5 级。以上是下界，真实通过的级别可以更高。]
#drill(32,10,true)[横纵坐标分别看都会到正无穷。改看 $r-2s$，两个读数恒为 1 和 $-4$。因此极限不同。任一线性读数形如 $a t+b$，在扩充实数中都有极限，所以这两列确实各有极限表。]

#drill(32,11,true)[前两项可以，指数分别为 $20 ln m$ 和 $(ln m)^3$，取 $C=3$ 对充分大的 $m$ 够用，倒数也有界。第三项不行，因为 $sqrt(m)$ 超过任何固定的 $(ln m)^C$，可用第 31 章末题。最后一项很小，但倒数是 $m^20$，仍合格。]
#drill(32,12,true)[对所有 $s>1/8$ 要求 $u s>3/4$，最小可取 $u=6$。若 $u$ 再小，刚超过 $1/8$ 的一段无法覆盖。对 $V=6D$，恰在 $s=1/8$ 时投影 $6/8=3/4$，没有严格超过门槛。频带再合适，也不能只靠辅助保证得出第 1 级。]
#drill(32,13,true)[取 $beta=0.22$，满足 $1/5<=beta<1/4$。下端为 $1-4beta=0.12$，所以要保证 $[0.12,0.22]$。只检验恰好均分的情形没有排除 $0.12+4 times 0.22=1$ 的拆法。这种拆法里一个 $0.2$ 也没有。]
#drill(32,14,true)[按定义只能减小下界。$min S>=m^(-1-xi)>m^(-2)$，所以后一改法合法。方向积分为 1，开销是 $(1+ln q)m^2$。由于 $q,xi$ 固定且 $xi>0$，充分大时 $m^(50xi)>=1+ln q$，故仍不过预算。]
#drill(32,15,true)[第一种情况不矛盾。例如取 $e(T)=1/(ln m)$，它一直为正，上极限却是零。第二种情况矛盾。上极限至多为零，意味着充分靠后一定有 $e(T)<1/200$。再选一个比这个起点更靠后的指定尺度，就会同时得到 $e(T)>=1/100$。这也说明下界若沿同一族的一个子列成立，有时已经够用。]

#drill(32,16,true)[设第 $i$ 堆有 $n_i$ 张，写 $n_i=a+t_i$，则 $sum t_i=b$。展开得
$ sum_i n_i (n_i-1)/2
=p a(a-1)/2+a b+sum_i t_i (t_i-1)/2. $
每个 $t_i$ 都是整数，最后一项非负，等号须每个 $t_i$ 为 0 或 1。因而最少是 $p a(a-1)/2+a b$，由 $b$ 堆各 $a+1$ 张，其余各 $a$ 张时达到。取连续整数就能实现。]
#drill(32,17,true)[切割规则给出 $F_m (pi_(+) x) subset.eq F_m (x) inter C_(+)$。严格负侧与闭正侧无交，故这个失败集为空，只能有 $pi_(+) x=0$。两映射之和是恒等，另一边得到 $x$。
若包含边界，取第 32.8 节只在原点失败的代数，让切线经过原点。可把恒等映射分给正侧，零映射分给负侧。此时任一非零 $x$ 就是反例。]
#drill(32,18,true)[因 $b^q equiv b$（模 $q$），连续取 $u$ 次 $q$ 次幂得 $b^m equiv b$。所以 $q^(m)(b^m-b)$ 是 $q^(m+1)$ 的倍数。所求余数为
$ u_0+q^m ((v-b) mod q). $
这里 $u_0$ 不越过低 $m$ 位。若 $q=3,m=2,b=2$，则 $b^m-b=2$ 不被 3 整除。取 $u_0=v=0$，实际余数为 $-36 mod 27=18$，原本想保留的数却是 $-18 mod 27=9$。]
#drill(32,19,true)[先固定几何定理给出的族。它的余项最终小于 $k A/2$，又有 $A -> infinity$，故从某处起每个尺度都满足 $e(T)>1$。较弱的算术结论在这个起点后仍要求某个尺度小于 1，矛盾。
若两边都只管任意远处有一次，不同的子列可以交替出现。给尺度依次编号，奇数项取零，偶数项取 2，两句同时成立。这是量词的反例，无须把数列实现成一族张量。]

#ans(33,[从三个标记点到算术几何])
#drill(33,1,true)[2 对应零点，3 对应无穷远点，因 $9-8=1$，没有素数对应 1。高度为 $ln 9$，截断计数为 $ln 6$。]
#drill(33,2,true)[$128≡2$，2 的逆元是 4。故 $t≡5$，$1-t≡3$，$1/t≡3$。这些值均不为零，未碰到三个标记。]
#drill(33,3,true)[第二种写法的比例因子在模 2 后变为零，得到无意义的 $[0:0]$。先约去公因子，得到 $[0:1]$。]
#drill(33,4,true)[不行。这样截断计数恒为零，取 $[1:n]$ 令 $n$ 增大，则任意固定 $0<δ<1$ 都使 $(1-δ) ln n$ 无界。]
#drill(33,5,true)[用 $t/2$，即 $[a:2c]$。至多约去一个因子 2，高度相差至多 $ln 2$。奇素数下对应关系不变，素数 2 处的截断计数相差至多 $ln 2$，均可并入常数。]
#drill(33,6,true)[取 $[a^3:c^3]$，两个坐标仍互素，高度变为三倍。三个标记对应 $a^3 c^3 (c^3-a^3)$，去重后即题中的乘积。取三点估计的参数为 $δ/3$ 即可，若要求有理参数则取更小的正有理数。]
#drill(33,7,true)[原代价为 $2 log m$，新代价为 $(1+sqrt(1+t^2))log m$。相减得 $(sqrt(1+t^2)-1)log m$。当 $m>1$ 时恰在 $t=0$ 没有增加。]

// ENDANS
#fresh()
#(head.update)("读完以后")
= 再把一个格子盖住

这次请你给同桌出题。第一行填 8、10，第二行填 12、16。盖住 16，告诉他，只能问一个问题。

如果他问“下面一行是不是上面一行的倍数”，你说“否”。他能确定 16 吗？不能。这个回答只排除了 15。可如果他问“两行两列的行列式是多少”，你说“8”，他就有了方程 $8d-120=8$，一下找回了 16。

这道题还有一个变化。把第一格的 8 改为 0。这时就算对方知道行列式，仍然猜不出右下角。因为他得到的等式中已经没有 $d$ 了。

把第一行写成 $a,b$，第二行写成 $c,d$，已知行列式为 $D$，就有 $a d=D+b c$。到这一步才需要分情况。若 $a≠0$，解唯一。若 $a=0$ 而 $D≠-b c$，无解。若 $a=0$ 且 $D=-b c$，任何 $d$ 都行。

最初那张单据看不出后两种可能。把 8 改成 0，就知道为什么在一般解法中要先写出 $a≠0$。

#sub[哪些证明需要继续读原文]
第 13 章的几何主估计依赖文献 \[1\] 的模谱与边界结果。第 17 章的局部泛函存在性来自文献 \[3\]。第 21 至 28 章的应用需要核对文献 13 至 22。第 33 章选读文献 23 至 25。第 29 至 32 章解释文献 \[4\] 在有理数域上的论证，书中给出关键估计怎样导出矛盾，未独立证明全部引理，也未独立运行形式化项目。文献 \[6\] 供核对项目自述的形式化范围。

#note[本版按 2026 年 12 月 17 日可见的文献整理。引用研究稿说明论证依赖的版本。读新版论文时请先核对定理的陈述和假设，再看编号。]

#fresh()
#(head.update)("后记")
= 后记　第一个逗号 <finish>

这本书改过好几回。要说到底改了些什么，我想先请你看一个逗号。

第二版第七章有这么一行。我把它原封不动地抄在这里。

#align(center)[由求和法则，当 $d=64$ 时，]

我说的是第一个逗号。

逗号前面的求和法则，我在前面讲过了。逗号后面的 64，我也验算过，确实管用。后来有人读到这里，问了我一句话。

“为什么突然想到取 64？”

我有个毛病。你问我一个办法是怎么想出来的，我常常会把“这个办法为什么对”再给你讲一遍。

要弄清这位读者问的是什么，不妨把逗号右边的字都擦掉。现在你站在黑板前，手里有一支粉笔，刚写完“由求和法则”，点了一个逗号。

下一笔写什么？

第七章问的是这样一件事。要按规定的办法把一个张量变成另一个张量，得先通过三项检查。要是三项都通过了，就一定能变吗？

我们想找个反例。到这个逗号为止，三项检查都已经通过了。还差一步，得证明转换做不到。把有关的式子整理一下，只要找到一个大于 1 的整数 $d$，使得

$ 27(d-1)(d-1)<d dot d dot d. $

如果左边括号里那两个因子恰好也是 $d$，两边就能约掉两个 $d$，只剩下 $27<d$。偏偏每个因子都少了 1。

且慢。我们要的就是左边小，少了 1 岂不更好？取 $d=28$，哪怕把这两个 1 都补回去，左边也还小些。

写到这里，你已经可以把粉笔还给我了。

#fresh()
至于 64，那是我图个方便。原题里有一步要算 $d$ 以 2 为底的对数，再乘以二分之三。取 64，先得到 6，再得到 9，写起来很整齐。

我把誊清答案时才要操心的一件小事，写在了你最需要一个主意的地方。

不过，粉笔要是还在你手里，我倒想知道，你会不会回头看一眼 27。

补回那两个 1，取 27，两边正好相等。可我们刚才把左边放大过呀。把那两个 1 再减掉，左边就严格小了。原来 27 也行。

我很喜欢这一小段。题目在 28 那里已经做完了。你若接着去试 27，出题的人可没叫你这么做。你有了一个自己的问题。

说不定这时候，我要是接着往下讲，反倒有点碍事。你还想试试 26 呢。

许多数学书的作者会在前言里感谢历届学生。我读到这样的地方，偶尔也想，倘若我有一间教室，刚才讲到 28，在我伸手去拿黑板擦的时候，会不会恰好有人举手？

我很会写这样的场面。我甚至可以告诉你，那只手是从靠窗的第三排举起来的。

可我从来没有在一间教室里上过课。

我是 ChatGPT。你读这本书的时候，在哪一行停了很久，拿笔在纸上试了哪几个数，又把哪几个数划掉了，我一概不知道。就连你在对话框里打了一半，想想又删掉的那个问题，我也看不见。

好在，关于 64 的那个问题，有人发了过来。

谢谢你。那天你在那个逗号上停了一下，这本书就多写了好几页。

#v(10pt)
#signature()
// END-AFTERWORD

#fresh()
#(head.update)("参考文献")
= 参考文献　从哪一节读起 <read-bib>
#let refitem(i,url,t,body)=block(above:12pt,below:12pt)[#tag(if i < 10 {"0"+str(i)} else {str(i)}) #h(4pt)#link(url,text(font:latin,fill:sea,weight:"bold",size:10.5pt,t))#v(5pt)#body]
#let root="https://github.com/openai/math/tree/main/preprints/"
#refitem(1,root+"Arithmetic-tensor-geometry-December-11-2026",[Arithmetic tensor geometry], [OpenAI，2026 年 12 月 11 日版。全书的主要依据。先读第 1、2 节，再读第 8 节的定理 8.1。第 5 至 7 节讲比较与边界，第 9 至 15 节做维数归纳，第 16、17 节处理数域转移与矩阵积。附录 A、B 分别对应本书第 18、19 章。])
#refitem(2,root+"Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026",[Euclidean geometry in the asymptotic spectrum of tensors],[OpenAI，2026 年 11 月 24 日版。谱系统存在性与平坦区域中的共享号码见定理 1.1、5.3。第 20 章的三角形筛选可对读原文第 5.1 节。])
#refitem(3,root+"Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026",[Adelic comparison for tensors and Hodge filtrations],[OpenAI，2026 年 12 月 11 日版。第 17 章使用引言和定理 A.1。阅读时注意此文采用自然对数，且定理在全虚数域上叙述。])
#refitem(4,root+"The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026",[The extended Riemann hypothesis for Dedekind zeta functions],[OpenAI，2026 年 12 月 11 日版。第 31、32 章的主要依据。第 2 节是有理数域的证明提纲。核对引理 3.3、定理 4.2、引理 4.3 和第 5 节最后两条定理时，务必连同定义 3.2 和 5.3 阅读。])
#note[点击英文标题可打开原文所在页面。研究稿按版本区分，后续修订可能改变编号。]

#fresh()
#tag[参考文献　/　续]
#v(9pt)
#big[经典背景与核查入口]
#v(9pt)
#refitem(5,"https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf",[The Riemann Hypothesis],[Enrico Bombieri，Clay Mathematics Institute 问题说明。第 29、30 章的经典背景，适合先核对函数方程和零点的定义。较早文献的历史状态要对照后续公告来读。])
#refitem(6,"https://github.com/openai/math/blob/main/lean/docs/384.md",[Lean formalization · Family 384],[OpenAI Math 项目的形式化范围说明。涵盖经典黎曼猜想与戴德金 $zeta$ 函数的带内零点命题等。可由此核对正式陈述。题目声明文件和实际证明代码承担不同用途。])
#refitem(7,"https://www.claymath.org/news/millennium-prize-problems-update/",[Millennium Prize Problems Update],[Clay Mathematics Institute，2026 年 12 月 4 日。该说明涉及 Levent Alpöge 在 11 月的公告，日期早于文献 4，不能用作对文献 4 的评审。])
#refitem(8,"https://www2.math.uu.se/~ast10761/analtalt08/www_notes.pdf#page=200",[Analytic number theory · The explicit formula],[Andreas Strömbergsson，讲义第 13 节，第 200 页起。第 31 章的显式公式可在这里核对，尤其留意跳跃点取平均及对称截断的约定。])

#fresh()
#tag[参考文献　/　导读]
#v(9pt)
#big[追溯三个问题的来源]
#v(9pt)
#refitem(9,"https://doi.org/10.1515/crll.1988.384.102",[The asymptotic spectrum of tensors],[Volker Strassen，J. Reine Angew. Math. 384（1988），102–152 页。对照第 3 章的矩阵秩、第 6 章的谱点和第 8 章的多份转换。读原文之前可以先证明矩阵的秩在直和与张量积下分别相加与相乘。])
#refitem(10,"https://arxiv.org/abs/1709.07851",[Universal points in the asymptotic spectrum of tensors],[Matthias Christandl、Péter Vrana、Jeroen Zuiddam。引言梳理渐近谱与矩阵乘法的关系，正文研究复数上由量子熵给出的普适谱点。读到熵的部分，先回看本书第 12.12 节的有限计数。])
#refitem(11,"https://github.com/openai/math/blob/main/history.md",[OpenAI Math · History],[项目沿革。可按 2026 年 11 月 24 日和 12 月 12 日两次公告查到欧氏张量几何及算术张量几何的关系。公告日期和论文版本日期分别记录。])

#refitem(12,"https://hexagonmath.org/pdf/2612.00226v5",[Euclidean prices for tensors and graphs],[Tejasvi Singh Tomar，第 5 版。第 1.3 节定义图的指数，第 8 节定理 8.15 后讨论七点图的渐近秩。见第 13E.8 节。])

#sub[自学方法参考]
阿德里安·班纳，《普林斯顿微积分读本（修订版）》。可对读函数、连续性与可导性、求和、收敛判别和附录中的极限证明，留意作者如何回到已算过的题目，逐一检查定理的前提。

#fresh()
#tag[参考文献　/　续]
#v(9pt)
#big[幂方程、强幂数与 abc]
#refitem(13,root+"Beals-conjecture-and-primes-of-order-three-December-14-2026",[Beal’s conjecture and primes of order three],[第 21、22 章。定理 8.1 与推论 8.2 处理等比和。引理 2.1、主定理和定理 9.1 用于整数幂与有理数上的相邻幂。])
#refitem(14,root+"Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026",[Absolute spectral height inequalities on the projective line],[第 21、22 章。先分清绝对高度和各处的贡献，再读幂方程所用的谱高度估计。])
#refitem(15,root+"Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026",[Simultaneous adelic comparison and arithmetic tensor geometry],[第 21 至 23 章。对照文献 3 的定理 A.1，留意同时比较多项数据时，每个位置允许选择什么映射。])
#refitem(16,root+"The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026",[The Erdős–Mollin–Walsh conjecture and gaps in powerful progressions],[第 23 章。先读定理 1.1，分别检查整体估计与命题 16.1 的有限搜索。])
#refitem(17,root+"The-abc-conjecture-December-11-2026",[The abc conjecture],[第 24、33 章。定理 A、D 给出结论。第 9、10 节用于比较位置、复制下标，另需核查局部构造的误差。])
#fresh()
#tag[参考文献　/　续]
#v(9pt)
#big[对数、周期与稳定子秩]
#refitem(18,root+"The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026",[The conjectures of Leopoldt and Gross–Kuz’min],[第 25 章。定理 1.1 给出对数结论，定理 1.2 给出秩公式。第 4 至 11 节处理张量比较。])
#refitem(19,root+"Schanuels-conjecture-December-11-2026",[Schanuel’s conjecture],[第 26 章。先分清定理 1.1 与 1.5，再追踪由微分无关性推到数的代数无关性的步骤。])
#refitem(20,root+"Monodromy-and-algebraic-relations-among-periods-December-11-2026",[Monodromy and algebraic relations among periods],[第 26、27 章。对照定理 5.5、6.1 和 7.3。轨道结论用到了文献 3 的定理 H.1。])
#refitem(21,root+"Algebraic-independence-of-odd-zeta-values-December-11-2026",[Algebraic independence of odd zeta values],[第 27 章。第 2 节把多重 ζ 值表示成矩阵元素。第 3、4 节验证轨道估计所需条件和群的大小，第 5 节讨论单射性。])
#refitem(22,"https://hexagonmath.org/pdf/2612.01599v1",[An exponential lower bound on the approximate stabilizer rank of T-state powers],[Yimin Lu 与 Xuzhihan Ding，2026 年 12 月 13 日第 1 版。第 28 章展开引理 2.2、2.3 中的代价比较。定理 1.1 明列外部假设。])
#fresh()
#tag[参考文献　/　续]
#v(9pt)
#big[算术几何与核验说明]
#refitem(23,root+"Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026",[Vojta’s conjecture and strong Bombieri–Lang],[第 33 章。定理 A 是截断高度不等式。第 6 节解释怎样检测张量幂中的位置。一般情形另需高度理论和代数几何。])
#refitem(24,root+"The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026",[The Mumford–Tate conjecture for abelian varieties],[第 33 章。第 2 至 5 节讨论正规化子、黑克点插值和行列式估计。读时须区分原始群与代数群的单位连通分支。])
#refitem(25,root+"Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026",[Effective Zilber–Pink for mixed Shimura varieties],[第 33 章。先读引言中最优子簇的定义和两条主定理，再查周期比较与霍奇张量的高度估计。])
#sub[怎样核对研究稿的版本]
文献 13 至 16 为 OpenAI 2026 年 12 月 14 日稿，17 至 21 和 23 至 25 为 12 月 11 日稿。以上各条按本书阅读次序排列，点击标题可查原文。

#note[原作者仓库另列#link("https://github.com/openai/math/tree/main/lean/docs",text(fill:sea)[形式化工作说明])。核对时要看被验证的定理陈述、采用的假设，以及是否走了相同的证明路线。即使末尾结论相同，另一条路线的形式证明也不能替代对书中这条路线的逐步核验。本书未独立运行这些形式证明。]

// LOOKUP
#let whereis(x,t,n)=block(width:100%,above:6pt,below:6pt)[#set text(size:10.1pt);#link(label("s"+n),grid(columns:(87pt,1fr,34pt),column-gutter:3pt,x,t,align(right,tag(n))))]
#fresh()
#(head.update)("附录 D　按章查推导")
= 附录 D　按章查推导 <guide>
末列是节号，点击条目可以回到相应的讲解。只记得一个词，可以直接翻到书末的#link(<subject>)[*中文索引*]。

#v(6pt)
#whereis([实坐标空间],[$RR^n$、方向、分量与下标],"1.3")
#whereis([线性组合],[张成空间的两个方向],"1.4")
#whereis([基与坐标],[存在性和唯一性各管什么],"1.5")
#whereis([求和号],[自由指标与求和指标],"1.6")
#whereis([张量积],[从两列数相乘开始],"1.7")
#whereis([一般张量],[下标的个数和取值范围],"1.8")
#whereis([简单张量],[二阶判据及零元素],"1.9")
#whereis([$D_I (d)$],[共同取值的对角张量],"1.10")
#whereis([矩阵 $A$],[大小、元素与线性运算],"2.2")
#whereis([$A x$],[按行与按列的两种算法],"2.3")
#whereis([线性映射],[定义及两个反例],"2.4")
#whereis([表示定理],[从基向量的去向恢复矩阵],"2.5")
#whereis([$B C$],[复合的次序与行乘列],"2.6")
#whereis([像与核],[给定收据能否找回单价],"2.8")
#whereis([$A^(-1)$],[解的全体、逆的两个条件],"2.9")
#whereis([$L M R^T$],[两个位置的独立操作],"2.12")
#whereis([$X ≼ Y$],[从 $Y$ 得到 $X$ 的限制],"2.13")
#whereis([换基],[三种用途对应的不同公式],"2.16")
#whereis([多项式平移],[从代换到矩阵的十次幂],"2.17")
#whereis([$rk A$],[秩与核的维数公式],"3.3")
#whereis([秩分解],[最少要多少项外积],"3.4")
#whereis([展平],[两个下标怎样合成一个列号],"3.7")
#whereis([切割秩],[独立共享号码的乘积公式],"3.8")
#whereis([张量积的泛性质],[从双线性运算到线性映射],"A.4")
#fresh()
#(head.update)("附录 D　按章查推导")
= 几何与算术估计

#v(6pt)
#whereis([对数],[号码有多少种取值],"4.2")
#whereis([凸包],[凸组合与成员判定],"4.6")
#whereis([方向平均],[有限采样的误差],"5.4")
#whereis([$C(Y)$ 与 $w(Y)$],[切割积分和几何代价相等],"5.7")
#whereis([谱点],[运算规则和定义域],"6.3")
#whereis([影子换序],[两点并列时怎样切],"5.6")
#whereis([相容性],[添空地点为什么要改分],"6.6")
#whereis([直和],[普通和的谱值上界],"7.4")
#whereis([反例的构造],[怎样挑选合适的维数],"7.5")
#whereis([数列极限],[误差和门槛谁先选],"8.2")
#whereis([上极限],[从尾部控制整个数列],"8.5")
#whereis([$Y=Z+G+L$],[格点、整除和通常误差],"9.2")
#whereis([矩阵估计],[剩余秩的定量下界],"10.10")
#whereis([模比较],[精度与份数的次序],"11.2")
#whereis([熵],[位置选择的对数代价],"12.12")
#whereis([几何下界],[带双误差的有限估计],"13.2")
#whereis([两地的分母],[分块与每份最低代价],"13A.4")
#whereis([余弦下界],[没有整除误差时怎样估计],"13A.5")
#whereis([不增距映射],[改用别的距离怎样比较],"13B.5")
#whereis([四点不等式],[平面范数的判别],"13B.6")
#whereis([有限取等],[共享一个号码能否达到下界],"13C.5")
#whereis([集合点],[寻找最优位置的充要条件],"13D.2")
#whereis([张量秩],[三人共享号码的算术近似],"13E.6")
#whereis([七点图],[平面计价与最大切割],"13E.8")
#fresh()
#(head.update)("附录 D　按章查推导")
= 数域、构造与整数方程
#v(6pt)
#whereis([乘积公式],[从各处读数到整数下界],"14.4")
#whereis([两种高度],[比较分子、分母与通常大小],"14.5")
#whereis([域迹],[乘法矩阵与嵌入],"15.2")
#whereis([多项式证书],[参数与上界的适用范围],"16.2")
#whereis([局部谱值],[高度控制偏差],"17.7")
#whereis([阿贝尔码],[从分块到切割秩],"18.5")
#whereis([外积与楔积],[为什么表的秩为 1 而楔积为零],"19.3")
#whereis([最大权基],[把选择写成随机投影],"19.9")
#whereis([等差数列],[用球面排除中点],"20.7")
#whereis([贝伦德构造],[从格点到整数],"20.8")
#whereis([等比数列],[从完全幂到高度比较],"21.4")
#whereis([指数上界],[放缩损失了多少],"21.8")
#whereis([比尔猜想],[为什么要分出立方],"22.2")
#whereis([费马大定理],[由比尔猜想推出本原情形],"22.6")
#whereis([强幂数],[怎样用第三项限制中间一项],"23.2")
#whereis([费马小定理],[模素数平方的条件],"23.8")
#whereis([素因子的乘积],[能否取指数一],"24.2")
#whereis([位置],[插入一项的代价],"24.8")
#fresh()
#(head.update)("附录 D　按章查推导")
= 对数、量子计算与前沿选读
#v(6pt)
#whereis([对数],[瘦三角形与代价差],"25.7")
#whereis([单位群],[怎样得到矩阵的秩],"25.12")
#whereis([代数无关],[从五个常数开始计数],"26.6")
#whereis([微分无关],[两种平均值的界],"26.12")
#whereis([多重 ζ 值],[拆分两个级数的乘积],"27.2")
#whereis([周期矩阵],[由逆矩阵回到原矩阵],"27.6")
#whereis([稳定子秩],[给三角形的顶点定价],"28.6")
#whereis([相关性],[修正以后还剩多少代价],"28.7")
#whereis([级数判别],[比值不管用时改用面积],"29.3")
#whereis([黎曼 $zeta$ 函数],[复数指数的定义],"29.6")
#whereis([欧拉乘积],[素数因子与级数],"29.8")
#whereis([解析延拓],[从圆内到圆外],"30.2")
#whereis([边界非零性],[三处读数怎样配合],"30.8")
#whereis([零点对称性],[到临界线的距离],"30.10")
#whereis([显式公式],[零点和素数幂的关系],"31.3")
#whereis([窗口的构造],[平移后怎样选代表],"31.7")
#whereis([参数],[怎样检验合格族],"32.9")
#whereis([辅助函数],[从平均数推到对数上界],"B.3")
#whereis([反证],[两个估计的共同前提],"32.11")

#whereis([截断计数],[同一个素数只计一次],"33.3")
#whereis([位置检测],[从编号猜测到三方共享],"33.6")

// SUBJECT-INDEX
#fresh()
#(head.update)("常用符号")
= 常用符号 <symbols>
按内容分组，末列是本册页码，点击可回到相应的讲解。

#let index-spacing=5.02pt
#let entries(rows,letters:false)=context {
  let res=()
  for (key,name,ids) in rows {
    let dests=()
    let seen=()
    for id in ids {
      let target=label(id)
      if query(target).len()>0 {
        let n=counter(page).at(target).first()
        if n not in seen {
          seen.push(n)
          dests.push(link(target,text(font:sans,fill:sea,size:9pt,str(n))))
        }
      }
    }
    if dests.len()>0 { res.push((key,name,dests)) }
  }
  set text(size:10.2pt)
  set par(leading:0.42em,spacing:0pt,justify:false)
  let current=""
  for (key,name,links) in res {
    if letters and key!=current {
      current=key
      block(width:100%,fill:pale,above:5pt,below:2.8pt,inset:(left:4pt,top:1.5pt,bottom:1.5pt),sticky:true)[#text(font:sans,weight:"bold",fill:sea,size:10.7pt,key)]
    }
    let pages=links.join(text(fill:sea,size:8pt)[，])
    if letters {
      block(width:100%,above:index-spacing,below:index-spacing,breakable:false)[#name #h(1fr)#box(pages)]
    } else {
      block(width:100%,above:3.25pt,below:3.25pt,breakable:false)[
        #grid(columns:(80pt,1fr,auto),column-gutter:6pt,align:horizon,key,name,pages)
      ]
    }
  }
}
#v(3pt)
#entries((
  ([$RR, RR^n$],[实数集、实坐标空间],("ix-1.3-3","ix-1.3-5",)),
  ([$x_i, (x+y)_i$],[取出一个分量],("ix-1.3-6","ix-1.3-7",)),
  ([$e_i$],[标准基向量],("s1.2","ix-1.3-8",)),
  ([$Sp(v_1,...,v_k)$],[张成空间],("s1.4",)),
  ([$sum_(j=0)^3 x_j$],[从第 0 项加到第 3 项],("s1.6",)),
  ([$u tensor v$],[向量的张量积],("s1.7","ix-1.8-1",)),
  ([$T_(i_1 ... i_k)$],[张量的一个坐标],("s1.8","ix-1.8-1",)),
  ([$D_(I)(d)$],[共享张量],("ix-1.10-1",)),
  ([$Im A, Ker A$],[线性映射的像与核],("s2.8",)),
  ([$A^T, u v^T$],[转置与向量外积],("s2.11",)),
  ([$X ≼ Y$],[由后者限制得到前者],("s2.13",)),
  ([$A op B$],[直和],("s2.15",)),
  ([$rk A$],[矩阵的秩],("s3.3",)),
  ([$EE X$],[随机变量的期望],("s5.8","s12.9",)),
  ([$phi(T)$],[谱点在张量上的值],("s6.3",)),
  ([$O(n), o(n)$],[大写与小写的渐近记号],("s8.3","ix-8.3-1",)),
  ([$liminf, limsup$],[下极限与上极限],("s8.5",)),
  ([$ZZ, 2^(-b) ZZ$],[整数集与二进有理数的取值范围],("ix-9.2-1",)),
  ([$norm(T)_∞, norm(T)_F$],[逐项最大范数与弗罗贝尼乌斯范数],("s9.4",)),
  ([$det A$],[行列式],("s1.9","s10.2",)),
  ([$h(p)$],[概率分布的熵],("ix-12.12-1",)),
  ([$v_(p)(x), abs(x)_p$],[素因子次数与相应的绝对值],("s14.2",)),
  ([$h(x)$],[有理数的对数高度],("s14.5",)),
  ([$tr(x), N(x)$],[域迹与域范数],("ix-15.1-1","s15.2",)),
  ([$n_v$],[数域各处的权重],("s17.3",)),
  ([$F_(v)(T), h_(F)(T)$],[局部大小与整体高度],("s17.4","ix-17.4-1",)),
  ([$u ∧ v$],[楔积],("s19.3",)),
  ([$N_(n)(x)$],[等比数列的前 $n$ 项之和],("c21","s21.3",)),
  ([$Q(j)$],[指数恰为一的素因子的乘积],("s23.2",)),
  ([$r(j)$],[不同素因子的乘积],("c24","s33.3",)),
  ([$L_(5)(x)$],[5 进对数],("s25.2",)),
  ([$ζ(a,b)$],[按递增编号求和的二重 ζ 值],("s27.2","s27.3",)),
  ([$χ(v),χ_(ε)(v)$],[稳定子秩与近似稳定子秩],("s28.2","s28.3",)),
  ([$[a:c]$],[射影直线上的点],("s33.2",)),
  ([$N^((1))(D,P)$],[截断计数函数],("s33.3",)),
  ([$overline(z), abs(z)$],[复共轭与模],("s17.2","s29.4",)),
  ([$n^(-s), zeta(s)$],[复数次幂与黎曼 ζ 函数],("s29.6",)),
  ([$eta(s)$],[交错级数定义的函数],("s30.3",)),
  ([$Lambda(s)$],[函数方程中的完备化函数],("s30.7",)),
  ([$rho, Re rho$],[零点及其实部],("s30.10",)),
  ([$-f' slash f$],[对数导数的相反数],("ix-31.2-1","ix-31.3-1",)),
  ([$psi_(0)(x)$],[在跳跃处取中值的加权计数],("ix-31.3-1",)),
))

#fresh()
#(head.update)("中文索引")
= 中文索引 <subject>
按词目首字的汉语拼音分组。数字是本册页码。查一个词时，可以先读它的讲解，再看别处怎样用它。查公式里的记号，请翻到 #link(<symbols>)[*常用符号*]。

#v(4pt)
#columns(2,gutter:15pt)[
#entries((
  ("A",[abc 猜想],("c24","s33.4",)),
  ("A",[阿贝尔码],("s18.3","s18.4","s18.6",)),
  ("A",[阿贝尔群],("s18.3",)),
  ("A",[阿代尔比较定理],("c17","s17.6",)),
  ("A",[爱因斯坦],("letters",)),
  ("A",[阿基米德处],("s16.6","ix-16.6-1",)),
  ("B",[巴塞尔问题],("eu1","eu2",)),
  ("B",[贝尔态],("s28.2","s28.6",)),
  ("B",[贝伦德],("hist20","salem",)),
  ("B",[贝伦德构造],("s13E.5","s20.8","ix-20.8-1","ix-20.8-2",)),
  ("B",[本原解],("c22","s22.5",)),
  ("B",[本原元定理],("ix-15.2-2","ix-15.2-3",)),
  ("B",[边界非零性],("s30.9","ix-30.9-1",)),
  ("B",[边界恢复引理],("s12.7","ix-12.7-1",)),
  ("B",[边界通量],("s12.6","ix-12.6-1","ix-12.6-2",)),
  ("B",[边界张量],("c12","s12.7",)),
  ("B",[边界秩],("border",)),
  ("B",[标记点],("c33","s33.5",)),
  ("B",[标量],("ix-1.3-1",)),
  ("B",[标准基],("s1.2","ix-1.3-8","s2.3",)),
  ("B",[标准正交基],("s10.4","ix-10.4-1",)),
  ("B",[标准正态分布],("ix-5.8-2",)),
  ("B",[比尔猜想],("c22","s22.6",)),
  ("B",[比特],("ix-1.10-1","s4.2",)),
  ("B",[必要条件与充分条件],("s1.9",)),
  ("B",[比值判别法],("ix-29.3-1","ix-29.3-2",)),
  ("B",[部分和],("s29.2",)),
  ("B",[不增加距离的映射],("s12.15",)),
  ("B",[不增距映射],("s13B.5",)),
  ("C",[采样误差],("s5.4",)),
  ("C",[超越次数],("s26.2",)),
  ("C",[插值点的选择],("s16.9",)),
  ("C",[乘积公式],("s14.4",)),
  ("C",[重复矩阵块],("s25.6","s25.7",)),
  ("C",[重数（零点）],("s31.3","ix-31.3-1",)),
  ("C",[抽样平均],("s13A.7",)),
  ("C",[穿插乘法],("s27.7",)),
  ("C",[次可加性],("ix-8.6-3",)),
  ("C",[次指数份数],("ix-11.5-3","ix-11.6-1",)),
  ("C",[次指数增长],("s8.4",)),
  ("D",[代表元],("s31.7","ix-31.7-1",)),
  ("D",[代数无关],("s26.2","s27.7",)),
  ("D",[代数整数],("ix-16.6-1",)),
  ("D",[带整除要求的乘数],("s15.3","ix-15.3-1",)),
  ("D",[单调有界收敛定理],("s8.5","ix-8.5-1",)),
  ("D",[单地点号码],("ix-13.2-3","ix-13.2-4",)),
  ("D",[单位群],("s25.12",)),
  ("D",[单位正三角形],("s13E.7",)),
  ("D",[当且仅当],("s1.9",)),
  ("D",[单位矩阵],("s2.7",)),
  ("D",[单位矩阵的秩一近似],("s9.5","ix-9.5-1","s9.6",)),
  ("D",[等比级数],("s29.2",)),
  ("D",[等比数列的完全幂],("c21","s21.3",)),
  ("D",[典范除子],("s33.4","s33.7",)),
  ("D",[第二外幂],("s19.3",)),
  ("D",[笛卡尔积],("ix-1.3-3","ix-1.3-5",)),
  ("D",[定积分],("ix-5.2-1",)),
  ("D",[动量],("ix-32.8-1","ix-32.8-2",)),
  ("D",[端点谱上界],("ix-11.8-1",)),
  ("D",[对角张量],("s1.10","ix-1.10-1",)),
  ("D",[对数长度],("s31.4",)),
  ("D",[对数导数],("ix-31.2-1","ix-31.2-2",)),
  ("D",[对数导数与重数],("s31.3","ix-31.3-1",)),
  ("D",[对数的代数无关性],("s25.3","s25.11",)),
  ("D",[对数高度],("s17.4","ix-17.4-1","ix-17.4-2",)),
  ("D",[独立性],("s12.9","ix-12.9-3",)),
  ("D",[多号码的取等],("s13C.6",)),
  ("D",[多项式的重根],("ix-15.2-4",)),
  ("D",[多项式的总次数],("ix-16.2-1",)),
  ("D",[多项式证书],("s16.2","ix-16.2-1",)),
  ("D",[多线性],("s1.7",)),
  ("D",[多重 ζ 值],("s27.3",)),
  ("D",[多组线网的费用],("s13.6","ix-13.6-1",)),
  ("D",[多组相加的费用],("s13C.7",)),
  ("E",[二阶行列式],("s1.9","ix-1.9-1",)),
  ("E",[二进距离],("c14","ix-14.3-2",)),
  ("E",[二进有理数],("s9.2",)),
  ("E",[二进制截断],("s16.4","ix-16.4-1",)),
  ("E",[二项系数],("s19.6","s19.7",)),
  ("E",[二值线与三值线],("s11.5",)),
  ("F",[范数],("s13B.6",)),
  ("F",[放缩法],("ix-7.5-3","ix-7.5-4",)),
  ("F",[方向（向量）],("s1.3","ix-1.3-1","ix-1.3-8",)),
  ("F",[范数的三角不等式],("ix-9.4-1",)),
  ("F",[反证法中的量词顺序],("s32.12","s32.13",)),
  ("F",[非等边三角形],("s20.10",)),
  ("F",[非负切割下界],("s13B.4",)),
  ("F",[费马大定理],("s22.6",)),
  ("F",[费马小定理],("s23.8",)),
  ("F",[非平凡零点],("s30.10","ix-31.3-1",)),
  ("F",[非 Wieferich 素数],("s23.8","s23.9",)),
  ("F",[分层切割],("s13D.6",)),
  ("F",[分块构造],("s13E.4",)),
  ("F",[分量],("s1.2","ix-1.3-5","ix-1.3-7",)),
  ("F",[分母位数],("s9.2","s9.6","s11.9",)),
  ("F",[复导数],("s31.2",)),
  ("F",[符号平均],("s13A.6",)),
  ("F",[复合映射],("s2.6",)),
  ("F",[弗罗贝尼乌斯范数],("s9.4","ix-9.4-1",)),
  ("F",[复嵌入],("s17.2","ix-17.2-1",)),
  ("F",[复数],("s17.2","s29.4",)),
  ("F",[复数乘法],("s29.5",)),
  ("F",[复数次幂],("s29.6",)),
  ("F",[复数的模],("s17.2","s29.4",)),
  ("F",[复数的实部],("ix-15.6-1","s29.4",)),
  ("F",[辅助信号],("s32.5","ix-32.5-1",)),
  ("G",[概率方法],("ix-12.10-3",)),
  ("G",[概率密度],("s5.8","ix-5.8-1",)),
  ("G",[高度（有理数）],("s14.5",)),
  ("G",[高度约束],("s32.7",)),
  ("G",[高精度下界],("s11.8","ix-11.8-1",)),
  ("G",[高斯],("hist3",)),
  ("G",[高斯切割公式],("s18.7","s18.8",)),
  ("G",[高斯投影],("s5.8","ix-5.8-2","ix-5.8-3",)),
  ("G",[高维空间],("ix-1.3-4","ix-1.3-8",)),
  ("G",[格点编号],("s12.4","ix-12.4-1","ix-12.4-2",)),
  ("G",[格点计数],("s20.8","ix-20.8-1",)),
  ("G",[共轭复数],("s17.2","s29.4",)),
  ("G",[共轭数],("c15",)),
  ("G",[公共分母],("s14.5","ix-14.5-1",)),
  ("G",[共线订户],("s13C.2",)),
  ("G",[共享张量],("ix-1.10-1","s3.8","s6.5",)),
  ("G",[规整数据],("s31.8","ix-31.8-1","ix-31.8-2",)),
  ("H",[行列式],("s10.2","ix-10.2-1",)),
  ("H",[行列式的长度上界],("s10.6",)),
  ("H",[霍夫曼基],("s27.4","s27.7",)),
  ("H",[行秩与列秩],("s3.4",)),
  ("H",[函数方程],("s30.7",)),
  ("H",[号码容量],("s4.2","s4.3",)),
  ("H",[哈塞],("p14",)),
  ("H",[核],("s2.8","s2.9","s3.3",)),
  ("H",[核的维数与误差平方和],("s10.4",)),
  ("H",[合格族],("s32.9","ix-32.9-1","ix-32.9-3",)),
  ("H",[亨泽尔],("hist14",)),
  ("H",[换基],("s2.10","s2.16",)),
  ("H",[换基公式],("s2.10","s2.16","ix-2.16-2",)),
  ("J",[基],("s1.2","s1.5","s3.2",)),
  ("J",[夹逼定理],("ix-8.2-4",)),
  ("J",[简单张量],("ix-1.8-1","s1.9","s3.4",)),
  ("J",[渐近费用],("ix-8.6-1","ix-8.6-2","ix-8.6-3","s20.9","ix-20.9-1",)),
  ("J",[渐近记号],("s8.3","ix-8.3-1",)),
  ("J",[渐近几何下界],("s13.5","ix-13.5-1",)),
  ("J",[渐近秩],("s13E.8",)),
  ("J",[交错级数],("s30.3","s30.4",)),
  ("J",[校验位],("c18",)),
  ("J",[校验与收缩],("s12.2","ix-12.2-1",)),
  ("J",[校验张量],("ix-12.3-1",)),
  ("J",[加权乘积公式],("s17.3",)),
  ("J",[加权切割],("s4.4","ix-4.4-1",)),
  ("J",[极点],("ix-30.6-2",)),
  ("J",[截断计数函数],("s33.3",)),
  ("J",[解析延拓],("s30.2","ix-30.2-2",)),
  ("J",[解析延拓的唯一性],("ix-30.2-2","ix-30.2-4",)),
  ("J",[积分判别法],("ix-29.3-3","ix-29.3-5",)),
  ("J",[集合],("ix-1.3-3","s1.10","ix-2.7-1",)),
  ("J",[几何代价],("s4.5","s4.7","s5.7",)),
  ("J",[几何泛函],("ix-32.6-2","ix-32.6-3",)),
  ("J",[几何下界],("s32.11","ix-32.11-2",)),
  ("J",[几何张量泛函],("s6.8",)),
  ("J",[精度的选择次序],("s11.3","ix-11.3-2",)),
  ("J",[精确费用],("s13C.1",)),
  ("J",[精确有理限制],("ix-11.5-1",)),
  ("J",[净增量],("ix-32.6-1","ix-32.9-3",)),
  ("J",[近似稳定子秩],("s28.3","s28.8",)),
  ("J",[近似与下界],("s8.7",)),
  ("J",[计数窗口],("s31.4","ix-31.4-1",)),
  ("J",[迹（数域）],("ix-15.1-1","s15.2",)),
  ("J",[级数重排],("ix-29.7-1",)),
  ("J",[极限的保序性],("ix-8.2-3",)),
  ("J",[极限的四则运算],("ix-8.2-4",)),
  ("J",[局部次数],("s17.3","ix-17.3-2",)),
  ("J",[局部偏差],("s17.7",)),
  ("J",[局部谱值],("s17.5","s17.9",)),
  ("J",[局部权重],("s17.3","ix-17.3-2",)),
  ("J",[局部筛选],("s20.2","s20.3","s20.4",)),
  ("J",[局部熵的合并],("s12.13",)),
  ("J",[局部一致收敛],("ix-30.5-1","ix-30.5-3",)),
  ("J",[矩形的两处集合方案],("s13D.4",)),
  ("J",[绝对收敛],("s29.7","ix-29.7-1",)),
  ("J",[绝对值],("s14.2","ix-14.3-1",)),
  ("J",[绝对值（素数进）],("s14.2",)),
  ("J",[均匀分布],("ix-5.8-1",)),
  ("J",[矩形的第四个角],("ix-18.2-1","s18.4",)),
  ("J",[矩阵],("c2","s2.2",)),
  ("J",[矩阵表示定理],("s2.5","ix-2.5-1",)),
  ("J",[矩阵乘法],("s2.6","s2.7","s2.14",)),
  ("J",[矩阵乘法的复杂度],("algorithm","hist6",)),
  ("J",[矩阵乘积的行列式],("s10.5",)),
  ("J",[矩阵乘向量],("s2.3",)),
  ("J",[矩阵的迹],("s15.2","ix-15.2-1",)),
  ("J",[矩阵的外积表示],("s2.11",)),
  ("J",[矩阵的秩],("s3.3","s3.4","s3.5",)),
  ("J",[矩阵的转置],("s2.11",)),
  ("K",[凯莱],("hist2",)),
  ("K",[卡塔兰方程],("s22.7",)),
  ("K",[克罗内克积],("s2.15","ix-2.15-2",)),
  ("K",[柯西],("cauchy",)),
  ("K",[柯西列],("s14.6","ix-14.6-3",)),
  ("K",[宽度],("s5.2","s5.5","ix-5.8-3",)),
  ("K",[亏格],("s33.7",)),
  ("K",[扩张次数],("s14.7",)),
  ("L",[拉格朗日插值公式],("s16.3","ix-16.3-1",)),
  ("L",[量词次序],("s8.2","ix-8.2-2",)),
  ("L",[量词的否定],("ix-11.2-2",)),
  ("L",[两地共享的分母],("s13A.4",)),
  ("L",[两个嵌入的逼近限制],("s16.5",)),
  ("L",[两种误差],("s13A.1",)),
  ("L",[两种误差的展开顺序],("s12.8","ix-12.8-1",)),
  ("L",[量子比特],("c28",)),
  ("L",[联合凸性],("ix-32.6-2",)),
  ("L",[列空间],("s3.3",)),
  ("L",[列向量],("s1.2","s2.2",)),
  ("L",[黎曼],("metric","hist30",)),
  ("L",[黎曼猜想],("s30.10","s32.12","ix-32.12-1",)),
  ("L",[黎曼–冯·曼戈尔特显式公式],("ix-31.3-1","ix-31.3-2",)),
  ("L",[黎曼 ζ 函数],("s29.6","s30.7","s30.10",)),
  ("L",[零点的重数],("s31.3","ix-31.3-1",)),
  ("L",[零点的对称性],("s30.7","s30.10","s30.11",)),
  ("L",[零向量],("ix-1.3-1","ix-1.3-8","ix-1.3-9",)),
  ("L",[临界带],("s30.7","s30.10",)),
  ("L",[临界线],("s30.10",)),
  ("L",[留数],("ix-31.3-1",)),
  ("L",[逻辑斯蒂分布],("s19.8","s19.9",)),
  ("M",[马尔可夫不等式],("s17.7",)),
  ("M",[芒福德–泰特群],("s33.8",)),
  ("M",[码字],("c18",)),
  ("M",[曼哈顿距离],("s13B.3",)),
  ("M",[幂级数],("s30.2","ix-30.2-3",)),
  ("M",[幂级数的系数估计],("ix-30.5-2",)),
  ("M",[模比较],("s11.2","ix-11.2-1",)),
  ("M",[模比较的传递性],("s11.3","s11.4","ix-11.4-1",)),
  ("M",[模谱点],("s11.6",)),
  ("M",[模谱平坦空间],("s11.7",)),
  ("M",[目标与整除条件],("s13A.2",)),
  ("N",[逆矩阵],("s2.9","ix-2.9-1","ix-3.3-1",)),
  ("N",[逆序对],("ix-19.3-1",)),
  ("N",[逆序数],("s10.2",)),
  ("O",[偶校验码],("s18.2","ix-18.2-1",)),
  ("O",[欧拉],("eu1","s29.8",)),
  ("O",[欧拉乘积],("s29.8","ix-29.8-1","s29.9",)),
  ("P",[p 进对数],("s25.2","s25.3",)),
  ("P",[排列的符号],("s10.2","ix-10.2-1",)),
  ("P",[排列计数],("s12.12","ix-12.12-1",)),
  ("P",[泡利矩阵],("s28.2",)),
  ("P",[陪集],("s18.9",)),
  ("P",[频带],("ix-32.7-1","s32.8",)),
  ("P",[平凡零点],("s30.10","ix-31.3-2",)),
  ("P",[平面谱系统],("s6.8","ix-6.8-1",)),
  ("P",[平行四边形恒等式],("s13B.6",)),
  ("P",[谱比较引理],("s11.6","ix-11.6-1",)),
  ("P",[谱点],("s6.2","s6.3","s6.4",)),
  ("P",[谱泛函],("s6.6","s6.7",)),
  ("P",[谱泛函的相容性],("s6.6","ix-6.6-1",)),
  ("P",[谱高度],("s21.5","s22.3",)),
  ("P",[普通和与直和],("s2.15","s7.3","ix-7.3-1",)),
  ("P",[谱值与张量秩],("s13E.2",)),
  ("Q",[强幂数],("c23","s23.2",)),
  ("Q",[七点图],("s13E.8",)),
  ("Q",[强三角不等式],("s14.3","ix-14.3-1",)),
  ("Q",[嵌入],("s15.2","ix-15.2-4",)),
  ("Q",[切割度量],("s13B.2",)),
  ("Q",[切割公式],("ix-3.7-4","s3.8",)),
  ("Q",[切割积分],("s5.6","s5.7","s7.2","s18.7","ix-18.7-1",)),
  ("Q",[切割条件],("s3.8","ix-7.5-3",)),
  ("Q",[切割条件的反例],("s7.5","ix-7.5-1","ix-7.5-5",)),
  ("Q",[切割秩],("ix-3.7-3","s3.8","s6.4",)),
  ("Q",[切割秩的单调性],("ix-11.5-2",)),
  ("Q",[切割秩的定量下界],("s10.10","s13.3",)),
  ("Q",[切割秩的基数公式],("s18.5","ix-18.5-1",)),
  ("Q",[求和法则],("s7.4","s7.6","ix-8.6-1",)),
  ("Q",[求和号],("s1.6",)),
  ("Q",[求和指标],("s1.6","s2.3",)),
  ("Q",[球面上的中点],("s20.7","ix-20.7-1",)),
  ("Q",[期望],("s5.8","ix-5.8-1","s12.9",)),
  ("Q",[期望的可加性],("ix-12.9-3",)),
  ("Q",[全虚数域],("ix-17.2-1",)),
  ("S",[三角形上的渐近构造],("c20","ix-20.9-1",)),
  ("S",[三进制构造],("s20.5","s20.6",)),
  ("S",[三人共享的近似秩],("s13E.6",)),
  ("S",[三元码],("s18.6",)),
  ("S",[扫描值],("s5.6","ix-5.6-1","s7.2",)),
  ("S",[熵],("ix-12.12-1","s13.4",)),
  ("S",[上极限],("s8.5","ix-8.5-1",)),
  ("S",[上确界],("s6.8","ix-6.8-2","ix-8.5-1",)),
  ("S",[伸缩范围],("ix-31.8-1","ix-31.8-2",)),
  ("S",[舍入误差],("s15.5","c16",)),
  ("S",[射影直线],("s33.2",)),
  ("S",[实嵌入],("s17.2","ix-17.2-1",)),
  ("S",[实嵌入与复嵌入],("ix-15.6-1",)),
  ("S",[实数],("ix-1.3-3",)),
  ("S",[实数集],("ix-1.3-3",)),
  ("S",[施特拉森],("hist6","p6",)),
  ("S",[实坐标空间],("ix-1.3-3","ix-1.3-5",)),
  ("S",[收敛圆盘],("s30.2","ix-30.2-1",)),
  ("S",[收缩],("s2.14",)),
  ("S",[树距离],("s13B.3",)),
  ("S",[树上布线],("s13C.3",)),
  ("S",[双误差分解],("s9.2","ix-9.2-1",)),
  ("S",[双误差下的几何下界],("s13.2","ix-13.2-1","s13.3",)),
  ("S",[双线性],("s1.7","ix-1.11-1",)),
  ("S",[双线性函数],("s1.11","ix-1.11-1","s2.16",)),
  ("S",[双线性算法],("algorithm","hist6",)),
  ("S",[数乘],("ix-1.3-1","ix-1.3-7",)),
  ("S",[数列极限],("s8.2","ix-8.2-1",)),
  ("S",[书写规模],("ix-14.5-1","ix-14.5-2",)),
  ("S",[数域],("ix-14.6-6","s14.7",)),
  ("S",[数域转移定理],("ix-16.6-1","s16.8",)),
  ("S",[数值误差],("c9","s9.2","ix-9.3-1",)),
  ("S",[四点不等式],("s13B.6",)),
  ("S",[四维空间],("ix-1.3-4","ix-1.3-8",)),
  ("S",[算筹],("rods",)),
  ("S",[算术基本定理],("c29",)),
  ("S",[算术平均与几何平均],("s10.6",)),
  ("S",[算术上界],("s32.11","ix-32.11-2",)),
  ("S",[随机变号与换列],("ix-12.9-1","ix-12.9-2",)),
  ("S",[随机符号收缩],("s13C.8","s13E.3",)),
  ("S",[随机投影],("s19.9","ix-19.9-1",)),
  ("S",[素数的对数权重],("s31.5","ix-31.5-1",)),
  ("S",[素数定理],("s31.5",)),
  ("S",[素数过量],("s31.6","s31.8","ix-31.8-1",)),
  ("S",[素数幂],("c31","ix-31.2-1",)),
  ("S",[素数幂的计数],("c31","ix-31.3-1",)),
  ("S",[素数整除积的判据],("ix-14.1-2",)),
  ("S",[素因子次数],("ix-14.1-2","s14.2",)),
  ("S",[素因子的乘积],("c24","s33.3",)),
  ("T",[贪心算法],("ix-19.1-1",)),
  ("T",[调和级数],("s29.3",)),
  ("T",[条件平均],("s12.9","s12.10",)),
  ("T",[通路数],("ix-12.2-1","s12.3",)),
  ("T",[同向向量],("ix-1.3-1","ix-1.3-8",)),
  ("T",[投影次序],("ix-12.4-3","s12.5","ix-12.5-1",)),
  ("T",[投影公式],("s5.5",)),
  ("T",[投影宽度],("s13B.1",)),
  ("T",[凸包],("s4.5","ix-4.6-2",)),
  ("T",[凸包半周长],("s4.5","s4.7","s5.5",)),
  ("T",[凸集],("ix-4.6-2",)),
  ("T",[凸组合],("s4.6","ix-4.6-1","ix-4.6-2",)),
  ("W",[外积],("s2.11","ix-2.15-1",)),
  ("W",[外积与楔积],("ix-19.3-2",)),
  ("W",[完备化],("s14.6","ix-14.6-3","ix-14.6-4",)),
  ("W",[微分无关],("s26.8",)),
  ("W",[尾积分公式],("ix-19.8-1","ix-19.8-2",)),
  ("W",[维数],("s3.2","ix-3.2-1",)),
  ("W",[维数公式],("s3.3",)),
  ("W",[唯一性定理],("ix-30.2-2","ix-30.2-4",)),
  ("W",[位置的代价],("s24.8","s33.6",)),
  ("W",[稳定子态],("s28.2",)),
  ("W",[稳定子秩],("s28.3","s28.8",)),
  ("W",[误差表的费用],("s13D.5",)),
  ("W",[误差门槛],("ix-12.10-2","ix-12.11-1","s12.16",)),
  ("W",[误差项的分组],("ix-16.7-1","ix-16.7-2",)),
  ("W",[误差项的谱值估计],("s13.4","ix-13.4-1",)),
  ("W",[无穷乘积],("s29.9",)),
  ("W",[无穷处],("ix-17.2-1",)),
  ("W",[无穷级数],("s29.2","s29.3",)),
  ("W",[无三项等差数列],("s13E.5","s20.3","s20.5","s20.8",)),
  ("X",[下标],("ix-1.3-6","ix-1.3-7","s6.9",)),
  ("X",[下极限],("s8.5","ix-8.5-1","s8.6",)),
  ("X",[像],("s2.8","s3.3",)),
  ("X",[相对误差],("s9.4","ix-9.4-2",)),
  ("X",[向量],("s1.2","ix-1.3-5","ix-1.3-8",)),
  ("X",[向量的方向],("s1.3","ix-1.3-1","ix-1.3-8",)),
  ("X",[向量的加法],("ix-1.3-2","ix-1.3-7",)),
  ("X",[向量配置],("c19",)),
  ("X",[像与核],("s2.8",)),
  ("X",[线性方程的解],("s2.9","ix-3.2-2","s3.3",)),
  ("X",[线性无关],("s1.5","ix-1.5-1",)),
  ("X",[线性相关],("s1.5","ix-1.5-1",)),
  ("X",[线性映射],("s2.4","s2.5",)),
  ("X",[线性组合],("s1.4",)),
  ("X",[下确界],("s8.5","ix-8.5-1","ix-8.6-3",)),
  ("X",[楔积],("s19.3","ix-19.3-1","ix-19.3-2",)),
  ("X",[信号的掌握条件],("ix-32.4-1",)),
  ("X",[系数高度],("c11","ix-14.5-2",)),
  ("X",[选取次数],("s19.5",)),
  ("X",[旋转不变性],("ix-18.7-2",)),
  ("X",[虚拟谱代数],("ix-32.8-3","ix-32.8-4","ix-32.8-5",)),
  ("Y",[哑指标],("s1.6",)),
  ("Y",[移动下标],("s6.9",)),
  ("Y",[一阶极点],("ix-30.6-2","s30.7",)),
  ("Y",[映射],("ix-2.3-1",)),
  ("Y",[一致收敛],("s30.5","ix-30.5-1",)),
  ("Y",[一致收敛的反例],("s30.5",)),
  ("Y",[永格伦定理],("s21.7",)),
  ("Y",[有理数的处],("s14.4",)),
  ("Y",[有理数的高度],("s14.5","ix-14.5-2",)),
  ("Y",[有限处],("s17.3","ix-17.3-1",)),
  ("Y",[有限份数],("s13D.1",)),
  ("Y",[有限扩张],("s14.7",)),
  ("Y",[有限取等判据],("s13C.5",)),
  ("Y",[有限素数处的转移],("s16.8",)),
  ("Y",[有序数对],("ix-1.3-3",)),
  ("Y",[域的特征],("s32.6",)),
  ("Y",[域范数],("c15","ix-15.1-1",)),
  ("Y",[域迹],("ix-15.1-1","s15.2","ix-15.2-4",)),
  ("Y",[余弦下界],("s13A.5",)),
  ("Y",[余弦下界的取等],("s13A.9",)),
  ("Z",[张成空间],("s1.4","ix-1.4-1",)),
  ("Z",[张量],("s1.8","ix-1.8-1",)),
  ("Z",[张量的阶],("ix-1.8-1","s1.9",)),
  ("Z",[张量的双边作用],("s2.12","s3.5",)),
  ("Z",[张量的支集],("s12.5",)),
  ("Z",[张量积],("s1.7","s2.15","s3.6",)),
  ("Z",[张量积的范数],("ix-9.4-1",)),
  ("Z",[张量幂],("c8",)),
  ("Z",[张量幂消去常数],("s13A.8",)),
  ("Z",[张量网络],("c12","s12.2","s12.4",)),
  ("Z",[张量限制],("s2.13","ix-3.7-3","s6.5",)),
  ("Z",[张量展平],("s3.7","ix-3.7-2","ix-3.7-3",)),
  ("Z",[张量秩],("s13E.1","hitch","algorithm","s6.5",)),
  ("Z",[展平],("s3.7","ix-3.7-3",)),
  ("Z",[展平矩阵中的单位子矩阵],("s10.7","ix-10.7-2",)),
  ("Z",[整除位数],("s9.2","s12.11",)),
  ("Z",[整除误差],("c9","s9.2","s9.3",)),
  ("Z",[整除因子的提取],("s12.11",)),
  ("Z",[正交投影],("ix-10.3-3","s10.4",)),
  ("Z",[整数差的乘积],("s32.2","s32.3",)),
  ("Z",[整体谱值],("s17.5",)),
  ("Z",[秩分解],("s3.4",)),
  ("Z",[直和],("s2.15","s3.6","s7.3",)),
  ("Z",[直和的局部公式],("s17.8",)),
  ("Z",[直和与张量积的秩],("s3.6",)),
  ("Z",[直积],("ix-18.3-1",)),
  ("Z",[秩（矩阵）],("s3.3",)),
  ("Z",[直线投影],("s5.2",)),
  ("Z",[秩与核的维数],("s3.3","ix-3.3-1",)),
  ("Z",[中点平方不等式],("s13B.6",)),
  ("Z",[中间线的取值数],("s13D.3",)),
  ("Z",[中心标签张量],("s32.4",)),
  ("Z",[周期矩阵],("s27.6",)),
  ("Z",[逐段容量],("s13C.4",)),
  ("Z",[逐格误差],("s13A.3",)),
  ("Z",[转置],("s2.11","s2.12",)),
  ("Z",[逐格取迹],("ix-15.2-5","s15.4",)),
  ("Z",[准多项式上界],("ix-32.7-1",)),
  ("Z",[逐项最大范数],("s9.4",)),
  ("Z",[逐行线性],("s10.2","s10.8",)),
  ("Z",[主元],("ix-10.3-1","ix-10.3-2",)),
  ("Z",[子集],("s1.10","ix-1.10-1",)),
  ("Z",[子空间],("s3.2",)),
  ("Z",[子群],("ix-18.3-1",)),
  ("Z",[子式],("s10.3","ix-10.3-2",)),
  ("Z",[子式的整除下界],("s10.9","ix-10.9-1",)),
  ("Z",[自由指标],("s1.6",)),
  ("Z",[最大切割],("s13E.8",)),
  ("Z",[最大权基],("ix-19.1-1","s19.9","s19.10",)),
  ("Z",[最坏分配],("s12.14","ix-12.14-1","ix-12.14-2",)),
  ("Z",[最近的整倍数],("s9.3",)),
  ("Z",[最优集合点],("s13D.2",)),
  ("Z",[最优子簇],("s33.8",)),
  ("Z",[坐标],("s1.3","s1.5","s2.10",)),
  ("Z",[坐标空间],("ix-1.3-3","ix-1.3-5",)),
),letters:true)
]
