// ============================================================
// 超声测速专项 · 练习卷（八年级物理 · 声现象）
//
// 题型要点（写题时反复用到，别丢）：
//   · 图(b) 的横轴是【时间轴】，不是路程轴。所以要先把“格”换成“秒”：
//     由两次发射的间隔（P1→P2）定出每格多少秒，再回头量回声的间隔。
//   · 脉冲往返算出来的时间是“来回”的，距离必须除以 2：s = c·T_往返 / 2。
//   · 车速的时间分母要用【两次反射的时刻】之差，不是两次发射的时刻之差。
//     设发射间隔 T0、两次往返时间 T1、T2，反射时刻分别为 t1+T1/2、t1+T0+T2/2，
//     于是（靠近取减、远离取加）：
//         v = c (T1 - T2) / (2 T0 ∓ (T1 - T2))
//     只用比值 ΔT : T0，与“每格到底是几秒”无关——这是本类题最稳的算式。
//   · 图里只画题目条件：时间轴、四个脉冲、每格刻度；不画辅助线、不标答案。
//   · 本题的实测读数（用户从原卷核对）：P1 在第 0 格、n1 在第 3 格、
//     P2 在第 9 格、n2 在第 11 格 ⇒ 回声延迟 3 格、2 格，一格 0.1 s。
//     s1 = 51 m、s2 = 34 m、Δs = 17 m、Δt = 0.85 s、v = 20 m/s（选 A）。
//     若日后换图，只改 cetz 里四个 line 的 x 坐标和这组数字，结构不用动。
//
// 排版注意：Typst 把源码中的换行当成空格，中文句子中间断行会在渲染里留下空隙，
//   所以下面每个自然段都写成【一整行】，不要在句中断行。
//
// 版式沿用 junior-high-math 各练习卷：题干用 problem-box，图用 cetz.canvas，
// 作答区用 answer-lines(n)，试卷与答案之间一条细灰线。
//
// 编译：typst compile "超声测速(声现象)·练习卷.typ"
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.2"

#set document(title: [超声测速专项练习])

// ---- 选项 ----------------------------------------------------------
// 四列一行：table + auto 列，每列只取自然宽度；左缩进一个题号宽度与题干对齐。
#let choices(..items) = pad(
  left: 1.4em,
  table(
    columns: (auto,) * 4,
    column-gutter: 1.2em,
    row-gutter: 0.65em,
    inset: 0pt,
    stroke: none,
    align: left,
    ..items.pos().map(it => block(par(leading: 0.93em, it))),
  ),
)

// ---- 作答区 --------------------------------------------------------
// 固定行高的横线（不用 1fr，避免某题把整页撑满、把后面的题挤到下一页）。
#let answer-lines(n, gap: 1.75em) = {
  v(0.5em, weak: true)
  for _ in range(n) {
    block(width: 100%, height: gap)[#align(bottom)[#line(length: 100%, stroke: 0.4pt + rgb("#c9c9c9"))]]
  }
}

// 答案区公式密、行距大时会溢出到第 5 页，且错解表一被拆开就很难看。
// 这里把独立公式的上下留白从模板的 1em 收到 0.6em（只影响本文件的块级公式间距，
// 不动字号、不动公式编号）。
#show math.equation.where(block: true): set block(above: 0.6em, below: 0.6em)

// 答案里的关键理由（灰色小字括注）
#let why(body) = text(size: 10.5pt, fill: luma(90))[#h(0.2em)（#body）]

