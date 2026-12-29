#import "snippets/note.typ": *
#show: template.with("DIP", depth: 2)

#pagebreak()

= INTRO

/ Radiance: total amount of energy
/ Luminance (lm): the amount of energy an observer perceives from a light source
/ Brightness: a subjective descriptor of light perception that is impossible to
  measure. It embodies the achromatic notion of intensity and one of the key factors
  in describing color sensation.
/ Spatial resolution: A measure of the smallest discernible detail in an image stated
  with line pairs per unit distance, dots (pixels) per unit distance, dots per inch
  (dpi)
/ Intensity resolution: The smallest discernible change in intensity level stated
  with 8 bits, 12 bits, 16 bits, etc.

== Image processing System Steps

+ Image acquisition
+ Image Enhancement
+ Image Restoration
+ Color image processing
+ Wavelets and Multiresolution Processing
+ Compression
+ Morphological processing
+ Segmentation
+ Object Recognition
+ Representation and Description

#pagebreak()

= PIXEL RELATIONS

#let n4 = $N_4 (p)$
#let nd = $N_D (p)$
#let n8 = $N_8 (p)$

== Neighbors of a pixel p at coordinates (x,y)

/ 4 neighbors #n4:
  - $(x-1, y)$
  - $(x+1, y)$
  - $(x, y-1)$
  - $(x, y+1)$
/ 4 diagonal neighbors #nd:
  - $(x+1, y+1)$
  - $(x+1, y-1)$
  - $(x-1, y+1)$
  - $(x-1, y-1)$
/ 8 neighbors #n8:
  $= n4 union nd$

== Adjacency

Let $V$ be the set of intensity values

/ 4-adjacency: $q in n4$
/ 8-adjacency: $q in n8$
/ m-adjacency:
  - $q in n4$, or
  - $q in nd and N_4(p) inter N_4(q) inter V = emptyset$

/ Connected Component: Connected component in a graph refers to a group of vertices
  that are connected to each other through edges, but not connected to other vertices
  outside the group. eg:

  #grid(
    gutter: 30pt,
    columns: 2,
    $
      mat(
        1, 1, 1, 0, 0, 0;
        1, 1, 1, 0, 0, 0;
        1, 1, 1, 0, 0, 0;
        0, 0, 0, 1, 1, 1;
        0, 0, 0, 1, 1, 1;
        0, 0, 0, 1, 1, 1;
      )
    $,
    align(horizon)[
      - 4-point $=>$ there are 2 components

      - 8-point $=>$ there is 1 component
    ],
  )



== Path

/ 4-path: $q in n4$
/ 8-path: $q in n8$
/ m-path:
  - $q in n4$, or
  - $q in nd and N_4(p) inter N_4(q) inter V = emptyset$

== Distance Measures

/ Euclidean Distance: $D_e (p,q) = sqrt((x-s)^2 + (y-t)^2)$
/ City Block Distance: $D_4 (p,q) = |x-s| + |y-t|$
/ Chess Board Distance: $D_8 (p,q) = max(|x-s|, |y-t|)$

#let distance-matrix(type) = {
  let n = 15
  let center = calc.floor(n / 2)
  let nums = range(n)
    .map(r => {
      range(n).map(c => {
        let dx = calc.abs(c - center)
        let dy = calc.abs(r - center)

        if type == "euclidean" {
          dx * dx + dy * dy
        } else if type == "city" {
          (dx + dy)
        } else if type == "chessboard" {
          (calc.max(dx, dy))
        } else {
          panic("Unknown type. Use 'euclidean', 'city', or 'chessboard'.")
        }
      })
    })
    .flatten()
  table(
    columns: n,
    stroke: 0pt,
    ..nums.map(x => table.cell(
      [],
      fill: color.map.coolwarm.at((calc.floor((x / calc.max(..nums)) * 255))),
    ))
  )
}

#grid(
  columns: 3,
  column-gutter: 1fr,
  row-gutter: 6pt,

  "EUCLIDEAN", "CITY", "CHESSBOARD",

  distance-matrix("euclidean"),
  distance-matrix("city"),
  distance-matrix("chessboard"),
)

#pagebreak()

= OPERATIONS

#grid(
  columns: 2,
  gutter: 140pt,
  [
    / sum: \ $f(x,y) + g(x,y)$
    / difference: \ $f(x,y) – g(x,y)$
    / product: \ $f(x,y) times g(x,y)$
    / division: \ $f(x,y) div g(x,y)$ #v(10pt)
  ],

  [
    / array product: \

      $mat(
        a_(1 1) b_(1 1), dots, a_(1n) b_(1n);
        dots.v, dots.down, dots.v;
        a_(m 1) b_(m 1), dots, a_(m n) b_(m n)
      )$

    / matrix product: \

      $mat(
        a_(1 1) b_(1 1) + a_(2 1) b_(2 1), dots;
        dots.v, dots.down;
      )$

    / $A union B$: \
      ${ max(a, b) | a in A, b in B }$
  ],
)#pagebreak()

= INTENSITY TRANSFORMATION

/ Negative: $s = L - 1 - r$
  - Dark regions become bright and bright regions become dark, helping reveal hidden
    details in low-intensity areas.
/ Log: $s = c log(1 + r)$
  - $c$ is a scaling constant.
  - It maps a narrow range of dark pixel values to a wider range, improving
    visibility in low-light areas.
/ Power-Law (gamma): $s = c r^gamma$
  - $c$ is a constant and $gamma$ controls the brightness of the output image
  - Values of $gamma<1$ brighten the image, while values of $γ>1$ darken the image.
/ Piecewise-Linear: $(I_"max" - I_"min") slash (I_"max" + I_"min")$
  - Contrast stretching increases the difference between dark and bright regions,
    making image features more distinguishable.
  - The transformation preserves the relative ordering of pixel intensities while
    expanding their range.

#img("assets/intensity_transformations.svg")

#pagebreak()

= HISTOGRAM EQUALIZATION

Histogram equalization is an image processing technique used to improve the contrast
of an image by spreading out its most frequent intensity values. If an image is
washed out, too dark, or overly bright, its pixel intensities are typically bunched
into a narrow range. Histogram equalization stretches that range across the full
spectrum, making details in both the shadows and highlights easier to see.

Mathematically, it works by transforming the image's pixel distribution so that its
Cumulative Distribution Function (CDF) becomes approximately linear.

== Steps

+ / Compute the Histogram: Count number of pixels ($n_k$) that have intensity level
    $k$
+ / Calculate the Probability Mass Function (PMF): Normalize the histogram by
    dividing each intensity count by the total number of pixels $N$ to find the
    probability of each intensity occurring:
    $ P_k = n_k / N $
