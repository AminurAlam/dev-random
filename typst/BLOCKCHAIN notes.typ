#import "/typst/snippets/note.typ": *
#show: template.with[BLOCKCHAIN]
#set page(width: 1000pt)

#pagebreak()

= 01 Explain transparency, security and immutability

== Transparency

Transparency in blockchain refers to the inherent visibility and openness of the
distributed ledger technology.

Unlike traditional systems where central authorities control and validate
transactions, blockchain operates on a decentralized network, enabling participants
to view and verify transactions in real-time.

Every transaction, once recorded on the blockchain, becomes immutable and
transparent, visible to all participants within the network.

This transparency is achieved through the use of cryptographic algorithms that secure
the integrity of the data. It allows for a shared and synchronized version of truth,
eliminating the need for intermediaries and fostering trust among participants.

Transparency in blockchain ensures that all parties have access to the same
information, reducing the potential for fraud, manipulation, and disputes.

It also enables auditing and accountability, as the transaction history can be traced
back to its origin. This level of transparency has far-reaching implications across
sectors, from enhancing supply chain traceability and streamlining financial
transactions to promoting fair voting systems and enabling secure identity
verification.

Ultimately, transparency in blockchain empowers individuals and organizations by
providing a secure, tamper-proof, and open platform for conducting digital
transactions.
/ Transaction transparency: ability to view and verify all recorded transactions.
  ensures that every transaction is publicly accessible, allowing anyone to trace its
  origin & destination.
/ Data transparency: It refers to the visibility of information stored on the
  blockchain. As data is distributed across multiple nodes in the network, it becomes
  transparent, meaning that all participants have access to the same data. This
  transparency ensures data integrity.
/ Code transparency: Blockchain platforms often operate using open-source code, which
  means that the underlying programming logic is accessible to the public. Code
  transparency allows developers, auditors, and users to examine the code and
  identify any vulnerabilities or potential flaws.
/ Governance transparency: Some blockchain networks incorporate decentralized
  governance mechanisms, where participants collectively make decisions about the
  network’s rules and protocols. Governance transparency ensures that the
  decision-making process is transparent and accessible to all network participants.
/ Auditability and compliance transparency: Blockchain’s transparent nature
  facilitates auditing and compliance processes. Due to the immutability of recorded
  transactions, auditors can easily verify the integrity of data and ensure
  compliance with regulations.

Blockchain transparency offers several significant benefits across various sectors
and industries. Here are some key advantages:
/ Increased trust and accountability: Transparency in blockchain enhances trust by
  providing a tamper-proof and auditable record of transactions. Participants can
  independently verify the accuracy and validity of data, reducing the need for
  intermediaries and fostering trust between parties.
/ Improved security: Blockchain transparency is achieved through cryptographic
  algorithms that secure data integrity. Transactions recorded on the blockchain are
  resistant to tampering or unauthorized alterations.
/ Enhanced efficiency and cost reduction: Transparent blockchain systems eliminate
  the need for third-party intermediaries, streamlining processes and reducing costs.
  By removing manual verification steps, blockchain automation can improve efficiency
  and speed up transactions.
/ Supply chain management: Transparency in blockchain enables end-to-end visibility
  and traceability in supply chains. Participants can track and verify the movement
  of goods, ensuring authenticity, quality control, and ethical sourcing.
/ Immutable records and auditability: This feature enables comprehensive audit
  trails, simplifying compliance and regulatory reporting. Auditors can efficiently
  verify the accuracy and authenticity of data, reducing the complexity and costs
  associated with traditional auditing processes.
/ Decentralization: Blockchain transparency aligns with the decentralized nature of
  the technology. It empowers individuals and smaller entities by providing equal
  access to information and decision-making processes. It opens up opportunities for
  innovation, collaboration, and inclusive participation in blockchain networks.
/ Improved customer experience: Transparency in blockchain can enhance customer trust
  and satisfaction. Customers can verify product authenticity, track shipments, and
  ensure fair pricing. Additionally, transparent blockchain systems enable better
  dispute resolution, as all relevant transaction details are readily available,
  improving customer service and loyalty.

== Security

Security is managed in order to protect some vital information so that hackers or
other unauthorized users do not get access to it. With the increasing dependency on
Blockchain networks, Blockchain security has become a prime concern. Blockchain
security is a risk management technique that aims to secure transactions and hence
the whole blockchain network. It is usually implemented with the help of
cybersecurity, authorized services, and ethical users.

Blockchain is an immutable ledger with no involvement of third-party organization. It
also uses cryptography to hide some details. So hackers find it almost impossible to
tamper with the blocks. But there are some loopholes that allow the malicious users
to perform malicious activities as blockchain networks are not immune to cyberattacks
and fraud. Blockchain attacks are cyber attacks that can be done by outside malicious
users as well as the users involved in the network. Some of the attacks are as
follows:

/ Sybil Attack: Hackers try to increase the traffic in the network like Sybil Attack.
  In this, the malicious user floods the network with unnecessary packets to create
  traffic in the network.
/ Eclipse Attack: Hackers try to make duplicates of the node. This is an eclipse
  attack. The user eclipses(hides) the original node and broadcasts the fake node
  that was created by the hacker.
/ 51% Attack: Hackers try to control the network. They take control of 51% of the
  mining and this attack is known as 51%Attack.
/ Finney Attack: In the Finney attack, the hacker hides the original block and
  broadcasts the fake block. The transaction is performed. After that transaction for
  the original block is performed. So a case of double expenditure happens.
/ Attack Wallet: In this hackers try to attack users' wallets to perform unnecessary
  transactions.

