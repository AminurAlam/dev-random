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

- data collection
  - public (kaggle)
  - private
  - forum
- data preprocessing
  - Tokenization
    - sentence
    - word
- feature engineering
  - BOW
  - TF-IDF
  - word2vec
  - SentiNet
- model
  - probabilistic
  - language model
- evaluation of model

#line(length: 70%)

+ lexical analysis
  - Tokenization
    - sentence
    - word
  - morphological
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

== Tokenization Methods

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

#table(
  columns: (18%, auto, auto),
  [FEATURE], [STEMMING], [LEMMATIZATION],

  [Output],
  [Reduces words to their root form, which may not be a valid word],
  [Reduces words to their base form (lemma), producing a meaningful word],

  [Approach],
  [Uses simple rule-based methods],
  [Considers meaning and context of the word],

  [Processing Speed],
  [Faster and simpler process],
  [More accurate but computationally heavier],

  [Part of Speech],
  [Does not consider part of speech],
  [Uses part of speech and context],

  [Context Awareness],
  [No context is considered],
  [Considers the context and part of speech],

  [Output Validity],
  [May generate non-dictionary words],
  [Produces valid dictionary words],

  [Example], [Better → Bet], [Better → Good],
)

#pagebreak()

= LEMMATIZATION

Lemmatization is a text preprocessing technique in Natural Language Processing (NLP)
that converts words into their base or dictionary form called a lemma. Unlike
stemming, it considers the meaning and part of speech of words, making the output
more accurate and meaningful.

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

#pagebreak()

= FEATURE ENGINEERING

== One-Hot Encoding

One-hot encoding is a simple technique used to represent words or labels as numerical
vectors.

In one-hot encoding each unique word is mapped to a binary vector where only one
position has the value 1 and all others are 0. The length of the vector equals the
size of the vocabulary making each word uniquely identifiable.

#img("../assets/onehot.webp")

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

== TF-IDF

$
      "TF" & = "count of a word" / "total num of words" \
     "IDF" & = log("total documents" / "total num of docs where word is present") \
  "TF-IDF" & = "TF" * "IDF"
$

#pagebreak()

= LEVENSHTEIN DISTANCE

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

= NAIVE BAYES SENTIMENT ANALYSIS

Naive Bayes is one of the classic, foundational machine learning algorithms used for
sentiment analysis. It is a probabilistic classifier based on Bayes' Theorem that
calculates the probability that a piece of text belongs to a specific sentiment class
(like Positive or Negative) based on the words it contains.

Formula:

$
  P("Sentiment" | "Words") = (P("Words" | "Sentiment") times P("Sentiment")) / P("Words")
$

/ $P("Sentiment" | "Words")$: The probability of the sentiment (e.g., Positive) given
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

= REGEXP AND AUTOMATA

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
