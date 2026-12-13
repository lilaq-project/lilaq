#set page(width: auto, height: auto, margin: 1pt)

#import "../template.typ": *
#show: minimal


#show: lq.set-diagram(
  margin: 5%,
  height: 4cm,
  width: 6cm,
)


// only screen coordinates
#lq.diagram(
  lq.ellipse(
    50%,
    50%,
    width: 20%,
    height: 20%,
    align: center + horizon,
  ),
  lq.ellipse(
    50%,
    50%,
    width: 20%,
    height: 20%,
    align: left + bottom,
    stroke: red,
  ),
  lq.ellipse(
    50%,
    50%,
    width: 20%,
    height: 20%,
    angle: 45deg,
    stroke: red,
  ),
  lq.ellipse(
    .5cm,
    .5cm,
    width: 2cm,
    height: 1cm,
    align: left + top,
    stroke: red,
  ),
  lq.ellipse(
    .5cm,
    .5cm,
    width: 2cm,
    height: 1cm,
    angle: -45deg,
    fill: blue,
    stroke: red,
  ),
)

#pagebreak()

// mixed coordinate types
#lq.diagram(
  xlim: (0, 1),
  ylim: (0, 1),
  lq.ellipse(
    0.2,
    0.4,
    width: 1cm,
    height: 2cm,
    [hi],
  ),
  lq.ellipse(
    0.7,
    0.5,
    [hello],
  ),
)

#pagebreak()

// only data coordinates
#lq.diagram(
  xlim: (0, 6),
  lq.ellipse(
    4,
    2,
    width: 2,
    height: 2,
  ),
  lq.ellipse(
    2,
    -1,
    width: 1,
    height: 1,
    align: bottom + left,
  ),
  lq.ellipse(
    1,
    2,
    width: 10,
    height: 2,
  ),
  // check angle with pythagorian triple
  lq.ellipse(
    1,
    2,
    width: 10,
    height: 2,
    angle: calc.atan(3 / 4),
  ),
)

#pagebreak()

// nonlinear axis
#lq.diagram(
  yscale: "log",
  lq.ellipse(
    8,
    2,
    width: 2,
    height: 2,
  ),
  lq.ellipse(
    4,
    1,
    width: 1,
    height: 1,
    align: bottom + left,
  ),
  lq.ellipse(
    6,
    4,
    width: 10,
    height: 2,
  ),
  // check angle with pythagorian triple
  lq.ellipse(
    6,
    4,
    width: 10,
    height: 2,
    angle: calc.atan(3 / 4),
  ),
)

#pagebreak()

// check limit computation
#lq.diagram(
  yscale: "log",
  lq.ellipse(
    40,
    11,
    width: 20,
    height: 10,
    angle: 45deg,
    align: center + horizon,
    stroke: red,
  ),
)


#pagebreak()

// nonlinear scale
#lq.diagram(
  xscale: "log",
  yscale: "log",
  xlim: (1, 3),
  ylim: (1, 3),
  lq.ellipse(2, 2, width: 1, height: 1.5),
)

#pagebreak()

// Only ratio or length coordinates
#lq.diagram(
  xlim: (0, 3),
  ylim: (0, 3),
  lq.ellipse(20%, 20%, width: 60%, height: 60%, align: top + left),
  lq.ellipse(50%, 20%, width: 60%, height: 10%, align: bottom),
  lq.ellipse(3cm, 2cm, width: 1cm, height: 1cm, align: top + left),
  lq.ellipse(3cm, 2cm, width: 1cm, height: 1cm, align: right),
)


#pagebreak()

// Datetime coordinates and duration dimensions
#lq.diagram(
  xlim: (
    datetime(year: 0, month: 1, day: 2),
    datetime(year: 0, month: 1, day: 5),
  ),
  ylim: (
    datetime(year: 0, month: 1, day: 1),
    datetime(year: 0, month: 1, day: 5),
  ),
  lq.ellipse(
    datetime(year: 0, month: 1, day: 3),
    datetime(year: 0, month: 1, day: 2),
    width: duration(hours: 24),
    height: duration(hours: 48),
    align: bottom + left,
  ),
)

#pagebreak()


#let ellipse1 = lq.ellipse.with(
  25%,
  50%,
  width: 25%,
  height: -25%,
  fill: gradient.linear(..color.map.icefire, angle: 0deg).sharp(3),
  box(width: 1em, height: 1em, fill: gray),
  align: top + left,
)

#let ellipse2 = lq.ellipse.with(
  75%,
  50%,
  width: 25%,
  height: -25%,
  fill: gradient.linear(..color.map.icefire, angle: 90deg).sharp(3),
  box(width: 1em, height: 1em, fill: gray),
  align: top + left,
)

#lq.diagram(
  xlim: (0, 4),
  ylim: (0, 2),
  yaxis: (inverted: true),
  ellipse1(width: 25%, height: -50%),
  ellipse1(width: 25%, height: 50%),
  ellipse1(width: -25%, height: 50%),
  ellipse1(width: -25%, height: -50%),
  ellipse2(width: 25%, height: -50%),
  ellipse2(width: 25%, height: 50%),
  ellipse2(width: -25%, height: 50%),
  ellipse2(width: -25%, height: -50%),
)
