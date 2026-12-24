#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "snippets/note.typ": *
#show: template.with("NLP", depth: 2)

#pagebreak()

= SYLLABUS

== Unit I. Regular Expressions and Automata (4 Hr.)
Regular Expression, Finite State Automata

== Unit II. Basic Text Processing (8 Hr.)
Word Tokenization, Normalization, Sentence Segmentation, Named Entity Recognition,
Multi Word Extraction, Spell Checking - Bayesian Approach, Minimum Edit Distance;
Morphology - Inflectional and Derivational Morphology, Finite State Morphological
Parsing, The Lexicon and Morphotactics, Morphological Parsing with Finite State
Transducers, Orthographic Rules and Finite State Transducers, Porter Stemmer

== Unit III. Language Modeling (10 Hr.)
Introduction to N-grams, Chain Rule, Smoothing - Add-One Smoothing, Witten-Bell
Discounting; Backoff, Deleted Interpolation, N-grams for Spelling and Word
Prediction, Evaluation of language models; Markov Chain, Hidden Markov Models,
Forward Algorithm, Viterbi Algorithm, Part of Speech Tagging - Rule based and Machine
Learning based approaches, Evaluation

== Unit IV. Text Classification (8 Hr.)
Text Classification, Naïve Bayes‟ Text Classification, Evaluation, Sentiment Analysis
-Opinion Mining and Emotion Analysis, Resources and Techniques

== Unit V. CFG and Lexical Semantics (8 Hr.)
Context Free Grammar and Constituency, Some common CFG phenomena for English,
Top-Down and Bottom-up parsing, Probabilistic Context Free Grammar, Dependency
Parsing; Introduction to Lexical Semantics - Homonymy, Polysemy, Synonymy, Thesaurus
-WordNet, Computational Lexical Semantics - Thesaurus based and Distributional Word
Similarity

== Unit VI. Information Retrieval (8 Hr.)
Boolean Retrieval, Term-document incidence, The Inverted Index, Query Optimization,
Phrase Queries, Ranked Retrieval - Term Frequency - Inverse Document Frequency based
ranking, Zone Indexing, Query term proximity, Cosine ranking, Combining different
features for ranking, Search Engine Evaluation, Relevance Feedback

#pagebreak()

= STEPS

+ data collection
  - public (kaggle)
  - private
  - forum
+ data preprocessing
  - Tokenization
    - sentence
    - word
+ feature engineering
  - BOW
  - TF-IDF
  - word2vec
  - SentiNet
+ model
  - probabilistic
  - language model
+ evaluation of model

#line(length: 70%)

+ lexical analysis
  - Tokenization
    - sentence
    - word
+ morphological analysis
  - stemming
  - lemmatization
+ syntax analysis (grammar, regex)
  - parsing
+ semantic analysis
  - POS tagging
+ pragmatic analysis
+ discourse analysis

#pagebreak()

= TOKENIZATION

Tokenization is a fundamental process in Natural Language Processing (NLP), essential
for preparing text data for various analytical and computational tasks. In NLP,
tokenization involves breaking down a piece of text into smaller, meaningful units
called tokens. These tokens can be words, subwords, or even characters, depending on
the specific needs of the task at hand. This article delves into the concept of
tokenization in NLP, exploring its significance, methods, and applications.

== Importance

/ Simplifies Text Analysis: By breaking text into smaller components, tokenization
  makes it easier to analyze and process.
/ Facilitates Feature Extraction: Tokens serve as features for machine learning
  models, enabling various NLP tasks such as text classification, sentiment analysis,
  and named entity recognition.
/ Standardizes Input: Tokenization helps standardize the input text, making it more
  manageable for algorithms to process.

/ Effective Text Processing: Reduces the size of raw text, resulting in easy and
  efficient statistical and computational analysis.
/ Feature extraction: Text data can be represented numerically for algorithmic
  comprehension by using tokens as features in ML models.
/ Information Retrieval: Tokenization is essential for indexing and searching in
  systems that store and retrieve information efficiently based on words or phrases.
/ Text Analysis: Used in sentiment analysis and named entity recognition, to
  determine the function and context of individual words in a sentence.
/ Vocabulary Management: Generates a list of distinct tokens, Helps manage a corpus's
  vocabulary.
/ Task-Specific Adaptation: Adapts to need of particular NLP task, Good for
  summarization and machine translation.

== Types

/ Word Tokenization: Word tokenization is the most commonly used method where text is
  divided into individual words. It works well for languages with clear word
  boundaries, like English.
/ Sub-word Tokenization: This strikes a balance between word and character
  tokenization by breaking down text into units that are larger than a single
  character but smaller than a full word. This is useful when dealing with
  morphologically rich languages or rare words. \ Sub-word tokenization helps to
  handle out-of-vocabulary words in NLP tasks and for languages that form words by
  combining smaller units.
/ Character Tokenization: In Character Tokenization, the textual data is split and
  converted to a sequence of individual characters. This is beneficial for tasks that
  require a detailed analysis, such as spelling correction or for tasks with unclear
  boundaries. It can also be useful for modelling character-level language.
/ Sentence Tokenization: Sentence tokenization is also a common technique used to
  make a division of paragraphs or large set of sentences into separated sentences as
  tokens. This is useful for tasks requiring individual sentence analysis or
  processing.
/ N-gram Tokenization: N-gram tokenization splits words into fixed-sized chunks
  (size = n) of data.

== Methods

/ Rule-based Tokenization: Utilizes predefined rules to split text, such as
  whitespace and punctuation-based rules. \
  Example: Splitting text at spaces and punctuation marks.
/ Statistical Tokenization: Employs statistical models to determine the boundaries of
  tokens, often used for languages without clear word boundaries, like Chinese and
  Japanese.
/ Machine Learning-based Tokenization: Uses machine learning algorithms to learn
  tokenization rules from annotated data, providing flexibility and adaptability to
  different languages and contexts.

#pagebreak()

= SPELL CORRECTION

== Levenshtein Distance

score:
- addition: 1
- deletion: 1
- addition: 1,2