#template(
  heading2-align: left,
  first-line-indent: 2em,
  page-footer: "第 1 页",
  equation-numbering: none,
  reset-page: true,
)[
  = 超声测速专项 · 练习卷

  #align(right)[
    #text(size: 0.75em)[姓名 #box(width: 5em, stroke: (bottom: .5pt)) #h(1.5em) 用时 #box(width: 3em, stroke: (bottom: .5pt))]
  ]
  #v(-0.2em)

  #text(size: 0.85em, fill: rgb("#555555"))[测速仪发出的是很短的一串超声波脉冲，脉冲遇到车被反射回来，仪器记下“发出”和“收回”两个时刻。这类题的图都是*时间轴*：横轴表示时间，脉冲向上、回声向下。所以第一步永远是——先由图上的格数换出“一格是多少秒”，再把回声的间隔折成时间；距离记得除以 2（脉冲走的是来回）。]

  == 一、典型题（两次回声相差一格）

  #problem-box[
    *1．* 为了监测汽车是否超速，交通部门常用超声测速仪。测速仪向行驶中的汽车发射超声波脉冲，脉冲遇到汽车后被反射回来，测速仪记下脉冲的发出时刻和返回时刻。测速仪匀速扫描，图 1 中 $P_1$、$P_2$ 是测速仪第一次和第二次发射的脉冲，$n_1$、$n_2$ 是相应的回声。已知两次超声信号 $P_1$、$P_2$ 的时间间隔为 $0.9 upright("s")$，超声波在空气中的传播速度为 $340 upright("m/s")$。则汽车的速度约为（#h(2em)）
  ]

  #align(center)[#text(size: 0.9em)[图 1　测速仪发出脉冲与收到回声的时间轴]]
  #v(-0.3em)
  #align(center)[
    #cetz.canvas(length: 1.05cm, {
      import cetz.draw: *
      let ink = rgb("#333333")
      // 时间轴
      line((-0.7, 0), (12.4, 0), stroke: (paint: ink, thickness: .8pt), mark: (end: ">"))
      // 每小格一条刻度：0…12 格
      for i in range(0, 13) {
        line((i, 0), (i, -0.13), stroke: (paint: ink, thickness: .5pt))
      }
      // 发射脉冲（向上）：P1 在第 0 格，P2 在第 9 格
      line((0, 0), (0, 1.05), stroke: (paint: rgb("#1f4e79"), thickness: 1.2pt))
      line((9, 0), (9, 1.05), stroke: (paint: rgb("#1f4e79"), thickness: 1.2pt))
      // 回声（向下）：n1 在 P1 之后 3 格，n2 在 P2 之后 2 格（即落在第 3 格、第 11 格）
      line((3, 0), (3, -1.05), stroke: (paint: rgb("#7f1d1d"), thickness: 1.2pt))
      line((11, 0), (11, -1.05), stroke: (paint: rgb("#7f1d1d"), thickness: 1.2pt))
      content((0, 1.22), $P_1$, anchor: "south")
      content((9, 1.22), $P_2$, anchor: "south")
      content((3, -1.2), $n_1$, anchor: "north")
      content((11, -1.2), $n_2$, anchor: "north")
      content((12.5, 0), [时间], anchor: "west")
    })
  ]
  #v(0.4em)

  #choices(
    [A. $20 upright("m/s")$],
    [B. $30 upright("m/s")$],
    [C. $40 upright("m/s")$],
    [D. $50 upright("m/s")$],
  )

  #answer-lines(9)

  #pagebreak()

  == 二、变式练习

  #problem-box[
    *2．* 仍用图 1 的时间轴。若某次测量中，回声 $n_1$、$n_2$ 分别落在 $P_1$、$P_2$ 之后第 4 格和第 1 格（两次发射的间隔仍为 $0.9 upright("s")$），超声波速度仍取 $340 upright("m/s")$。求此时汽车的速度。（先判断车在靠近还是远离）
  ]
  #v(0.2em)
  #answer-lines(7)

  #v(0.4em)

  #problem-box[
    *3．* 某次测量中，测速仪两次发射脉冲的时间间隔为 $0.9 upright("s")$，两次收到的回声分别在发射后 $0.20 upright("s")$ 和 $0.40 upright("s")$ 到达。已知汽车在*远离*测速仪做匀速直线运动，超声波速度取 $340 upright("m/s")$。求汽车的速度。
  ]
  #v(0.2em)
  #answer-lines(7)

  #pagebreak()

  // 试卷与答案之间用一条细灰线分隔（与各练习卷一致）
  #line(length: 100%, stroke: 0.5pt + gray)

  = 参考答案与解析

  == 一、典型题

  *1．A（$20 upright("m/s")$）*

  由图 1：$P_1$ 到 $P_2$ 共 9 格、时间 $0.9 upright("s")$，所以一格 $t_0 = 0.9 upright("s") slash 9 = 0.1 upright("s")$。

  第一次：$P_1$ 与 $n_1$ 相隔 3 格，脉冲往返用时 $T_1 = 3 times 0.1 = 0.3 upright("s")$，单程 $0.15 upright("s")$：

  $ s_1 = c T_1 / 2 = 340 times 0.15 = 51 upright("m") $

  第二次：$P_2$ 与 $n_2$ 相隔 2 格，往返 $T_2 = 2 times 0.1 = 0.2 upright("s")$，单程 $0.1 upright("s")$：

  $ s_2 = c T_2 / 2 = 340 times 0.1 = 34 upright("m") $

  回声来得一次比一次快，说明车在*靠近*测速仪，两次反射之间车走过

  $ Delta s = s_1 - s_2 = 51 - 34 = 17 upright("m") $

  时间间隔要取*两次反射的时刻*（不是两次发射的时刻）：

  - 第一次反射：$P_1$ 后 $T_1 \/ 2 = 0.15 upright("s")$；
  - 第二次反射：$P_2$ 后 $T_2 \/ 2 = 0.1 upright("s")$，即 $P_1$ 后 $0.9 + 0.1 = 1.0 upright("s")$。

  $ Delta t = 1.0 - 0.15 = 0.85 upright("s") $

  $ v = (Delta s) / (Delta t) = 17 / 0.85 = 20 upright("m/s") $

  答：汽车的速度约为 $20 upright("m/s")$，选 A。

  #v(0.2em)
  #text(size: 0.95em, fill: luma(80))[备注：也可直接套一般式，$v = c Delta T \/ (2 T_0 - Delta T) = 340 times 0.1 \/ 1.7 = 20 upright("m/s")$。结果只取决于“回声差 1 格、发射差 9 格”这个比值，与每格究竟几秒无关。]

  *四个常见错解（对着选项找错因）*

  #block(breakable: false, table(
    columns: (auto, auto, 1fr),
    inset: (x: 6pt, y: 4pt),
    stroke: 0.4pt + luma(190),
    align: (left, left, left),
    table.header([错解], [得到], [错在哪]),
    [$17 \/ 0.9$], [$18.9 upright("m/s")$], [时间用了两次*发射*的间隔，而车走完 $Delta s$ 实际用了 $0.85 upright("s")$],
    [往返不折半], [$40 upright("m/s")$（C）], [把往返时间当成单程，$s$ 变成 $102$、$68$，$Delta s = 102 - 68 = 34$，$34 \/ 0.85 = 40$——正是选项 C 的陷阱],
    [拿第一次的单程距离当位移], [$51 \/ 0.85 = 60 upright("m/s")$], [车走过的是两次反射之间的*距离差* $Delta s = 17 upright("m")$，不是第一次的 $51 upright("m")$],
    [把往返时间之差当时间间隔], [$17 \/ 0.1 = 170 upright("m/s")$], [两次*反射*的时刻相差 $0.85 upright("s")$；$Delta T = 0.1 upright("s")$ 只是往返时间之差，直接用太小了],
  ))

  == 二、变式练习

  *2．* 回声的延迟由 4 格缩短到 1 格，$n_2$ 比 $n_1$ 来得更早，说明车在*靠近*测速仪。仍是一格 $t_0 = 0.1 upright("s")$：

  $ T_1 = 0.4 upright("s"), quad T_2 = 0.1 upright("s"), quad Delta T = 0.3 upright("s") $

  $ s_1 = 340 times 0.2 = 68 upright("m"), quad s_2 = 340 times 0.05 = 17 upright("m") $

  $ Delta s = 68 - 17 = 51 upright("m") $

  反射时刻：$P_1$ 后 $0.2 upright("s")$、$P_2$ 后 $0.05 upright("s")$，故

  $ Delta t = (0.9 + 0.05) - 0.2 = 0.75 upright("s") $

  $ v = (Delta s) / (Delta t) = 51 / 0.75 = 68 upright("m/s") $

  #why[套一般式更快：$v = c Delta T \/ (2 T_0 - Delta T) = 340 times 0.3 \/ (1.8 - 0.3) = 68 upright("m/s")$，与上式一致；$68 upright("m/s") = 244.8 upright("km/h")$，已是超速]

  *3．* 车在远离，回声一次比一次晚到，两次反射的时刻之差要把“晚到”的那部分算进去：

  $ s_1 = c T_1 / 2 = 340 times 0.10 = 34 upright("m") $

  $ s_2 = c T_2 / 2 = 340 times 0.20 = 68 upright("m") $

  $ Delta s = 68 - 34 = 34 upright("m") $

  反射时刻：$P_1$ 后 $0.10 upright("s")$、$P_2$ 后 $0.20 upright("s")$，即 $P_1$ 后 $1.1 upright("s")$：

  $ Delta t = 1.1 - 0.10 = 1.0 upright("s") $

  $ v = (Delta s) / (Delta t) = 34 / 1.0 = 34 upright("m/s") $

  #why[远离时一般式分母改成“加”：$v = c Delta T \/ (2 T_0 + Delta T) = 340 times 0.2 \/ 2.0 = 34 upright("m/s")$。与第 2 题对比着看：回声间隔都是“变大”，但靠近时 $Delta t$ 比 $T_0$ 短、远离时比 $T_0$ 长，所以不能只看回声间隔变大还是变小就下结论，要把两次反射的时刻都写出来]

  == 三、方法小结

  三步走：*① 定格*——由 $P_1 P_2$ 的格数与给出的时间求出 $t_0$，回声的间隔直接读格数乘 $t_0$；*② 折半*——$s = c T_"往返" \/ 2$，两段距离相减得 $Delta s$；*③ 时间用反射时刻*——$Delta t = (t_(P 2) + T_2 \/ 2) - (t_(P 1) + T_1 \/ 2)$，别拿两次发射的间隔当分母。

  合成一体式（$Delta T = |T_1 - T_2|$，靠近取减、远离取加）为 $v = c Delta T \/ (2 T_0 minus.plus Delta T)$。最后一句话：回声越来越*快* → 车在靠近；越来越*慢* → 车在远离。
]