Companies are using many ways to make a smooth secured network for users. But users
also have some responsibility so that the whole system gets secured. Some of the ways
are:

/ Use of Cold Wallet: Cold Wallets do not connect to the Internet, therefore users
  can secure their private keys. The wallet is not prone to cyberattacks.
/ Secure the Internet: Often hackers try to hack Wifi. Users must avoid public wifi
  networks at all costs as any hacker can use public networks and can use malware to
  steal valuable information.
/ Avoid Phishing: Phishing attacks are common nowadays. Users should not click
  malicious advertisements. They should remove all the spam emails.
/ Password: It is always advisable to use strong passwords with a combination of
  alphabets, numbers, and special characters. Passwords should be changed regularly.
/ Security of personal devices: Personal devices should be up to date. The patches
  should be fixed and the latest antiviruses should be installed to protect from
  virus attacks.
/ Blockchain Penetration Testing: Those who create blockchain networks should get
  penetration testing done by an ethical hacker to test the strength of the security
  blockchain networks and find vulnerabilities if present.
/ Secure keys: Keys should be secured by the user. Strong cryptographic keys should
  be used Users should not share the keys with other users.
/ Use private permissioned blockchain: Business entrepreneurs should use private
  permissioned blockchain. The permission is necessary as each user is verified
  before allowing them to enter the blockchain.

There are two different types of Blockchain and security is totally different in
these two types:

/ Private Blockchain: It is also known as permissioned blockchain. It is centralized
  as the whole network is controlled by the network administrator. Anyone who wants
  to enter the blockchain requires permission from the network administrator. The
  transactions are private as only the members of the blockchain have access to it.
  Although it ensures more privacy, still it is more prone to hacks. The reason is
  that this network relies on third parties so data can be manipulated and the
  network is also small.
/ Public Blockchain: This is also known as the open blockchain. Here no permission is
  required. Anybody can take part in the network. Data on a public blockchain are
  secure as it is immutable and the network is highly decentralized. This network is
  highly secured, but privacy is a huge concern. Anybody can read the transactions
  and all the users are not verified.

---

Blockchain security relies on a combination of advanced mathematics (cryptography)
and distributed network incentives rather than physical vaults or perimeter
firewalls.

/ Public-Key Cryptography: Every user holds a public key (like an email address or
  bank account number) and a private key (like a master password). Transactions are
  authorized using digital signatures, making it mathematically infeasible to forge a
  transaction without the owner's private key.
/ Decentralization: Because thousands of independent computers store identical copies
  of the ledger, there is no single point of failure. Taking down one server (or even
  hundreds) will not stop the network.
/ Consensus Mechanisms: Before new transactions are added, network participants must
  agree they are valid using rules like Proof of Work or Proof of Stake. Attacking
  the network requires controlling the majority of the network's computing power or
  staked funds, which is prohibitively expensive.

== Immutability

Immutability means that once data is recorded and confirmed on the blockchain, it
cannot be altered, deleted, or reversed.

/ Cryptographic Hashing: Each block of transactions is processed through a
  cryptographic hash function to create a unique digital fingerprint (a hash).
  Changing even a single decimal point in a transaction completely changes that
  block's hash.
/ The Chain Structure: Every new block contains the cryptographic hash of the block
  directly before it. If a bad actor tries to tamper with an old transaction, that
  block's hash changes, breaking its link to the next block, and every subsequent
  block in the chain. The rest of the network immediately detects the mismatch and
  rejects the altered version.
/ Crypto impact: Immutability prevents double-spending (spending the same digital
  coin twice) and protects users from arbitrary censorship or charge-back fraud.
  However, it also means mistakes (like sending crypto to the wrong address or losing
  a private key) are permanent.

#figure(
  align(center)[#table(
    columns: (6.94%, 23.7%, 31.79%, 37.57%),
    align: (auto, auto, auto, auto),
    table.header([Pillar], [Core Mechanism], [Practical Benefit], [Key Trade-off]),
    table.hline(),
    [Transparency],
    [Publicly accessible distributed ledger],
    [Real-time auditability; verifiable coin supply],
    [Zero transaction privacy once an address is linked to an identity],
    [Security],
    [Public-key cryptography & consensus rules],
    [Eliminates central points of failure and counterfeiting],
    [Users bear 100% responsibility for safeguarding private keys],
    [Immutability],
    [Linked cryptographic hashes across blocks],
    [Prevents fraud, tampering, and double-spending],
    [Transactions cannot be reversed if you make a mistake],
  )],
  kind: table,
)

#pagebreak()

= 02 compare ETH and hyperledger platforms

#pagebreak()

= 03 difference between symmetric and asymmetric cryptography

#pagebreak()

= 03 how are public and private keys used in blockchain transfers

#pagebreak()

= 04 difference between blockchain and centralized database

#pagebreak()

= 05 applications of blockchain in supply chain management

#pagebreak()

= 06 importance of decentralization in blockchain

#pagebreak()

= 07 Explain proof-of-work and proof-of-state

#pagebreak()

= 08 applications of blockchain in land registration, asset management, healthcare, medical records and electronic voting system

#pagebreak()

= 09 Explain D-Apps

#pagebreak()

= 10 architecture and key components of hyperledger fabric

#pagebreak()

= 11 Explain web 3.0

#pagebreak()

= 12 Explain digital signature

#pagebreak()

= 13 steps for creating and verifying digital signature in blockchain

#pagebreak()

= 14 properties of cryptographic hash function in blockchain

#pagebreak()

= 15 evolution of blockchain 1.0 to 2.0

#pagebreak()

= 16 what is GAS

#pagebreak()

= 17 distributed ledger technology