#text(font: "JetBrainsMonoNL NF")[
  #table(
    columns: 2,
    [INS], [NXT],
    [REP], [DEL],
  )

  $
    "NEXT" = min cases(
      (x-1, y) + 1 display(cases(, , delim: #none)),
      (x,y-1) + 1 display(cases(, , delim: #none)),
      (x-1,y-1) + display(
        cases(
          0 quad & "if" c_1 = c_2,
          2 quad & "if" c_1 != c_2,
        )
      )
    )
  $

  #let eps = table.cell(sym.epsilon)
  #let cw = 1.8em
  #let abl = sym.arrow.bl
  #set table(
    align: center,
    // fill: (x, y) => if (x, y) in (0, 5) { luma(80%) },
  )

  #grid(
    columns: (auto, 5%, auto, 5%, auto),
    align: (auto, center + horizon, auto, center + horizon, auto),
    row-gutter: 10pt,
    column-gutter: 0pt,
    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((2, 3),) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [ ], [ ], [ ], [ ],
      [C], [3], [ ], [ ], [ ], [ ],
      [B], [2], [ ], [ ], [ ], [ ],
      [A], [1], [0], [ ], [ ], [ ],
      eps, [0], [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),
    sym.arrow,
    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((2, 2), (3, 3)) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [ ], [ ], [ ], [ ],
      [C], [3], [ ], [ ], [ ], [ ],
      [B], [2], [1], [ ], [ ], [ ],
      [A], [1], [0], [1], [ ], [ ],
      eps, [0], [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),
    sym.arrow,
    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((2, 1), (3, 2), (4, 3)) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [ ], [ ], [ ], [ ],
      [C], [3], [2], [ ], [ ], [ ],
      [B], [2], [1], [1], [ ], [ ],
      [A], [1], [0], [1], [2], [ ],
      eps, [0], [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),

    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((2, 0), (3, 1), (4, 2), (5, 3), (6, 4)) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [3], [ ], [ ], [ ],
      [C], [3], [2], [2], [ ], [ ],
      [B], [2], [1], [1], [2], [ ],
      [A], [1], [0], [1], [2], [3],
      eps, [0], [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),
    sym.arrow,
    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((3, 0), (4, 1), (5, 2)) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [3], [3], [ ], [ ],
      [C], [3], [2], [2], [2], [ ],
      [B], [2], [1], [1], [2], [3],
      [A], [1], [0], [1], [2], [3],
      eps, [0], [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),
    sym.arrow,
    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((4, 0), (5, 1)) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [3], [3], [2], [ ],
      [C], [3], [2], [2], [2], [3],
      [B], [2], [1], [1], [2], [3],
      [A], [1], [0], [1], [2], [3],
      eps, [0], [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),

    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((5, 0),) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [3], [3], [2], [3],
      [C], [3], [2], [2], [2], [3],
      [B], [2], [1], [1], [2], [3],
      [A], [1], [0], [1], [2], [3],
      eps, [0], [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),
    sym.arrow,
    table(
      columns: (cw, cw, cw, cw, cw, cw),
      fill: (x, y) => if (x, y) in ((5, 0), (4, 1), (3, 2), (2, 3), (1, 4)) {
        green.lighten(40%)
      } else if x == 0 or y == 5 {
        luma(80%)
      },
      [D], [4], [3], [3], [2], abl,
      [C], [3], [2], [2], abl, [3],
      [B], [2], [1], abl, [2], [3],
      [A], [1], abl, [1], [2], [3],
      eps, abl, [1], [2], [3], [4],
      [ ], eps, [A], [S], [D], [F],
    ),
  )
]

#pagebreak()

= REGEXP AND AUTOMATA

== Finite State Automata

finite-state automaton $M = chevron.l Q, sum, q_0, F, delta chevron.r$ consists of:
/ $Q$: set of states
/ #math.sum: alphabet of input symbols
/ $q_0$: starting state $q_0 in Q$
/ $F$: final states $F subset.eq Q$
/ $delta$: A transition function

== Finite-state transducers

FSAs can recognize (accept) a string, but they don’t tell us its internal structure.
We need is a machine that maps (transduces) the input string into an output string
that encodes its structure

A finite-state transducer
$T = chevron.l Q, sum, Delta, q_0, F, delta, sigma chevron.r$ consists of:
/ $Q$: set of states
/ $sum$: alphabet of input symbols
/ $Delta$: alphabet of output symbols
/ $q_0$: starting state $q_0 in Q$
/ $F$: set of final states $F subset.eq Q$
/ $delta$: transition function $delta$
/ $sigma$: An output function $sigma$

== Regular Grammar

A regular grammar is a formal grammar that generates a regular language. It consists
of:
/ Terminals: Symbols used to form strings, such as a and b.
/ Non-terminals: Variables used in production rules, such as S and A.
/ Production rules: Rules used to generate strings.
/ Start symbol: The non-terminal from which derivation begins.

== Sample Question

- starting with `ab` | `ab.*`
- ending with `ab` | `.*ab` [hard]
- substring `ab` | `.*ab.*`
- start with `a` and end with `a` | `a.*a`
- start and end with same character | `a.*a|b.*b`
- start and end with diff character | `a.*b|b.*a`

== CFG

// https://courses.grainger.illinois.edu/cs447/fa2018/Slides/Lecture09.pdf
#img("assets/CKY1.svg")
#v(40pt)
#img("assets/CKY2.svg")

#pagebreak()

= ARDEN'S THEOREM [TODO: clean]

Arden's Theorem provides a method for solving equations involving regular
expressions, most commonly used to convert a Finite Automaton (DFA or NFA) into an
equivalent regular expression.

== Statement
Let $P$ and $Q$ be two regular expressions over an alphabet $Sigma$. If $P$ does not
contain the empty string $epsilon$, then the equation:

$ R = Q + R P $

has a unique solution given by:

$ R = Q P^(*) $

== Existence ($R = Q P^(*)$ is a solution)

Substitute $R = Q P^(*)$ into the right-hand side of the equation $R = Q + R P$:

$
  Q + R P & = Q + (Q P^(*))P \
          & = Q(epsilon + P^(*) P) \
          & = Q P^(*) \
          & = R
$

Thus, $R = Q P^(*)$ is a valid solution.

== Uniqueness ($R = Q P^(*)$ is the only solution)

Suppose $R$ is any solution satisfying $R = Q + R P$. We will show that $R = Q P^(*)$
by proving both $Q P^(*) subset.eq R$ and $R subset.eq Q P^(*)$.

/ Step A: Show $Q P^(*) subset.eq R$

  Repeatedly substitute $R = Q + R P$ into itself:

  $
    R & = Q + R P \
      & = Q + (Q + R P)P \
      & = Q + Q P + R P^2 \
      & = Q + Q P + (Q + R P)P^2 \
      & = Q + Q P + Q P^2 + R P^3 \
      & = dots \
      & = Q + Q P + Q P^2 + dots + Q P^n + R P^(n + 1)
  $

  // Continuing this $k$ times for any integer $k >= 0$, we get:

  From this expansion, every term $Q P^i$ (for all $i >= 0$) is a subset of $R$.
  Taking the union over all $i >= 0$:

  $ Q P^(*) = union.big_(i = 0)^(infinity) Q P^i subset.eq R $

/ Step B: Show $R subset.eq Q P^(*)$

  Let $w$ be any string in $R$ with length $v e r t w v e r t = n$. Using the
  expansion from Step A with $k = n$:

  $ w in Q + Q P + Q P^2 + dots + Q P^n + R P^(n + 1) $

  Since $epsilon in.not P$, every string in $P$ has a length of at least $1$.
  Consequently, every string in $P^(n + 1)$ (and therefore every string in
  $R P^(n + 1)$) has a length of at least $n + 1$.

  Because $|w| = n$, it is impossible for $w$ to belong to $R P^(n + 1)$. Therefore,
  $w$ must belong to the remaining part of the union:

  $ w in Q + Q P + Q P^2 + dots + Q P^n subset.eq Q P^(*) $

  Since $w$ was an arbitrary string in $R$, we have $R subset.eq Q P^(*)$.

/ Combining Step A and Step B:
  Since $Q P^(*) subset.eq R$ and $R subset.eq Q P^(*)$, it follows that
  $R = Q P^(*)$ is the unique solution.

#pagebreak()

= STOP WORD REMOVAL

Stop words are frequently occurring words such as “is”, “the”, “and”, and “of” that
may contribute little to certain text analysis tasks. Removing them is a common NLP
preprocessing technique used to reduce unnecessary tokens and focus on relevant
words.
- Stop words are high-frequency, low-meaning words in text data
- They are often removed during preprocessing in NLP pipelines
- Removal helps improve efficiency and model performance in many tasks
- Different libraries provide built-in stopword lists (NLTK, SpaCy, etc.)

#align(center, diagram(
  spacing: 15pt,
  cell-size: (80mm, 20mm),
  edge-stroke: 1pt,
  node-stroke: 1pt,
  node-inset: 8pt,
  node-corner-radius: 5pt,
  node((0, 0), "This is a simple example showing how stop word removal works."),
  edge([], "-|>"),
  node((0, 1), "simple example showing stop word removal works"),
))