+ / Compute the Cumulative Distribution Function (CDF): Calculate the running sum of
    the probabilities up to each intensity level $k$:
    $ "CDF"(k)= sum_(j = 0)^k P_j = P_0 + P_1 + dots + P_k $
+ / Map to New Intensity Levels: Multiply the CDF value for each intensity level by
    the maximum possible intensity ($255$) and round to the nearest integer:
    $ k_"new" = 255 * "CDF"(k) $
+ / Replace Pixel Values: Go through the original image and replace every pixel that
    had intensity $k$ with its newly computed intensity $k_"new"$.

#grid(
  columns: 2,
  gutter: 1fr,
  [== Pros
    - Reveals hidden details in shadows and highlights
    - Easy to run (no input needed)
    - Fast and computationally lightweight
    - Good preprocessing step for computer vision
  ],
  [== Cons
    - Over-amplifying noise
    - Doesn't work on color images
  ],
)

#img("assets/hist.svg")

#pagebreak()

= BIT-PLANE SLICING

Bit-plane slicing is an image processing technique that highlights the contribution
of specific bits to the total appearance of a digital image. Instead of looking at a
pixel's overall brightness value as a single number, you decompose an $n$-bit image
into $n$ separate 1-bit (binary) images one for each bit position.

$I_"new" (x,y) = (I(x,y) >> k) med \& 1$

== Applications

/ Image Compression: Since the lower bit-planes (0--3) contribute very little to how
  the human eye perceives an image, you can often reconstruct a recognizable version
  using only the top 4 bit-planes (planes 4--7), cutting the raw bit-depth storage in
  half.
/ Steganography (Data Hiding): Because changing the LSB (Bit-plane 0) only alters a
  pixel's brightness by $plus.minus 1$ out of $255$ secret messages, metadata, or
  watermarks are commonly hidden inside bit-plane 0.
/ Image Analysis & Thresholding: Examining the MSB plane provides an instant,
  parameter-free binary segmentation of the image's brightest and darkest regions
  (equivalent to thresholding at intensity $128$).

#img("assets/bit.svg")

#pagebreak()

= SALT AND PEPPER NOISE

Salt and pepper noise (also called impulse noise) is a type of digital image
distortion characterized by sparsely scattered, randomly occurring pure white and
pure black pixels resembling grains of salt and pepper sprinkled over an image. In an
8-bit grayscale image, corrupted pixels are forced to the extreme minimum (0,
black/"pepper") or extreme maximum (255, white/"salt"), while the remaining pixels
are left untouched.

#img("assets/grain.jpg", width: 50%)

#grid(
  columns: 2,
  gutter: 1fr,
  [== Causes
    - Transmission errors
    - Analog-to-digital conversion errors
    - Faulty camera sensors
    - Memory or storage corruption
    - Sudden electronic disturbances
  ],
  [== Fixes
    - Median Filter (Standard Fix)
    - Adaptive Median Filter
    - Rank-Order Filters
    - Morphological Filtering
    - Deep Learning Denoising
    - Dark-Frame / Dead-Pixel Calibration
  ],
)

== Filter effect

/ Mean Filter: _Poor_. The extreme $0$ or $255$ pulls the average sharply up or down,
  turning a crisp dot into a blurry smudge while softening the whole image.
/ Median Filter: _Excellent_. Extreme outliers always land at the very ends of the
  sorted list and get discarded, leaving edges sharp and untouched.

#pagebreak()

= AFFINE

#image("assets/affine.svg")

#pagebreak()

= SPACIAL AND FREQUENCY DOMAIN

The spatial domain and frequency domain are two complementary ways of representing
and processing a digital image. The spatial domain works directly on pixel locations
and intensities, whereas the frequency domain represents the image by how rapidly
those pixel intensities change across space.

== Spatial Domain (Pixel Space)

In the spatial domain, an image is represented directly as a 2D grid of pixels
$f(x,y)$, where $(x,y)$ are spatial coordinates and $f$ is the brightness or color
value at that exact point. Operations modify pixel values directly using either
single-pixel formulas or local neighborhoods (kernels).

/ Point operations: Adjust pixels individually based on intensity alone (eg:
  brightness adjustment, contrast stretching, gamma correction, thresholding).
/ Neighborhood (spatial filtering) operations: Slide a small matrix (kernel) across
  the image and compute a weighted sum of neighboring pixels (eg: Gaussian blur,
  median filtering for salt-and-pepper noise, Sobel edge detection).
/ Mathematical form: $g(x,y)= T[f(x,y)]$, where $T$ is an operator defined over a
  neighborhood of $(x,y)$.

== Frequency Domain (Spectral Space)

In the frequency domain, an image is decomposed into a sum of 2D sinusoidal waves of
varying frequencies, amplitudes, and orientations typically via the 2D Discrete
Fourier Transform (DFT) or Discrete Cosine Transform (DCT). Instead of showing where
a pixel is, the spectrum shows how fast intensity transitions occur:

- Low frequencies (usually centered in a shifted spectrum) correspond to smooth,
  slowly varying regions such as backgrounds, gradual lighting, and overall shapes.
- High frequencies (toward the outer edges of the spectrum) correspond to rapid
  intensity transitions such as sharp edges, fine textures, and random noise.
- Processing workflow: Transform the image to the frequency domain $F(u,v)$, multiply
  by a filter transfer function $H(u,v)$ (low-pass, high-pass, or notch), and apply
  the inverse transform back to pixels.

== Differences

#table(
  columns: (20%, auto, auto),
  [BASIS], [SPATIAL DOMAIN], [FREQUENCY DOMAIN],

  [Representation],
  [2D matrix of pixel intensities $f(x,y)$],
  [2D spectrum of frequency components $F(u,v)$],

  [Core Mechanism],
  [Direct pixel math and spatial convolution],
  [Spectral multiplication after Fourier/DCT transform],

  [Local vs. Global],
  [Local: each output pixel depends only on a small nearby window],
  [Global: every frequency coefficient is influenced by all pixels in the image],

  [Speed for Large Filters],
  [Slow when kernel size is large $O(N^2 K^2)$],
  [Fast via FFT, independent of filter size $O(N^2 log(N))$],

  [Best Use Cases],
  [Thresholding, contrast stretching, morphological ops, small-kernel edge/blur
    filters],
  [Removing periodic noise (notch filters), compression (JPEG DCT), large-kernel
    convolutions, watermark embedding],
)

#pagebreak()

= SPACIAL FILTERING

== Correlation and Convolution

