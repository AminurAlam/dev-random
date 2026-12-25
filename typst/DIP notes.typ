#import "snippets/note.typ": *
#show: template.with("Title")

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
+ Representation and Description
+ Recognition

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

#pagebreak()

= OPERATIONS

/ sum: $f(x,y) + g(x,y)$
/ difference: $f(x,y) – g(x,y)$
/ product: $f(x,y) times g(x,y)$
/ division: $f(x,y) div g(x,y)$ #v(10pt)
/ array product: $mat(
    a_(1 1) b_(1 1), dots, a_(1n) b_(1n);
    dots.v, dots.down, dots.v;
    a_(m 1) b_(m 1), dots, a_(m n) b_(m n)
  )$
  #v(10pt)
/ matrix product: $mat(
    a_(1 1) b_(1 1) + a_(2 1) b_(2 1), dots;
    dots.v, dots.down;
  )$
/ $A union B$: $= { max(a, b) | a in A, b in B }$

#pagebreak()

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

/ Point operations: Adjust pixels individually based on intensity alone (e.g.,
  brightness adjustment, contrast stretching, gamma correction, thresholding).
/ Neighborhood (spatial filtering) operations: Slide a small matrix (kernel) across
  the image and compute a weighted sum of neighboring pixels (e.g., Gaussian blur,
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

== Key Differences at a Glance

#table(
  columns: 3,
  align: (auto, auto, auto),
  [Dimension], [Spatial Domain], [Frequency Domain],

  [Representation],
  [2D matrix of pixel intensities $f(x,y)$],
  [2D spectrum of frequency components $F(u,v)$],

  [Core Mechanism],
  [Direct pixel math and spatial convolution],
  [Spectral multiplication after Fourier/DCT transform],

  [Local vs.~Global],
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

/ Spatial Correlation:
  Correlation measures the similarity between a filter kernel and local regions of an
  image. You place the center of the kernel directly over each pixel $(x,y)$,
  multiply overlapping elements in-place, and sum the products.

  For an image $f(x,y)$ and a kernel $w$ of size $m times n$ (where $m = 2 a + 1$ and
  $n = 2 b + 1$):

  $ (w star.stroked f)(x,y)= sum_(s = - a)^a sum_(t = - b)^b w(s,t)f(x + s,y + t) $

  / Primary Use: Template matching and pattern detection, where you want to find
    where a specific unrotated shape or intensity pattern appears in an image.

/ Spatial Convolution:
  Convolution performs the exact same sliding-window multiply-and-accumulate
  operation, except the kernel is rotated by $180^degree$ (flipped both horizontally
  and vertically) prior to sliding over the image.

  $ (w star f)(x,y)= sum_(s = - a)^a sum_(t = - b)^b w(s,t),f(x - s,y - t) $

  / Primary Use: Linear shift-invariant (LSI) filtering (such as Gaussian blurring,
    sharpening, and edge detection) because convolution satisfies key algebraic
    properties needed for system analysis and frequency-domain processing.

#table(
  columns: (18%, auto, auto),
  [Feature],
  [Spatial Correlation ($w star.stroked f$)],
  [Spatial Convolution ($w star f$)],

  [Kernel Orientation],
  [Unchanged (aligned directly with image)],
  [Rotated by $180^degree$ (flipped horizontally & vertically)],

  [Index Offsets], [$f(x + s,y + t)$], [$f(x - s,y - t)$],

  [Commutative?],
  [No ($w star.stroked f != f star.stroked w$)],
  [Yes ($w star f = f star w$)],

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
  [Removes outliers cleanly (e.g., median filter)],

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

== Mathematical Foundation: First vs.~Second Derivatives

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
  nabla^2 f\(x\,y\)= (partial^2 f)/ (partial x^2) + (partial^2 f)/ (partial y^2)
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

= DERIVATIONS

$display((Delta f)/(Delta x)) = f(x+1) - f(x)$

$display((Delta^2 f)/(Delta x^2)) = f(x+1) + f(x-1) - 2f(x)$

#pagebreak()

= FOURIER TRANSFORMATION [TODO]

#pagebreak()

= IMAGE COLORS MODELS [TODO]

- RGB
- CMY
- HSL
- LAB/CLH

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