#pagebreak()

= STEMMING

Stemming is a text preprocessing technique in NLP that reduces words to their root or
base form by removing prefixes and suffixes. It helps simplify and standardize text,
making text analysis and processing more efficient.
- Simplifies words into a common root form
- Improves text processing and analysis efficiency
- Commonly used in text classification and information retrieval
- Helps reduce redundancy in text data
- May sometimes reduce readability or produce inaccurate root words

== Types

/ Porter's Stemmer: Porter's Stemmer is one of the most widely used stemming
  algorithms in NLP. It removes common suffixes from English words using a set of
  predefined rules to produce root forms.
  - Simple, fast and efficient stemming algorithm
  - Removes common suffixes from words
  - Mainly designed for the English language
  - Widely used in text preprocessing tasks
  - Stemmed words may not always be meaningful dictionary words
/ Snowball Stemmer: Snowball Stemmer is an improved version of Porter’s Stemmer, also
  known as Porter2. It is faster, more aggressive, and supports multiple languages
  for stemming tasks.
  - Improved and faster version of Porter’s Stemmer
  - Removes suffixes more effectively
  - Supports multiple languages
  - Commonly used for multilingual text processing
  - Produces more consistent stemming results
/ Lancaster Stemmer: Lancaster Stemmer is a fast and aggressive stemming algorithm
  that reduces words to very short root forms using iterative rule-based processing.
  - Faster and more aggressive than many other stemmers
  - Applies rules repeatedly to reduce words
  - Can produce very short or distorted stems
  - Useful for applications requiring fast text processing
  - May reduce accuracy due to over-stemming
/ Regexp Stemmer: Regexp Stemmer is a flexible stemming algorithm that uses regular
  expressions (regex) to remove word suffixes based on custom rules.
  - Allows custom stemming rules using regex
  - Useful for domain-specific text processing
  - Provides flexible and rule-based stemming
  - Requires manual rule creation
  - Can be slower for large datasets
/ Krovetz Stemmer: Krovetz Stemmer is a linguistically aware stemming algorithm
  developed by Robert Krovetz. It focuses on preserving the actual meaning of words
  while converting them into their root forms.
  - Preserves linguistic meaning more accurately
  - Handles plural and tense conversions effectively
  - Produces more meaningful root words
  - Slower compared to many other stemmers
  - May be less efficient for very large datasets

== Applications

/ Search Engines: Stemming improves query matching by treating different
  morphological forms of a word as the same term, thereby increasing recall in search
  results.
/ Information Retrieval Systems: It helps retrieve relevant documents even when query
  terms and document terms differ in grammatical form.
/ Document Indexing: It reduces the number of unique terms stored in indexes,
  improving storage efficiency and retrieval speed.
/ Text Classification: It simplifies feature representation by grouping related word
  forms under a single stem.
/ Keyword Matching Systems: Stemming enables approximate matching of keywords in
  rule-based or lightweight NLP systems.

#pagebreak()

= PORTER STEMMER

#import "porter_stemmer.typ" as porter_stemmer
#porter_stemmer

#pagebreak()

= LEMMATIZATION

Lemmatization is a text preprocessing technique in Natural Language Processing (NLP)
that converts words into their base or dictionary form called a lemma. Unlike
stemming, it considers the meaning and part of speech of words, making the output
more accurate and meaningful.

For instance:
- The word "better" has "good" as its lemma. This link is missed by stemming, as it
  requires a dictionary look-up.
- The word "walk" is the base form for the word "walking", and hence this is matched
  in both stemming and lemmatization.