Spatial correlation and spatial convolution are the two fundamental sliding-window
operations used in digital image processing for filtering, feature extraction, and
template matching. Both slide a small matrix (called a kernel, filter, or mask)
across an image, computing a weighted sum of pixel neighborhoods at each position.
The sole difference between them is whether the kernel is rotated by $180^degree$
before multiplying.

#let correlation = [#h(2pt)󰓒#h(5pt)]
#let convolution = [#h(2pt)󰓎#h(5pt)]

/ Spatial Correlation:
  Correlation measures the similarity between a filter kernel and local regions of an
  image. You place the center of the kernel directly over each pixel $(x,y)$,
  multiply overlapping elements in-place, and sum the products. \
  For an image $f(x,y)$ and a kernel $w$ of size $m times n$ (where $m = 2 a + 1$ and
  $n = 2 b + 1$):

  $ (w correlation f)(x,y)= sum_(s = - a)^a sum_(t = - b)^b w(s,t)f(x + s,y + t) $

  / Primary Use: Template matching and pattern detection, where you want to find
    where a specific unrotated shape or intensity pattern appears in an image.

/ Spatial Convolution:
  Convolution performs the exact same sliding-window multiply-and-accumulate
  operation, except the kernel is rotated by $180^degree$ (flipped both horizontally
  and vertically) prior to sliding over the image.

  $ (w convolution f)(x,y)= sum_(s = - a)^a sum_(t = - b)^b w(s,t)f(x - s,y - t) $

  / Primary Use: Linear shift-invariant (LSI) filtering (such as Gaussian blurring,
    sharpening, and edge detection) because convolution satisfies key algebraic
    properties needed for system analysis and frequency-domain processing.

#table(
  columns: (18%, auto, auto),
  [Feature],
  [Spatial Correlation ($w correlation f$)],
  [Spatial Convolution ($w convolution f$)],

  [Kernel Orientation],
  [Unchanged (aligned directly with image)],
  [Rotated by $180^degree$ (flipped horizontally & vertically)],

  [Index Offsets], [$f(x + s,y + t)$], [$f(x - s,y - t)$],

  [Commutative?],
  [No ($w correlation f != f correlation w$)],
  [Yes ($w convolution f = f convolution w$)],

  [Associative?], [No], [Yes ($(w_1 w_2)f = w_1(w_2 f)$)],
  [Convolution Theorem],
  [Requires conjugating one transform in Fourier domain],
  [Maps directly to element-wise multiplication in Fourier domain],

  [Typical Applications],
  [Template matching, cross-correlation tracking],
  [Smoothing, edge detection, image restoration],
)

== Linear and Non-Linear

/ Linear Spatial Filters: A spatial filter is linear if the output pixel value is a
  weighted sum (linear combination) of the pixel intensities inside the filter
  window. Both spatial correlation and spatial convolution are linear filtering
  operations. \ Examples:
  - Box (Averaging) Filter
  - Gaussian Filter
  - Sobel / Prewitt / Laplacian Filters

/ Non-Linear Spatial Filters: A spatial filter is non-linear if the output pixel is
  computed through any operation other than a linear combination of neighborhood
  intensities typically involving sorting (order statistics), comparisons,
  minimum/maximum selection, or conditional logic. \ Examples:
  - Median Filter
  - Min and Max Filters (Morphological Erosion / Dilation)
  - Bilateral Filter
  - Alpha-Trimmed Mean Filter

#table(
  columns: (25%, auto, auto),
  [Property], [Linear Spatial Filters], [Non-Linear Spatial Filters],

  [Core Operation],
  [Weighted sum (correlation / convolution)],
  [Sorting, ranking, min/max, conditional weights],

  [Superposition H($a f_1+b f_2$)], [Holds], [Does not hold],
  [Represented by a Kernel Matrix?], [Yes], [No],
  [Frequency-Domain Equivalent],
  [Direct multiplication via Fourier Transform],
  [None (no single transfer function)],

  [Effect on Sharp Edges],
  [Tends to blur edges during smoothing],
  [Can preserve sharp edges while smoothing],

  [Impulse (Salt-and-Pepper) Noise],
  [Smears spikes into surrounding pixels],
  [Removes outliers cleanly (eg: median filter)],

  [Computational Cost],
  [Fast (separable kernels, FFT acceleration)],
  [Generally slower (requires sorting or per-pixel logic)],
)

#pagebreak()

= SMOOTHING FILTERS

== Linear Smoothing Filters

Standard average (box/mean) smoothing and weighted average smoothing are linear
spatial filters that replace each pixel with a linear combination of its neighboring
pixels. The difference lies in how much influence each neighbor gets based on its
position.

/ Standard Average (Mean / Box) Smoothing: In standard average smoothing, every pixel
  inside the filter window contributes equally to the output, regardless of how far
  it is from the center pixel.
  $
    g(x,y)= 1 / (m dot n) sum_(s = - a)^a sum_(t = - b)^b I(x + s,y + t),
    K_"mean" = frac(1, 9) mat(1, 1, 1; 1, 1, 1; 1, 1, 1)
  $

/ Weighted Average Smoothing: In weighted average smoothing, pixels closer to the
  center of the window receive higher weights, while pixels near the edges of the
  window receive smaller weights. This reduces blurring across edges and avoids
  directional artifacts.
  $
    g(x,y) = display(sum_(s = - a)^a sum_(t = - b)^b w(s,t) dot I(x + s,y + t)) / display(sum_(s = - a)^a sum_(t = - b)^b w(s,t)),
    K_"mean" = frac(1, 16) mat(1, 2, 1; 2, 4, 2; 1, 2, 1)
  $

  / Gaussian Weighted Kernel: Derives weights from the 2D Gaussian function ,
    producing smooth, circularly symmetric falloff controlled by the standard
    deviation $sigma$.
    $ w(s,t) = e^(-(s^2 + t^2) / (2 sigma^2)) $

#table(
  columns: 3,
  [Property], [Standard Average (Mean)], [Weighted Average],

  [Weight distribution],
  [Uniform; $w(s,t)= 1$],
  [Non-uniform; highest at center, decaying outward],

  [Normalization],
  [Divided by pixel count; $m dot n$],
  [Divided by sum of weights; $sum w(s,t)$],

  [Edge preservation],
  [Lower; blurs edges aggressively],
  [Better; center pixel dominates the output],

  [Visual artifacts], [Can produce boxy/ringing patterns], [Smooth, natural falloff],

  [Computation],
  [Very fast (uniform operations)],
  [Slightly higher multiply-accumulate cost (still fast when separable)],
)

== Non-Linear Smoothing Filters

Unlike linear smoothing filters (mean and weighted average) that compute a weighted
sum of neighbor intensities, non-linear smoothing filters (specifically
order-statistic filters) rank (sort) the pixel intensities inside the neighborhood
window $S_(x y)$ and select a value based on its rank order.

