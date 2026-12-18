#import "snippets/note.typ": *
#show: template.with("NLP", depth: 2)

#pagebreak()

= SYLLABUS

== Unit I. Regular Expressions and Automata (4 Hr.)
Introduction to NLP, Regular Expression, Finite State Automata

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

== Arden's Theorem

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