- The word "meeting" can be either the base form of a noun or a form of a verb ("to
  meet") depending on the context. eg: "in our last meeting" or "We are meeting again
  tomorrow". Unlike stemming, lemmatization attempts to select the correct lemma
  depending on the context.

== Types

/ Rule Based Lemmatization: In rule-based lemmatization, predefined rules are applied
  to a word to remove suffixes and get the root form. This approach works well for
  regular words but may not handle irregularities well.
/ Dictionary-Based Lemmatization: It uses a predefined dictionary or lexicon such as
  WordNet to look up the base form of a word. This method is more accurate than
  rule-based lemmatization because it accounts for exceptions and irregular words.
/ Machine Learning-Based Lemmatization: It uses algorithms trained on large datasets
  to automatically identify the base form of words. This approach is highly flexible
  and can handle irregular words and linguistic nuances better than the rule-based
  and dictionary-based methods.

== Advantages

- Reduces the number of unique words in datasets
- Improves memory and computational efficiency
- Enhances search and information retrieval accuracy
- Makes text data more consistent for NLP models
- Improves prediction accuracy and context understanding

== Disadvantages

- Slower than stemming because of dictionary and grammar analysis
- Not ideal for real-time applications requiring fast processing
- Can produce ambiguous results for words with multiple meanings
- Requires more computational resources compared to simpler techniques

#pagebreak()

= STEMMING VS LEMMATIZATION

#table(
  columns: (22%, auto, auto),
  [ASPECT], [STEMMING], [LEMMATIZATION],

  [Definition],
  [Reduces words to their root form (stem)],
  [Converts words to their base or dictionary form (lemma)],

  [Output Validity],
  [May generate non-dictionary words],
  [Produces valid dictionary words],

  [Complexity],
  [Lower complexity, context-agnostic],
  [Higher complexity, context-aware],

  [Algorithms],
  [Uses rule-based algorithms like Porter, Snowball and Lancaster Stemmers],
  [Uses dictionaries, context and morphological analysis],

  [Context Awareness],
  [No context is considered],
  [Considers the context and part of speech],

  [Part of Speech],
  [Does not consider part of speech],
  [Uses part of speech and context],

  [Processing Speed],
  [Faster and simpler process],
  [More accurate but computationally heavier],

  [Accuracy],
  [Less accurate, may produce non-meaningful stems],
  [Produces more accurate and meaningful words],

  [Use in Search Engines],
  [Useful for quick search indexing],
  [Better search results through understanding context],

  [Text Analysis],
  [Used for initial stages of preprocessing to reduce word variability],
  [Essential for tasks needing accurate word forms (eg: sentiment analysis, topic
    modeling)],

  [Machine Translation],
  [Less common due to potential inaccuracy],
  [Helps in producing grammatically correct translations],

  [Information Retrieval],
  [Useful for reducing data dimensionality],
  [Suitable for detailed and precise analysis],

  [Output Example],
  ["Running" → "run" or "runn", "Better" → "bett"],
  ["Running" → "run", "Better" → "good"],
)

#pagebreak()

= POS TAGGING

Parts of Speech (PoS) tagging is a fundamental task in Natural Language Processing
(NLP) where each word in a sentence is assigned a grammatical category such as noun,
verb, adjective or adverb.
- This process help machines to understand the structure and meaning of sentences by
  identifying the roles of words and their relationships.
- Analyzes the context of words to determine their correct part of speech
- Improves text analysis, parsing, machine translation, and information extraction
- Widely used in text classification, sentiment analysis, chatbots, and search engine

== Types

/ Rule-Based Tagging: Rule-based POS tagging assigns POS tags based on predefined
  grammatical rules. These rules are crafted based on morphological features (like
  word endings) and syntactic context, making the approach highly interpretable and
  transparent.
/ Transformation-Based Tagging: TBT refines POS tags through a series of
  context-based transformations. Unlike statistical taggers that rely on
  probabilities or rule-based taggers, it starts with initial tags and improves them
  iteratively by applying transformation rules.

/ Statistical POS Tagging: It uses probabilistic models to assign grammatical
  categories (e.g noun, verb, adjective) to words in a text. Unlike rule-based
  methods which rely on handcrafted rules, it learns patterns from large annotated
  corpora using machine learning techniques. \
  These models calculate the likelihood of a tag based on a word and its context,
  helping to resolve ambiguities and handle complex grammar. Common models include:
  - Hidden Markov Models (HMMs)
  - Conditional Random Fields (CRFs)

== Advantages

/ Text Simplification: POS tagging can break down complex sentences into simpler
  parts, making them easier to understand.
/ Improved Search: It improves information retrieval by categorizing words, making it
  easier to index and search text.
/ Named Entity Recognition (NER): It helps identify names, places and organizations
  by recognizing the role of words in a sentence.

== Challenges

/ Ambiguity: Words can have multiple meanings depending on the context which can make
  tagging difficult.
/ Idiomatic Expressions: Informal language and idioms may be hard to tag correctly.
/ Out-of-Vocabulary Words: Words that haven’t been seen before can lead to incorrect
  tagging.
/ Domain Dependence: Models may not work well outside the specific language domain
  they were trained on.

#pagebreak()

= HIDDEN MARKOV MODEL

// https://web.stanford.edu/~jurafsky/slp3/A.pdf

#img("assets/hmm.svg", caption: [A hidden Markov model for relating numbers of ice
  creams eaten by Jason (the observations) to the weather (H or C, the hidden
  variables)])

#img("assets/hmm2.svg")

== Viterbi Algorithm

For any model, such as an HMM, that contains hidden variables, the task of
determining which sequence of variables is the underlying source of some sequence of
observations is called the decoding task. In the ice-cream domain, given a sequence
of ice-cream observations 3 1 3 and an HMM, the task of the decoder is to find the
best hidden weather sequence (HHH).

We might propose to find the best sequence as follows: For each possible hidden state
sequence (HHH, HHC, HCH, etc.), we could run the forward algorithm and compute the
likelihood of the observation sequence given that hidden state sequence. Then we
could choose the hidden state sequence with the maximum observation likelihood. It
should be clear from the previous section that we cannot do this because there are an
exponentially large number of state sequences.

Instead, the most common decoding algorithms for HMMs is the Viterbi algorithm. Like
the forward algorithm, Viterbi is a kind of dynamic programming that makes uses of a
dynamic programming trellis

#pagebreak()

= NAMED ENTITY RECOGNITION

Named Entity Recognition (NER) in NLP focuses on identifying and categorizing
important information known as entities in text. These entities can be names of
people, places, organizations, dates, etc. It helps in transforming unstructured text
into structured information which helps in tasks like text summarization, knowledge
graph creation and question answering.

It helps in handling ambiguity by analyzing surrounding words, structure of sentence
and the overall context to make the correct classification. It means context can
change based on entity’s meaning.

== Methods of Named Entity Recognition

/ Lexicon Based Method: This method uses a dictionary of known entity names. This
  process involves checking if any of these words are present in a given text.
  However, this approach isn't commonly used because it requires constant updating
  and careful maintenance of the dictionary to stay accurate and effective.
/ Rule Based Method: It uses a set of predefined rules which helps in extraction of
  information. These rules are based on patterns and context. Pattern-based rules
  focus on the structure and form of words helps in looking at their morphological
  patterns. On the other hand context-based rules focus on the surrounding words or
  the context in which a word appears within the text document.
/ Machine Learning-Based Method: There are two main types of category in this:
  / Multi-Class Classification: Trains a classifier to assign each entity to
    predefined categories using labeled data.
  / Conditional Random Field (CRF): It is implemented by both NLP Speech Tagger and
    NLTK. It is a probabilistic model that understands the sequence and context of
    words which helps in making entity prediction more accurate.
/ Deep Learning Based Method:
  / Word Embeddings: Represent words as dense vectors that capture semantic meaning.
  / Neural Networks: Models like BiLSTM, CNN and Transformers learn contextual
    patterns automatically.
  / High Accuracy: Performs well on large and diverse datasets.

#pagebreak()

= STATIC WORD EMBEDDING