Because they select an actual existing intensity value from the neighborhood rather
than blending values together, they do not introduce new intermediate grayscale
values and avoid smearing sharp edges.

/ Median Filter: The median filter replaces the center pixel with the middle value of
  all sorted pixel intensities inside the neighborhood. Extreme bright or dark
  outliers (such as isolated white or black pixels) sit at the very ends of the
  sorted list and are ignored. Meanwhile, step edges remain intact because sorting
  preserves the transition boundary without averaging across it.
  - Best for Removing salt-and-pepper (impulse) noise while keeping object edges
    sharp.
  - But can round off sharp thin corners or erase fine 1-pixel-wide lines if the
    window is too large.

/ Max Filter: The max filter replaces the center pixel with the brightest value
  inside the neighborhood. Expands bright regions and shrinks dark regions
  (equivalent to dilation).
  - Best for Finding the brightest points in an image or removing isolated pepper
    noise (dark specks on a bright background).
  - But amplifies bright outliers ("salt" noise) and thickens bright structures.

/ Min Filter: The min filter replaces the center pixel with the darkest value inside
  the neighborhood. Expands dark regions and shrinks bright regions (equivalent to
  erosion).
  - Best for Finding the darkest points in an image or removing isolated salt noise
    (bright white specks on a dark background).
  - But amplifies dark outliers ("pepper" noise) and erodes thin bright features.

== Summary Comparison

#table(
  columns: (18%, auto, auto, auto),
  [Property], [Median], [Max], [Min],
  [Selected Rank], [Middle ($(N + 1) slash 2$)], [Highest ($N$)], [Lowest ($1$)],
  [Effect], [Preserves edges], [Expands bright (dilates)], [Expands Dark (erodes)],
  [Primary Noise Target],
  [Both salt & pepper impulse noise],
  [Dark pepper noise],
  [Bright salt noise],
)

#pagebreak()

= SHARPENING FILTERS

Sharpening spatial filters highlight fine detail and enhance edges that have been
blurred by optical defocus, motion, or averaging. While smoothing filters integrate
(average) pixel neighborhoods and suppress high frequencies, sharpening filters rely
on spatial differentiation computing differences between adjacent pixels to isolate
rapid intensity transitions and add them back to the original image.

== Mathematical Foundation: First vs. Second Derivatives

In discrete images, derivatives are approximated using finite differences across
neighboring pixels:

/ First-Order Derivative (Gradient): Measures the rate of intensity change. It is
  zero in flat regions, non-zero along ramps, and non-zero at step edges producing
  thick edges.

$ (partial f) / (partial x) = f(x + 1)- f(x) $

/ Second-Order Derivative (Laplacian): Measures the rate of change of the gradient.
  It is zero in flat regions and along constant-slope ramps, but produces a double
  response (positive and negative spike) right at the onset and end of a transition
  creating thin, crisp double edges ideal for detail enhancement.

$ (partial^2 f) / (partial x^2) = f(x + 1)+ f(x - 1)- 2 f(x) $

== The Laplacian Filter (Second-Order Derivative)

The Laplacian is the simplest isotropic (rotation-invariant) second-order derivative
operator in 2D:

$
  nabla^2 f(x,y)= (partial^2 f)/ (partial x^2) + (partial^2 f)/ (partial y^2)
$

Using discrete finite differences in the $x$ and $y$ directions:

$
  nabla^2 f(x,y) = & [f(x + 1,y)+ f(x - 1,y)- 2 f(x,y)] + \
                   & [f(x,y + 1)+ f(x,y - 1)- 2 f(x,y)] \
  nabla^2 f(x,y) = & f(x + 1,y)+ f(x - 1,y)+ f(x,y + 1)+ f(x,y - 1)- 4 f(x,y)
$

Standard $3 times 3$ Laplacian Kernels:

$
  K_4 = mat(0, 1, 0; 1, -4, 1; 0, 1, 0) , quad K_8 = mat(1, 1, 1; 1, -8, 1; 1, 1, 1)
$


/ Sharpening Reconstruction: Because the Laplacian output contains only edge
  transitions (and turns flat regions black), you reconstruct the sharpened image
  $g(x,y)$ by subtracting or adding the Laplacian back to the original image
  $f(x,y)$:
  $ g(x,y)= f(x,y)+ c dot nabla^2 f(x,y) $
  - Use $c = - 1$ when the kernel center is negative ($- 4$ or $- 8$).
  - Use $c = + 1$ when the kernel signs are inverted (positive center $+ 4$ or
    $+ 8$).

Combining $f(x,y)- nabla^2 f(x,y)$ into a single composite sharpening kernel yields:

$K_"sharp" = mat(0, -1, 0 ; -1, 5, -1; 0, -1, 0) "or" mat(-1, -1, -1; -1, 9, -1; -1, -1, -1)$

All coefficients in $K_"sharp"$ sum to $1$, preserving overall image brightness while
boosting local contrast.

== Unsharp Masking and Highboost Filtering

Used widely in photography and print publishing, unsharp masking sharpens an image by
subtracting a blurred version of the image from the original to isolate
high-frequency detail, then adding that detail mask back.

=== Three-Step Formula

+ Blur the original image $f(x,y)$ with a smoothing filter (typically Gaussian) to
  produce $dash(f)(x,y)$.
+ Compute the edge mask $g_"mask" (x,y)$:
  $ g_"mask" (x,y)= f(x,y)- dash(f)(x,y) $
+ Add the weighted mask back to the original image:
  $ g(x,y)= f(x,y)+ k dot g_"mask" (x,y) $

/ $k = 1$: Standard Unsharp Masking.
/ $k > 1$: Highboost Filtering (amplifies edges more aggressively; useful when the
  input image is very dark or heavily blurred).
/ $k < 1$: Subtle de-emphasized sharpening.


== First-Order Gradient Filters (Sobel & Prewitt)

First-order operators compute the 2D gradient vector $nabla f = mat(G_x & G_y)^T$ and
its magnitude $M(x, y) approx |G_x| + |G_y|$ (or $sqrt(G_x^2 + G_y^2)$).

/ Prewitt Kernels (equal weights across rows/columns):
  $
    G_x = mat(-1, 0, 1 ; -1, 0, 1 ; -1, 0, 1), quad G_y = mat(-1, -1, -1; 0, 0, 0 ; 1, 1, 1)
  $

/ Sobel Kernels: (gives weight $2$ to center neighbors to combine smoothing with
  differentiation, reducing noise sensitivity):
  $
    G_x = mat(-1, 0, 1 ; -2, 0, 2 ; -1, 0, 1), quad G_y = mat(-1, -2, -1; 0, 0, 0 ; 1, 2, 1)
  $