In Feature Engineering, our main agenda is to represent the text in the numeric
vector in such a way that the ML algorithm can understand the text attribute. In NLP
this process of feature engineering is known as Text Representation or Text
Vectorization.

The conventional method assigns each distinct vocabulary word a unique ID and uses
these IDs to represent words in a sentence. Since every vocabulary word becomes a
feature, a large vocabulary results in a high-dimensional feature space.

== One-Hot Encoding

One-hot encoding is a simple technique used to represent words or labels as numerical
vectors.

In one-hot encoding each unique word is mapped to a binary vector where only one
position has the value 1 and all others are 0. The length of the vector equals the
size of the vocabulary making each word uniquely identifiable.

#img("assets/onehot.webp", width: 80%)

== Bag-of-Words (BoW)

In Natural Language Processing (NLP), text data must be converted into numerical form
so that machine learning algorithms can process it. The Bag of Words (BoW) model is a
simple and commonly used method for this purpose.

It is a list of all unique words from the entire dataset. Each word in the vocabulary
corresponds to a feature in the model. Each document is represented as a vector where
each element shows the frequency of the words from the vocabulary in that document.
The frequency of each word is used as a feature for the model.

- Converts text (sentence, paragraph, or document) into a collection of words
- Counts how often each word appears in the text
- Ignores word order and grammar, focusing only on frequency

/ Advantages:
  / Simplicity: It is easy to implement and computationally efficient.
  / Versatility: It can be used for various NLP tasks such as text classification,
    sentiment analysis and document clustering.
  / Interpretability: The resulting vectors are interpretable which makes it easy to
    understand which words are most important in a document.

/ Limitations:
  / Loss of Context: It ignores word order and context which means it might miss
    important relationships between words.
  / Sparsity: When working with large datasets, most word vectors will be sparse
    (containing mostly zeros) which can lead to inefficiency.
  / Limited Semantic Understanding: The model doesn’t capture the meaning of words
    which can be important for some NLP tasks.

== Bag of n-grams

In Bag of Words, there is no consideration of the phrases or word order. Bag of
n-gram tries to solve this problem by breaking text into chunks of n continuous
words.

== TF-IDF

/ Term Frequency (TF): TF measures how often a word occurs in the given document. it
  is the ratio of the number of occurrences of a term or word (t) in a given document
  (d) to the total number of terms in a given document (d).
/ Inverse document frequency (IDF): IDF measures the importance of the word across
  the corpus. it down the weight of the terms, which commonly occur in the corpus,
  and up the weight of rare terms.

$
      "TF" & = "count of a word" / "total num of words" \
     "IDF" & = log("total documents" / "total num of docs where word is present") \
  "TF-IDF" & = "TF" * "IDF"
$

#pagebreak()

= NEURAL EMBEDDING

== Word2Vec

In natural language processing, Word2Vec is a technique for obtaining vector
representations of words as word embeddings. This helps computers understand the
piece of text. These vectors capture information about the meaning of a word based on
its surrounding words in a piece of text. Once trained, the model can be used to find
words with similar meanings or usage, while its embeddings can serve as inputs to
systems for search and classification.

Word2Vec relies on the distributional hypothesis: "linguistic items with similar
distributions have similar meanings". If a model scans millions of sentences like
"The #box(line(length: 1.2cm)) chased the mouse" and "The #box(line(length: 1.2cm))
sat on the mat," it learns that words filling those blanks share semantic properties.
Because the resulting representations are vectors, relationships between words show
up as consistent directions in space. The classic example is vector arithmetic:

#img("assets/w2v.jpg", width: 40%, caption: "Visual illustration of word embeddings")

Word2Vec uses a simple, shallow neural network (just one hidden layer) trained on a
fake prediction task. Once training is complete, the prediction layer is discarded
and the learned weights become the word vectors. It can be trained in one of two
ways:

#grid(
  columns: (66%, auto),
  gutter: 20pt,
  terms.item("CBOW (Continuous Bag of Words)", [The idea of CBOW is to represent each
    word with a vector, such that it is possible to predict a word using the sum of
    the vectors of its neighbors. Specifically, for each word $w_i$ in the corpus,
    the one-hot encoding of the word is used as the input to the neural network. The
    output of the neural network is a probability distribution over the dictionary,
    representing a prediction of individual words in the neighborhood of $w_i$.]),
  img("assets/cbow.svg", caption: [The word "loves" is the target word to predict
    based on the surrounding words.]),

  terms.item("Skip Gram", [The idea of skip-gram is to represent each word with a
    vector, such that it is possible to predict the vectors of its neighbors using
    the vector of a word. \
    The architecture is same as CBOW, but the input and the output are switched.
    Specifically, for each word $w_i$ in the corpus, the one-hot encoding of the word
    is used as the input to the neural network. The output of the neural network is a
    probability distribution over the dictionary, representing a prediction of
    individual words in the neighborhood of $w_i$.]),
  img("assets/skip-gram.svg", caption: [The word "loves" is the target word used to
    predict similarity to its surrounding words.]),
)

== Pre-Trained Word Embeddings

+ / GloVe: GloVe learns word vectors from global word-word co-occurrence statistics.
    It builds a co-occurrence matrix showing how often words appear together, then
    learns vectors that capture these patterns.
+ / Fasttext: FastText extends Word2Vec by representing words using character
    n-grams. This helps capture both semantic and morphological information, and
    allows representations to be generated for previously unseen words. \
    FastText extends traditional word embedding models by representing words as
    collections of character n-grams rather than treating them as single units. This
    approach helps capture word structure and generate embeddings for unseen words.
+ / BERT (Bidirectional Encoder Representations from Transformers): BERT is a
    commonly used state-of-the-art deep learning model for various NLP tasks. \
    Old models used to read text in only one direction (mostly left to right). But
    BERT has a bidirectionality feature that enables to processing of the text from
    both directions i.e. left to right and right to left. For this feature, BERT can
    effectively analyze the context of each word by considering all the words in the
    sentence.

#pagebreak()

= SEMANTIC ANALYSIS

// https://www.geeksforgeeks.org/nlp/understanding-semantic-analysis-nlp/

Semantic Analysis is a subfield of Natural Language Processing (NLP) that attempts to
understand the meaning of Natural Language. Understanding Natural Language might seem
a straightforward process to us as humans. However, due to the vast complexity and
subjectivity involved in human language, interpreting it is quite a complicated task
for machines. Semantic Analysis of Natural Language captures the meaning of the given
text while taking into account context, logical structuring of sentences and grammar
roles.

Semantic Analysis of Natural Language can be classified into two broad parts:
/ Lexical Semantic Analysis: Lexical Semantic Analysis involves understanding the
  meaning of each word of the text individually. It basically refers to fetching the
  dictionary meaning that a word in the text is deputed to carry.
/ Compositional Semantics Analysis: Although knowing the meaning of each word of the
  text is essential, it is not sufficient to completely understand the meaning of the
  text. Hence, under Compositional Semantics Analysis, we try to understand how
  combinations of individual words form the meaning of the text.

== Tasks involved in Semantic Analysis

/ Word Sense Disambiguation: In Natural Language, the meaning of a word may vary as
  per its usage in sentences and the context of the text. Word Sense Disambiguation
  involves interpreting the meaning of a word based upon the context of its
  occurrence in a text. Thus, the ability of a machine to overcome the ambiguity
  involved in identifying the meaning of a word based on its usage and context is
  called Word Sense Disambiguation.
/ Relationship Extraction: Another important task involved in Semantic Analysis is
  Relationship Extracting. It involves firstly identifying various entities present
  in the sentence and then extracting the relationships between those entities.

== Elements of Semantic Analysis

/ Hyponymy: A term that is an instance of a generic term. They can be understood by
  taking class-object as an analogy. \
  example: `Color` is a hypernymy while `grey`, `blue`, `red`, etc, are its hyponyms.
/ Homonymy: Two or more lexical terms with the same spellings but completely distinct
  in meaning. For example: `Rose` might mean `the past form of rise` or `a flower`, -
  same spelling but different meanings; hence, `rose` is a homonymy.
/ Synonymy: When two or more lexical terms that might be spelt distinctly have the
  same or similar meaning, they are called Synonymy. For example: (Job, Occupation),
  (Large, Big), (Stop, Halt).
/ Antonymy: A pair of lexical terms that have contrasting meanings - they are
  symmetric to a semantic axis. For example: (Day, Night), (Hot, Cold), (Large,
  Small).
/ Polysemy: Lexical terms that have the same spelling but multiple closely related
  meanings. It differs from homonymy because the meanings of the terms need not be
  closely related in the case of homonymy. For example: `man` may mean `the human
  species` or `a male human` or `an adult male human` - since all these different
  meanings bear a close association, the lexical term `man` is a polysemy.
/ Meronomy: A relationship wherein one lexical term is a constituent of some larger
  entity. For example: `Wheel` is a meronym of `Automobile`

#pagebreak()

= SENTIMENT ANALYSIS

Sentiment analysis is a Natural Language Processing (NLP) technique used to determine
the emotional tone, attitude, or opinion expressed in a piece of text. By analyzing
words, phrasing, and context, NLP models classify whether the underlying sentiment is
positive, negative, neutral, or reflects a specific emotion or intent. Businesses
commonly use it to analyze customer reviews, social media mentions, survey responses,
and support tickets at scale.

== Advantages

/ Customer Feedback Analysis: Analyze reviews and surveys to identify issues and
  improve customer satisfaction.
/ Brand Reputation Management: Track public sentiment across social media and review
  platforms in real-time.
/ Product and Marketing Improvement: Evaluate product features and campaign
  performance using customer reactions.
/ Scalable and Cost-Effective Analysis: Process large volumes of text quickly with
  reduced manual effort.
/ Improved Decision-Making: Support better business strategies and personalized
  customer experiences using sentiment insights.

== Types

+ Fine-Grained Sentiment Analysis
  - Fine-grained sentiment analysis rates sentiment on multiple levels rather than
    just positive, negative or neutral.
  - It can categorise text as very positive, positive, neutral, negative or very
    negative, often using a numerical scale like 1--5 stars.
  - For example, product review ratings on e-commerce platforms.
+ Emotion Detection
  - Emotion detection identifies specific emotions in text such as joy, sadness,
    anger, fear, or excitement.
  - It helps understand deeper emotional context beyond simple positive, negative, or
    neutral sentiment classification.
+ Aspect-Based Sentiment Analysis
  - Aspect-based sentiment analysis focuses on specific features or attributes of a
    product or service.
  - For a smartphone review, it separately analyzes battery, screen, camera and
    performance to understand customer sentiment for each aspect.
+ Multilingual Sentiment Analysis
  - Multilingual sentiment analysis works on text written in multiple languages.
  - It is highly challenging due to variations in grammar, syntax and cultural
    expressions across languages but it is essential for global applications.
+ Intent-Based Sentiment Analysis
  - Intent-based sentiment analysis identifies the underlying intention behind the
    text in addition to its sentiment.
  - For example, Detecting purchase intent from reviews mentioning discounts, deals
    or offers in e-commerce.

== Approaches to Sentiment Analysis

/ Rule-Based Approach: The rule-based approach relies on predefined lexicons and
  rules to classify text as positive, negative or neutral.
  - Counts positive and negative words using a sentiment dictionary.
  - Handles simple phrases well, including some negations like “not bad”.
  - Easy to implement, interpretable, no training required.
  - Hard to scale, limited accuracy for complex sentences, requires continuous
    lexicon updates.
/ Machine Learning Approach: The machine learning (ML) approach trains models to
  automatically learn sentiment patterns from labeled data.
  - Algorithms include Naive Bayes, Support Vector Machines (SVM), Random Forest and
    others.
  - Text is converted into numeric features using TF-IDF or Bag-of-Words.
  - Can handle large datasets, captures complex patterns and relationships.
  - Requires large labeled datasets, domain-specific models and retraining needed for
    new domains.
/ Neural Network / Deep Learning Approach: This approach uses neural networks to
  capture contextual and sequential information in text.
  - Common architectures include RNN, LSTM, GRU and Transformers.
  - Excels at handling long sentences and context-aware sentiment.
  - High accuracy, captures context and nuances, state-of-the-art performance.
  - Computationally expensive and hence requires significant training data.
/ Hybrid Approach: The hybrid approach combines rule-based and ML/deep learning
  methods to improve both speed and accuracy.
  - Uses the lexicon-based rules for quick initial classification.
  - Uses ML or deep learning to refine predictions and handle complex sentences.
  - Better accuracy than individual approaches, adaptable.
  - Complex to implement, requires integration of multiple systems.

#pagebreak()

= SENTIMENT ANALYSIS METRICS

Evaluating a sentiment analysis model depends on how the task is framed most commonly
as a classification problem (Positive / Negative / Neutral), though sometimes as a
regression or ordinal scale problem (eg: 1 to 5 stars).

== Core Classification Metrics (Most Common)

For standard polarity classification (Positive, Negative, Neutral), predictions fall
into four buckets: True Positives (TP), True Negatives (TN), False Positives (FP),
and False Negatives (FN).