First-order gradients are primarily used for edge detection and feature extraction
rather than direct visual sharpening, though adding gradient magnitude to an image
can highlight prominent object contours.

== Comparison of Sharpening Methods

#table(
  columns: (12%, 14%, auto, auto, auto),
  [Filter], [Derivative Order], [Kernel], [Primary Strength], [Key Trade-Off],

  [Laplacian],
  [2nd Order],
  [Isotropic $3 times 3$ difference kernel ($K_4$ or $K_8$)],
  [Enhances fine detail equally in all directions],
  [Very sensitive to random pixel noise],

  [Unsharp Mask, Highboost],
  [2nd-Order Equivalent],
  [$f(x,y)+ k(f(x,y)- dash(f)(x,y))$],
  [Adjustable sharpening strength ($k$) and scale ($sigma$)],
  [Can create bright/dark halos around high-contrast edges],

  [Sobel, Prewitt],
  [1st Order],
  [Directional $G_x$ and $G_y$ gradient masks],
  [Strong, noise-tolerant edge isolation],
  [Produces thicker edges; less natural for photo enhancement],
)

#pagebreak()

= FOURIER TRANSFORMATION

#grid(
  columns: 2,
  img("assets/rec.svg"), img("assets/rec2.svg"),
)

/ Fourier Series: Any periodic function can be expressed as the sum of sines and /or
  cosines of different frequencies, each multiplied by a different coefficients.
/ Fourier Transform: Any function that is not periodic can be expressed as the
  integral of sines and /or cosines multiplied by a weighing function.

  #let iinf = $integral^(infinity)_(-infinity)$

  $
      F(u) & = iinf f(x) e^(-i 2 pi u x) thick d x \
      f(x) & = iinf F(u) e^(i 2 pi u x) thick d u \
    F(u,v) & = iinf iinf f(x,y) e^(-i 2 pi (u x + v y)) thick d x thick d y \
    f(x,y) & = iinf iinf F(u,v) e^(i 2 pi (u x + v y)) thick d u thick d v \
  $

/ Discrete Fourier Transform: (DFT) is a discrete version of the Fourier transform
  that converts a finite sequence of numbers into another sequence of the same
  length, representing the amplitude and phase of different frequency components. In
  this way, it changes data from a description in terms of sampled values to a
  description in terms of oscillations. The inverse discrete Fourier transform
  reverses this process and recovers the original sequence.
  $
    F(u) & = sum_(x = 0)^(M - 1) f(x) e^(-i 2 pi (u x)/M) \
    f(x) & = 1/M sum_(u = 0)^(M - 1) F(u) e^(i 2 pi (u x)/M) \
    F(u,v) & = sum_(x = 0)^(M - 1) sum_(y = 0)^(N - 1) f(x,y) e^(-i 2 pi ((u x)/M + (v y)/N) ) \
    f(x,y) & = 1/(M N) sum_(u = 0)^(M - 1) sum_(v = 0)^(N - 1) F(u,v) e^(i 2 pi ((u x)/M + (v y)/N) ) \
  $

#pagebreak()

= FREQUENCY FILTERS

In image processing, low-pass and high-pass filters modify an image based on its
spatial frequencies essentially, how quickly pixel brightness changes from one point
to the next.

/ Low-Pass Filter (Smoothing / Blurring): Low frequencies represent slow, gradual
  changes in intensity. By keeping one group of frequencies and blocking the other,
  you can either smooth an image out or make its edges stand out. A low-pass filter
  blurs the image by averaging neighboring pixels together, softening sharp
  transitions.
/ High-Pass Filter (Sharpening / Edge Detection): High frequencies represent rapid,
  abrupt changes in intensity. A high-pass filter highlights sudden changes in
  brightness while darkening or suppressing flat, uniform regions.
/ Notch Filter: A notch filter (specifically a notch reject filter) is a highly
  selective frequency-domain filter that blocks frequencies inside small, targeted
  regions around specific center points $(u_k,v_k)$, while leaving the rest of the
  image's spectrum untouched.Where a low-pass or high-pass filter cuts out an entire
  circular region from the center or edges, a notch filter acts like a surgical
  eraser removing only the exact frequencies causing unwanted patterns. \
  In image processing, notch filters are the go-to tool for removing periodic noise
  repeating patterns like diagonal stripes, horizontal scanlines, halftone dots, or
  moiré patterns (interference from photographing a screen or fine fabric).

== Difference

#table(
  columns: (20%, auto, auto),

  [FEATURE], [LOW-PASS FILTER (LPF)], [HIGH-PASS FILTER (HPF)],
  [Region Passed],
  [Center of the spectrum ($D(u,v)lt.eq D_0$)],
  [Outer edges of the spectrum ($D(u,v)> D_0$)],

  [Region Blocked],
  [Outer frequencies (rapid intensity changes)],
  [Center frequencies (slow intensity changes & DC component)],

  [Visual Result],
  [Smooths / blurs the image; suppresses noise],
  [Isolates edges and fine details; darkens flat regions],

  [Effect on Brightness],
  [Preserves average image brightness (keeps DC at center)],
  [Removes average brightness (image tends toward dark/gray)],
)

#table(
  columns: (15%, 17%, 17%, auto, auto),
  align: horizon,
  [FILTER TYPE],
  [LOW-PASS FORMULA],
  [HIGH-PASS FORMULA],
  [TRANSITION & CHARACTERISTICS],
  [RINGING ARTIFACTS],

  [Ideal],
  [$cases(1 quad & D(u,v)<= D_0, 0 quad & D(u,v) > D_0)$],
  [$cases(0 quad & D(u,v)<= D_0, 1 quad & D(u,v) > D_0)$],
  [Instant, vertical cliff cutoff at $D_0$. Simple conceptually, rarely used directly
    in practice.],
  [Severe. Sharp cutoffs create wavy ripples ("ringing") around edges.],

  [Butterworth (order $n$)],
  [$1 / (1+[D(u,v)/ D_0]^(2n))$],
  [$1 / (1+[D_0/ D(u,v)]^(2n))$],
  [Smooth, controllable transition. Low order ($n = 1,2$) is gentle; high order
    approaches the Ideal filter.],
  [Minimal to Moderate. Few artifacts at low $n$; increases as $n$ grows.],

  [Gaussian],
  [$e^(- (D^2(u,v)) / (2 D_0^2))$],
  [$1 - e^(- (D^2(u,v)) / (2 D_0^2))$],
  [Very smooth bell-curve roll-off. Its inverse Fourier Transform is also a
    Gaussian.],
  [None. Completely free of ringing artifacts, though slightly softer cutoff.],
)