#[
  #let TP = [TP]
  #let TN = [TN]
  #let FP = [TP]
  #let FN = [TN]

  #table(
    columns: (auto, auto),
    inset: 20pt,
    [METRIC], [FORMULA],

    [Accuracy], $display((TP + TN) / (TP + TN + FP + FN))$,

    [Precision], $display(TP / (TP + FP))$,

    [Recall], $display(TP / (TP + FN))$,

    [F1-Score],
    $display(2 times ("Precision" times "Recall") / ("Precision" + "Recall"))$,
  )
]

== Multi-Class Averaging Methods

When you have three or more classes (like Positive, Negative, and Neutral),
Precision, Recall, and F1-Score are computed per class and combined using one of
three averaging strategies:

/ Macro Average: Calculates the metric for each class independently, then takes the
  unweighted mean. This treats rare classes (eg: a small number of Negative reviews)
  just as seriously as common ones.
/ Weighted Average: Averages each class's metric weighted by the number of true
  examples (support) in that class. Better reflects overall performance on the real
  distribution of your data.
/ Micro Average: Pools all TPs, FPs, and FNs globally across all classes before
  computing the metric. For single-label sentiment classification, Micro F1 is equal
  to overall Accuracy.

== Diagnostic & Threshold-Independent Metrics

/ Confusion Matrix: A grid showing actual labels vs.~predicted labels. It is
  especially useful for spotting where errors happen for instance, whether the model
  frequently confuses Neutral reviews with Positive ones, or Negative with Positive
  (a much worse error).
/ ROC-AUC (Receiver Operating Characteristic -- Area Under Curve): Measures how well
  the model separates classes across all probability thresholds (usually done
  One-vs-Rest for multi-class sentiment). An AUC of `0.5` is random guessing, while
  `1.0` is perfect separation.
/ Log Loss (Cross-Entropy Loss): Evaluates the confidence of the model's predicted
  probabilities, heavily penalizing predictions that are both confident and wrong.

== Metrics for Fine-Grained / Star-Rating Sentiment

If your model predicts an intensity score or star rating (eg: 1 to 5 stars), standard
accuracy treats predicting 4 stars for a 5-star review as just as wrong as predicting
1 star. These metrics account for distance:

/ Mean Absolute Error (MAE): Average absolute difference between predicted and actual
  scores.
/ Mean Squared Error (MSE) / RMSE: Like MAE, but squares the errors penalizing
  extreme mistakes (predicting 1 star for a 5-star review) much more heavily.
/ Cohen's Kappa (Weighted): Measures agreement between the model and human labels
  while correcting for agreement that happens purely by chance.

== Choosing the Right Metric

/ Balanced dataset (eg: 50% Positive, 50% Negative): Accuracy and F1-Score are both
  reliable.
/ Imbalanced dataset (eg: 85% Positive, 15% Negative): Use Macro F1-Score and inspect
  the Confusion Matrix a dummy model that always predicts "Positive" would still
  score 85% accuracy while catching zero negative feedback.
/ Probabilistic models (like Naive Bayes): Pair F1-Score with Log Loss or ROC-AUC to
  check how well-calibrated the model's probabilities are.

#pagebreak()

= SENTICNET

SenticNet is a publicly available knowledge base and AI framework designed for
sentiment analysis and emotion AI. Unlike word2vec, which learns word meaning purely
from statistical patterns in text, SenticNet maps natural language concepts to
structured commonsense and emotional metadata.

Traditional keyword-based sentiment analysis fails when emotions are expressed
implicitly rather than through obvious words like "good" or "bad". SenticNet solves
this by moving from the word level to the concept level. Instead of simply counting
words, it decomposes text into underlying concepts and looks up what those concepts
relate to and how they make people feel.

#grid(
  columns: (55%, auto),
  [
    == Hourglass Representation

    At the heart of SenticNet is a biologically inspired psychological model called
    the Hourglass of Emotions. Rather than labeling text with a single flat bucket
    (like just positive or negative), it measures every concept along four
    independent affective dimensions (called sentics):

    / Pleasantness: How positive or negative the experience feels (eg: joy vs.
      grief).
    / Attention: How much focus or interest it draws (eg: interest vs. boredom).
    / Sensitivity: The level of emotional intensity or arousal (eg: anger vs. fear).
    / Aptitude: Confidence, trust, or social disposition toward something (eg: trust
      vs. disgust).

    From these scores, SenticNet outputs structured information for any concept or
    phrase including its polarity score (typically ranging from negative to
    positive), mood tags (such as `#joy` or `#delight`), and semantically related
    concepts.

  ],
  img("assets/hourglass.jpg"),
)

/ Strengths: Because it relies on structured commonsense rules and explicit emotion
  scores, it is highly transparent you can inspect why a system labeled a sentence as
  positive or negative. It also supports multilingual analysis and performs well on
  nuanced tasks like sarcasm detection, emotion classification, and mental health
  prediction.
/ Trade-offs: Maintaining and expanding a symbolic knowledge base is more structured
  and complex than simply training an end-to-end neural network on raw text. For
  open-ended text generation or broad reasoning outside affective computing,
  general-purpose LLMs are much more flexible.

#table(
  columns: (19%, auto, auto),
  [FEATURE], [WORD2VEC], [SENTICNET],

  [Core Nature],
  [Unsupervised machine learning model / embedding algorithm],
  [Public knowledge base & neurosymbolic AI framework],

  [Primary Goal],
  [General-purpose semantic & syntactic representation for any NLP task],
  [Sentiment analysis, emotion recognition, and commonsense affective reasoning],

  [How It Learns],
  [Purely statistical: predicts words from neighboring words in raw text (CBOW /
    Skip-gram)],
  [Neurosymbolic: combines neural models with structured symbolic commonsense rules
    and primitives],

  [Unit of Analysis],
  [Individual words (tokens)],
  [Single-word and multi-word concepts (eg: \"cold feet\", \"flat tire\") mapped to
    primitives],

  [Output Format],
  [Dense numerical vector (typically 100--300 abstract dimensions)],
  [Interpretable metadata: polarity score, 4 sentic emotion dimensions, mood tags,
    related concepts],

  [Interpretability],
  [Low (Black-box): individual numbers inside a vector have no human-readable
    meaning],
  [High (Explainable): you can inspect the exact concepts, primitives, and emotion
    scores driving a label],

  [Handling Antonyms / Sentiment],
  [Weak out of the box---words like \"good\" and \"bad\" appear in similar contexts,
    so their vectors often sit close together],
  [Strong---explicitly separates emotional polarity and intent (eg: pleasantness,
    sensitivity)],
)

#pagebreak()

= NAIVE BAYES SENTIMENT ANALYSIS

Naive Bayes is one of the classic, foundational machine learning algorithms used for
sentiment analysis. It is a probabilistic classifier based on Bayes' Theorem that
calculates the probability that a piece of text belongs to a specific sentiment class
(like Positive or Negative) based on the words it contains.