#img("assets/filters.svg")

#img("assets/filters2.png")

#pagebreak()

= IMAGE SEGMENTATION

is a computer vision technique used to divide an image into multiple segments or
regions, making it easier to analyze and understand specific parts of the image. It
helps identify objects, boundaries and relevant features within an image for further
processing

== Common Techniques

/ Thresholding: Thresholding based image segementation selects a threshold value and
  classifies image pixels between foreground and background based on intensity
  values.
  - Global
  - Local
/ Edge Detection: Abrupt change in intensity or discontinuation in the image can be
  identified using Edge Detection.
  / Gradient Operators: First-derivative filters like Sobel, Prewitt, and Roberts
    detect edge magnitude and orientation.
  / Second-Derivative & Multi-Stage Detectors: The Laplacian of Gaussian (LoG) finds
    zero-crossings, while the Canny Edge Detector uses Gaussian smoothing,
    non-maximum suppression, and hysteresis thresholding for clean, thin edges.
/ Region Based Segmentation: Region Based Segmentation method segments the image into
  smaller regions and iteratively merges them based on predefined attributes to
  handle noise in the image.
  / Region Growing: Starts from manually or automatically chosen "seed" pixels and
    appends neighboring pixels that have similar properties until no more pixels
    qualify.
  / Region Splitting and Merging: Recursively subdivides an image into quadrants if a
    region is non-uniform, then merges adjacent regions that satisfy similarity
    conditions.
/ Clustering Algorithm: Clustering algorithms like K-means or Gaussian models to
  group object pixels in an image into clusters based on similar features.
  / K-Means Clustering: Partitions pixels into $K$ distinct clusters by minimizing
    the distance between pixels and their assigned cluster centroids.
  / Mean Shift: A non-parametric technique that locates maxima of a density function,
    automatically determining the number of clusters without requiring a preset $K$.
/ Watershed Segmentation: Inspired by topography, this morphological approach treats
  a grayscale image as a topographic surface where bright pixels represent peaks and
  dark pixels represent valleys. Simulating water rising from local minima builds
  "dams" (watershed lines) where water from different basins meets, effectively
  separating touching objects.

#table(
  columns: 4,
  align: (auto, auto, auto, auto),
  [CATEGORY], [CORE MECHANISM], [BEST USED FOR], [KEY LIMITATION],

  [Thresholding],
  [Pixel intensity cutoffs],
  [High-contrast scans, document binarization],
  [Fails with complex backgrounds or shadows],

  [Edge-Based],
  [Intensity gradients],
  [Well-defined geometric boundaries],
  [Sensitive to noise; often produces broken contours],

  [Region-Based],
  [Spatial & intensity homogeneity],
  [Uniform textures, medical scans with clear seeds],
  [Sensitive to initial seed placement and noise],

  [Clustering],
  [Feature-space grouping],
  [Color-based segmentation without labeled data],
  [Ignores spatial connectivity unless coordinates are included],

  [Deep Learning],
  [Learned multi-scale features],
  [Complex real-world scenes, overlapping objects],
  [Requires large annotated datasets and high compute],
)

== Applications

/ Medical Imaging: Tumor boundary delineation, organ volumetry, retinal vessel
  extraction, and cell counting in histopathology
/ Autonomous Vehicles: Drivable road surface detection, lane boundary tracking, and
  separating individual pedestrians or cyclists
/ Remote Sensing & GIS: Land-cover mapping, deforestation monitoring, urban sprawl
  measurement, and crop health classification
/ Industrial Inspection: Detecting surface cracks, weld defects, PCB solder flaws,
  and guiding robotic pick-and-place arms
/ Retail & E-Commerce: Automated background removal for product catalogs, virtual
  clothing try-on, and visual search
/ Security & Surveillance: Crowd density estimation, perimeter intrusion zones, and
  forensic object tracking across camera feeds
/ Video Conferencing & Media: Real-time background blur/replacement, rotoscoping in
  visual effects, and portrait depth effects

#pagebreak()

= EDGE DETECTION USING FIRST-ORDER DERIVATIVE

In digital image processing, edge detection using first-order derivatives identifies
boundaries by looking for sharp jumps in pixel intensity. Because a derivative
measures the rate of change, regions with constant brightness (flat backgrounds)
produce a derivative near zero, while edges (where intensity rises or falls rapidly)
produce large spikes either a local maximum (for a dark-to-light transition) or a
local minimum (for a light-to-dark transition).

== Steps

We approximate it by subtracting neighboring pixel values:

#align(center, grid(
  columns: 2,
  gutter: 20pt,
  [
    / Horizontal change (along $x$): $
        G_x (x,y) & = (partial I)/(partial x) \
                  & approx I(x+1,y) - I(x,y)
      $
  ],
  [
    / Vertical change (along $y$): $
        G_y (x,y) & = (partial I)/(partial y) \
                  & approx I(x,y+1) - I(x,y)
      $
  ],

  sym.arrow.br, sym.arrow.bl,
))

#align(center)[Together, $G_x$ and $G_y$ form the image gradient vector:

  $ nabla f = mat(G_x; G_y) $

  From this vector, we compute two key properties at every pixel:
]
#align(center, grid(
  columns: 2,
  gutter: 20pt,
  sym.arrow.bl, sym.arrow.br,
  [
    / Gradient Magnitude: edge strength
      $ |nabla f| = sqrt(G_x^2 + G_y^2) $
  ],
  [
    / Gradient Direction: edge orientation
      $ theta = arctan(G_y / G_x) $
      The vector points perpendicular to the edge.
  ],
))


== Common First-Order Derivative Operators

To compute $G_x$ and $G_y$ across an entire image efficiently, we convolve the image
with small filter kernels (masks).

#grid(
  columns: 2,
  align: (left, center + horizon),
  row-gutter: 20pt,
  column-gutter: 10pt,
  [
    / Roberts Cross Operator (2×2): \
      Computes diagonal differences using tiny 2×2 kernels. It is fast and responds
      sharply to diagonal edges, though its small footprint makes it very sensitive
      to noise.
  ],
  $ G_x = mat(1, 0; 0, - 1), quad G_y = mat(0, 1; - 1, 0) $,

  [
    / Prewitt Operator (3×3): \
      Averages neighboring rows/columns equally while taking the difference, which
      offers basic smoothing against noise.
  ],
  $
    G_x = mat(- 1, 0, 1; - 1, 0, 1; - 1, 0, 1), quad G_y = mat(- 1, - 1, - 1; 0, 0, 0; 1, 1, 1)
  $,

  [
    / Sobel Operator (3×3): \
      The most widely used first-order operator. It is similar to Prewitt but gives
      double weight (2) to the center row/column, reducing noise sensitivity while
      preserving edge localization slightly better.
  ],
  $
    G_x = mat(- 1, 0, 1; - 2, 0, 2; - 1, 0, 1), quad G_y = mat(- 1, - 2, - 1; 0, 0, 0; 1, 2, 1)
  $,
)
== Features

/ Produces thick edges: A ramp edge (gradual intensity transition over several
  pixels) keeps the first derivative elevated across the whole transition, resulting
  in thicker edge bands than second-order methods.
/ Sensitive to noise: Random pixel spikes look like sharp changes, so in practice,
  images are usually smoothed first with a Gaussian blur (the foundation of the Canny
  edge detector, which builds on Sobel gradients).
/ Simple thresholding step: After computing the gradient magnitude $|nabla f|$, a
  threshold is applied so only pixels above a chosen strength are marked as edges.

#pagebreak()

= MARR-HILDRETH EDGE DETECTOR

The Marr-Hildreth edge detector is a second-order derivative edge detection method.
Instead of looking for peaks in the first derivative (like Sobel or Prewitt), it
finds edges by locating zero-crossings points where the second derivative switches
from positive to negative or negative to positive.

Because second derivatives amplify noise far more severely than first derivatives,
the algorithm solves this by smoothing the image with a Gaussian filter first before
applying the Laplacian operator. This combined filter is known as the Laplacian of
Gaussian (LoG), or the "Mexican hat" operator because of its 3D shape.

== Laplacian of Gaussian (LoG)

Rather than performing two separate steps (blur, then differentiate), the associative
property of convolution lets us combine them into a single kernel:

$ nabla^2[G(x,y)* I(x,y)]=[nabla^2 G(x,y)]* I(x,y) $
$
  nabla^2 & = frac(partial^2, partial x^2) + frac(partial^2, partial y^2) \
  G(x,y) & = e^(- frac(x^2 + y^2, 2 sigma^2)) \
  nabla^2 G(x,y) & = (frac(x^2 + y^2 - 2 sigma^2, sigma^4)) e^(- frac(x^2 + y^2, 2 sigma^2)) \
$

Here, the parameter $sigma$ (standard deviation) controls the scale:
/ Small $sigma$: Detects fine, sharp details and edges, but retains more noise.
/ Large $sigma$: Smooths out noise and fine textures, capturing only broad, major
  boundaries.

#img("assets/LoG.svg", width: 80%)

== Step-by-Step Algorithm

/ Convolve the image with the LoG filter: Apply the precomputed LoG mask (typically
  sized around $n times n$ where $n approx ceil.l 6 sigma ceil.r$ and odd) to the
  grayscale image $I(x,y)$. This simultaneously smooths noise and computes the second
  derivative.
/ Detect zero-crossings: Scan every pixel in the filtered output. A pixel sits on a
  candidate edge if its value changes sign across opposing neighbors (for example,
  left neighbor is positive and right neighbor is negative, or top-left is negative
  and bottom-right is positive).
/ Apply a threshold (optional but common): True edges have a large magnitude
  difference across the zero-crossing (strong slope), whereas flat noisy regions
  produce tiny, meaningless sign flips around zero. Keeping only zero-crossings whose
  neighbor difference exceeds a threshold filters out weak false edges.

== Pros and Cons

#grid(
  columns: 2,
  [
    == Pros:
    - Isotropic (rotation-invariant): Responds equally to edges in all directions
      with a single kernel (unlike Sobel, which needs $G_x$ and $G_y$).
    - Single-pixel thick, closed contours: Zero-crossings typically produce thin,
      continuous loops around objects.
    - Multi-scale flexibility: Adjusting $sigma$ lets you inspect edges from fine
      textures to coarse silhouettes.
  ],
  [
    === Cons
    - Breaks down at corners and curves: Second-order smoothing tends to round off
      sharp corners and can distort the exact location of curved edges.
    - No directional information: Gives edge locations but not their orientation
      ($theta$).
    - Less accurate than Canny: Mostly superseded in modern computer vision by the
      Canny edge detector, which generally offers better localization and fewer false
      edges.
  ],
)

#pagebreak()

= CANNY EDGE DETECTOR

The Canny edge detector is widely considered the gold standard of classical edge
detection algorithms. Unlike single-step operators such as Sobel or Laplacian, Canny
is a multi-stage pipeline specifically designed to satisfy three optimal criteria:

/ Low error rate (good detection): Catch as many true edges as possible while
  minimizing false positives from noise.
/ Good localization: Detected edge pixels should lie as close as possible to the
  center of the true edge.
/ Single response: Each true edge should produce only a single, thin line (no double
  or thick edges).

// #img("assets/canny.png")

== Steps

+ / Noise Reduction (Gaussian Smoothing):
    Because derivative-based edge detection is highly sensitive to noise, the image
    is first smoothed by convolving it with a 2D Gaussian filter (typically
    $5 times 5$):
    $ G(x,y) = e^(-frac(x^2 + y^2, 2 sigma^2)) 1/(2 pi sigma^2) $
+ / Gradient Calculation (Intensity & Direction):
    First-order derivative kernels are applied to the smoothed image to find the
    gradient magnitude (edge strength) and direction (edge orientation) at every
    pixel:
    $ |nabla I| = sqrt(G_x^2 + G_y^2), quad theta = arctan(G_y / G_x) $
    To make the next step fast on a discrete pixel grid, the angle $theta$ is rounded
    to one of four directions:
    - #sym.arrow.l.r $0^degree$
    - #sym.arrow.tr.bl $45^degree$
    - #sym.arrow.t.b $90^degree$
    - #sym.arrow.tl.br $-45^degree$
+ / Non-Maximum Suppression (Edge Thinning):
    Gradients produce thick, blurry bands across edges. Non-maximum suppression thins
    these down to 1-pixel-wide ridges:
    - For each pixel, compare its gradient magnitude against the two neighboring
      pixels along its rounded gradient direction ($theta$).
    - If the current pixel is greater than or equal to both neighbors, keep it.
    - Otherwise, suppress it (set it to 0).
+ / Double Thresholding:
    Even after thinning, some pixels are caused by noise or texture rather than real
    boundaries. Instead of a single cutoff, Canny uses two thresholds (High ($T_H$)
    and Low ($T_L$)) to classify every surviving pixel into three groups:
    / Strong edge: almost certainly a true edge. \
      $|nabla I| >= T_H$
    / Weak edge: uncertain could be a real faint edge or noise. \
      $T_L <= |nabla I| < T_H$
    / Suppressed (non-edge): discarded immediately. \
      $|nabla I| < T_L$