Formula:

$
  P("Sentiment" | "Words") = (P("Words" | "Sentiment") times P("Sentiment")) / P("Words")
$

/ $P("Sentiment" | "Words")$: The probability of the sentiment (eg: Positive) given
  the words in the text.
/ $P("Words" | "Sentiment")$: How likely those specific words are to appear in a
  Positive review.
/ $P("Sentiment")$: The prior probability how common Positive vs. Negative reviews
  are overall in your training data.
/ $P("Words")$: The overall probability of seeing those words (since it is identical
  for every sentiment class being compared, it is usually ignored during
  classification).

Steps:

+ Preprocessing the Text Raw text is cleaned by lowercasing, removing punctuation,
  and optionally stripping out common "stop words" (like the, is, and) or reducing
  words to their root forms (stemming/lemmatization).
+ Feature Extraction (Bag of Words) Each text is converted into word counts or
  frequencies usually using a Bag of Words (BoW) or TF-IDF representation. (For
  sentiment analysis, the Multinomial Naive Bayes variant is the most common choice
  because it works with word counts.)
+ Training the Model The model reads a labeled dataset of reviews and counts:
  - How many reviews are Positive vs. Negative (to get the prior probabilities).
  - How often each word appears in Positive reviews vs. Negative reviews (to get the
    likelihoods).
+ Handling Unseen Words (Laplace Smoothing) If a test review contains a word the
  model never saw during training, its probability would be `0`, which would wipe out
  the entire multiplied score. To prevent this, Laplace smoothing (usually adding `1`
  to every word count) ensures no word has a zero probability.
+ Prediction (Avoiding Underflow) Because multiplying many tiny probabilities
  together quickly produces numbers too small for a computer to store accurately,
  implementations add the logarithms of the probabilities instead. Whichever
  sentiment class gets the highest final score wins.

#pagebreak()

= LANGUAGE MODEL

Language models are an important part of NLP. They learn patterns in language and
assign probabilities to word or token sequences, allowing them to predict the next
token, complete sequences and estimate how likely a sequence is.
- A language model is a statistical model that is used to predict the probability of
  a sequence of words.
- It learns the structure and patterns of a language from a given text corpus and can
  be used to generate new text that is similar to the original text.
- Language models are a fundamental component of many natural language processing
  (NLP) tasks, such as machine translation, speech recognition, and text generation.

A language model is a computational model that predicts sequences in natural
language. Language models are useful for a variety of tasks, including speech
recognition, machine translation, natural language generation (generating more
human-like text), optical character recognition, route optimization, handwriting
recognition, grammar induction, information retrieval and disaster response.

#pagebreak()

= PURE STATISTICAL LANGUAGE MODELS

Statistical language models estimate the probability of a sequence using statistics
collected from a training corpus. Traditional statistical approaches generally use a
limited amount of preceding context.

== N-gram Language Models

N-gram models are simple and relatively efficient, but their fixed context limits
their ability to capture long-range dependencies. They can also suffer from data
sparsity when particular word sequences are rare or absent from the training corpus.

$
  P(w_i|w_(i-1)) & = c(w_(i-1), w_(i)) / (sum c(w_(i-1), w_(i))) \
$

/ Examples:
  / Unigram: Considers one word at a time.
  / Bigram: Uses the previous one word.
  / Trigram: Uses the previous two words.

#pagebreak()

= N-GRAM DISCOUNTING AND SMOOTHING

In n-gram models, the probability of a word $w_n$ given its preceding words (context)
is typically estimated based on frequency counts from a corpus. However, many word
sequences might not appear in the training data, leading to zero probabilities for
these unseen n-grams. Discounting methods adjust the probability of observed n-grams
downward, freeing up probability mass that can be reassigned to unseen n-grams,
thereby preventing the model from assigning zero probability to any sequence.

/ Absolute Discounting: Absolute discounting is a straightforward approach where a
  fixed discount D is subtracted from the count of each observed n-gram. The
  remaining probability mass is then redistributed to account for unseen n-grams.
  $
    P(w_i∣w_(i-1), dots, w_(i-n+1)) =
    max(c(w_i)-D, 0) / c(w_(i-1), dots, w_(i-n+1))
    + lambda P(w_i∣w_(i-1), dots, w_(i-n+2))
  $
  where $lambda$ is a normalization factor that ensures the probabilities sum to one.
  This method ensures that even if an n-gram has been observed, it is slightly
  discounted to make room for unseen n-grams, which are assigned a small probability.

/ Good-Turing Discounting: Good-Turing discounting is based on the principle of
  frequency of frequencies. It estimates the probability of an n-gram by considering
  the likelihood of encountering unseen events, derived from how often n-grams with
  similar frequencies occur.

  Basic idea: use the frequency of things you have seen once to estimate the
  probability of things you have seen zero times

/ Laplacian (Add-1) smoothing: \
  Advantage:
  - Very simple to implement
  Disadvantage:
  - Takes away too much probability mass from seen events.
  - Assigns too much total probability mass to unseen events.
  $
    P_"Lap"(w_i|w_(i-1)) & = (1 + c(w_(i-1), w_(i))) / (sum 1 + c(w_(i-1), w_(i))) \
    P_"Lap"(w_i|w_(i-1)) & = (1 + c(w_(i-1), w_(i))) / (V + sum c(w_(i-1), w_(i))) \
  $

/ Add-k smoothing:
  $
    P_"Add-k"(w_i|w_(i-1)) & = (k + c(w_(i-1), w_(i))) / (k V + sum c(w_(i-1), w_(i))) \
  $

/ Kneser-Ney smoothing: Kneser-Ney smoothing is one of the most sophisticated and
  widely used discounting techniques. It extends absolute discounting by adjusting
  not only the observed n-gram probabilities but also the back-off distribution.

  $
    P_"KN" (w_n | w_(n-1), w_(n-2) , dots) =
    (max(c(w_n) - D, 0))/(c(w_(n - 1) , w_(n - 2) , dots)) +
    lambda P_"KN" (w_n | w_(n - 1) , dots)
  $

/ Backoff: backoff gives up the idea of trying to make the language model a true
  probability distribution. There is no discounting of the higher-order
  probabilities. If a higher-order n-gram has a zero count, we simply backoff to a
  lower order n-gram, weighed by a fixed (context-independent) weight.
  $
    P(w_i|w_(i-1), dots, w_(i-N)) = cases(
      display(c(w_(i), dots, w_(i-N)) / c(w_(i−1), dots, w_(i−N))) & "if" c(w_(i), dots, w_(i-N)) > 0,
      lambda_N P(w_i|w_(i-1), dots, w_(i−N+1)) quad & "else"
    )
  $

#pagebreak()
#lorem(200)
#pagebreak()