+ / Edge Tracking by Hysteresis:
    - A weak edge pixel is kept if it is connected (directly or through a chain of
      other weak pixels) to at least one strong edge pixel.
    - Any weak edge pixel that sits isolated (not connected to a strong edge) is
      discarded as noise.

#grid(
  columns: 2,
  row-gutter: 10pt,
  column-gutter: 20pt,

  img("assets/canny1.jpg", caption: [original img]),
  img("assets/canny2.png", caption: [Gaussian filtered]),

  img("assets/canny3.png", caption: [intensity gradient]),
  img("assets/canny4.png", caption: [Non-maximum suppression]),

  img("assets/canny5.png", caption: [Double thresholding]),
  img("assets/canny6.png", caption: [Hysteresis]),
)

== Difference

#table(
  columns: 5,
  [METHOD], [ORDER], [EDGE THICKNESS], [NOISE HANDLING], [MAIN STRENGTH],
  [Sobel / Prewitt],
  [1st derivative],
  [Thick],
  [Moderate],
  [Fast, gives gradient direction],

  [Marr-Hildreth (LoG)],
  [2nd derivative],
  [Thin (zero-crossings)],
  [Good (Gaussian pre-blur)],
  [Rotation-invariant, closed contours],

  [Canny],
  [1st derivative (multi-stage)],
  [Thin (1 pixel)],
  [Strong (blur + hysteresis)],
  [Best overall localization and continuity],
)
== Strengths and Limitations

/ Strengths: Produces clean, thin, connected contours with far fewer false positives
  than raw gradient operators.
/ Limitations: Slower than simple filters like Sobel; choosing the right thresholds
  ($T_L,T_H$) and $sigma$ often requires manual tuning for different lighting
  conditions (though a common heuristic is deriving thresholds from the image's
  median pixel intensity or Otsu's threshold).
#pagebreak()

= THRESHOLDING

#grid(
  columns: 2,
  column-gutter: 60pt,
  row-gutter: 20pt,
  [Binary thresholding:], [Multiple thresholding:],
  $
    g(x,y) = cases(
      1 quad "if" f(x,y) > T,
      0 quad "if" f(x,y) <= T,
    )
  $,
  $
    g(x,y) = cases(
      a quad "if" T_2 & < f(x,y) <= 255,
      b quad "if" T_1 & < f(x,y) <= T_2,
      c quad "if" 0 & <= f(x,y) <= T_1,
    )
  $,
)

== Basic Global Thresholding Steps

+ Select an initial estimate for the global threshold, $T$.
+ Segment the image using $T$. It will produce two groups of pixels: \
  $G_1$ consisting of all pixels with intensity values $>T$ and $G_2$ consisting of
  pixels with values $<=T$.
+ Compute the average intensity values $m_1$ and $m_2$ for the pixels in $G_1$ and
  $G_2$, respectively.
+ Compute a new threshold value.
  $ T = (m_1+m_2)/2 $
+ Repeat Steps 2 through 4 until the difference between values of $T$ in successive
  iterations is smaller than a predefined parameter $Delta T$

== Otsu's Thresholding Method

Otsu's thresholding method is an automatic image segmentation algorithm that converts
a grayscale image into a binary (black-and-white) image. Instead of requiring you to
manually guess a threshold value $T$, it analyzes the image's intensity histogram to
find the optimal threshold that best separates pixels into two classes: background
and foreground.

Otsu's method assumes the image contains two classes of pixels following a bimodal
histogram (one peak for dark pixels, one for bright pixels). It searches through
every possible intensity value (0 to 255 for an 8-bit image) and selects the
threshold that makes each group as tightly clustered (low variance) and as far apart
from the other group (high variance) as possible.

The algorithm evaluates two equivalent criteria:
/ Minimize intra-class variance ($sigma_w^2$): Keep pixels within the same group as
  similar to each other as possible.
/ Maximize inter-class variance ($sigma_b^2$): Push the average brightness of the
  background and foreground as far apart as possible.

Because total image variance is constant ($sigma_T^2 = sigma_w^2 + sigma_b^2$),
maximizing $sigma_b^2$ is mathematically identical to minimizing $sigma_w^2$ and much
faster to compute.

== Step-by-Step Math

+ / Build the normalized histogram: Calculate the probability $p(i)$ of each pixel
    intensity $i in[0,255]$
    $ p(i)= n_i / N $
2. / Compute class probabilities: (weights) for threshold $t$
    $
      w_0(t) = sum_(i = 0)^t p(i) quad "and" quad
      w_1(t)= sum_(i = t + 1)^255 p(i)= 1 - w_0(t)
    $
+ / Compute class means:
    $
      mu_0(t) = frac(1, w_0(t)) sum_(i = 0)^t i dot p(i) quad "and" quad
      mu_1(t)= frac(1, w_1(t)) sum_(i = t + 1)^255 i dot p(i)
    $
+ / Calculate between-class variance ($sigma_b^2$):
    $ sigma_b^2(t) = w_0(t) dot w_1(t) dot [mu_0(t)- mu_1(t)]^2 $
+ / Pick the winner: Repeat steps 2-4 for all possible values of $t$ from $0$ to
    $255$. The threshold $t^(*)$ that produces the maximum $sigma_b^2(t)$ is the
    optimal Otsu threshold.

== Strengths and Limitations

#table(
  columns: 2,
  [STRENGTHS], [LIMITATIONS],

  [Fully automatic: Requires no manual tuning or hyperparameters.],
  [Assumes bimodal distribution: Struggles when the histogram has one peak or three+
    distinct objects (unimodal/multimodal).],

  [Fast: Runs in $O(L)$ time once the histogram is built (just 256 iterations for
    8-bit images).],
  [Sensitive to uneven lighting: Because it applies a single global threshold,
    shadows or gradients across an image cause parts of the foreground or background
    to be misclassified.],

  [Effective on clean scans: Ideal for high-contrast document binarization,
    silhouette extraction, and cell microscopy.],
  [Noise and size imbalance: Heavy noise or a foreground object that makes up only a
    tiny fraction of the image (eg: 1%) can skew the variance calculation.],
)

#pagebreak()

= IMAGE COLORS MODELS [TODO]

#text(weight: "bold")[
  - #text(red)[R]#text(green)[G]#text(blue)[B]
  - #text(blue)[C]#text(rgb("#ec008c"))[M]#text(yellow)[Y]#text(black)[K]
  - HSL/HSV
  - LAB/LCH
]

#pagebreak()

= IMAGE SAMPLING AND QUANTIZATION [TODO]

#pagebreak()

= IMAGE FORMATS

- JPEG
- GIF
- PNG
- JPEG 2000
- WebP
- HEIF
- AVIF
- JPEG XL
