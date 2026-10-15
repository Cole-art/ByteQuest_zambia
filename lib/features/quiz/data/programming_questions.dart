import '../models/question.dart';

/// Curated computer science questions with explicit difficulty metadata.
const List<Question> programmingQuestions = [
  Question(
    questionText: "Which component performs arithmetic and logical operations?",
    options: ["ALU", "SSD", "NIC", "RAM"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "Which memory is volatile?",
    options: ["SSD", "RAM", "ROM", "Flash ROM"],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What does CPU stand for?",
    options: [
      "Central Program Utility",
      "Central Processing Unit",
      "Computer Primary Unit",
      "Control Processing User",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "Which storage device normally has no moving parts?",
    options: ["Magnetic tape", "Floppy disk", "HDD", "SSD"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is an input device?",
    options: [
      "A device used to enter data",
      "A device that only stores data",
      "A network protocol",
      "A device that only displays data",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is the main role of RAM?",
    options: [
      "Temporarily hold data and programs in use",
      "Print documents",
      "Permanent archival storage",
      "Provide internet access",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "Which is an example of system software?",
    options: ["Operating system", "Web page", "Presentation", "Spreadsheet"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What does ROM generally retain when power is removed?",
    options: [
      "Only RAM data",
      "Nothing",
      "Only browser history",
      "Its stored contents",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is a register?",
    options: [
      "A small, fast storage location inside the CPU",
      "A database table",
      "A web page",
      "A network cable",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "RISC and CISC are types of what?",
    options: [
      "File systems",
      "Database models",
      "Processor instruction-set architectures",
      "Network cables",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is decomposition?",
    options: [
      "Combining all problems",
      "Encrypting files",
      "Breaking a complex problem into smaller parts",
      "Deleting data",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is pattern recognition?",
    options: [
      "Deleting duplicates only",
      "Identifying similarities or regularities",
      "Random guessing",
      "Formatting text",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is abstraction?",
    options: [
      "Adding every detail",
      "Writing machine code only",
      "Focusing on essential details while hiding unnecessary detail",
      "Deleting the problem",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "Which is a computational thinking technique?",
    options: [
      "Typing speed",
      "Decomposition",
      "File compression only",
      "Screen brightness",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "Why is logical reasoning useful in computing?",
    options: [
      "It increases RAM",
      "It replaces testing",
      "It changes hardware",
      "It supports systematic problem solving",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "A flowchart is mainly used to represent what?",
    options: [
      "A keyboard layout",
      "An algorithm or process",
      "A database file",
      "A computer virus",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is generalisation in problem solving?",
    options: [
      "Removing all patterns",
      "Applying a solution pattern to similar problems",
      "Changing hardware",
      "Using one example only",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "Which activity best demonstrates decomposition?",
    options: [
      "Printing a page",
      "Changing wallpaper",
      "Buying a monitor",
      "Dividing a school system into enrolment, fees and reporting modules",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is an algorithm?",
    options: [
      "A computer brand",
      "A storage device",
      "A finite sequence of steps for solving a problem",
      "A network cable",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is a test case?",
    options: [
      "A set of inputs and expected results used to test a solution",
      "A power supply",
      "A database server",
      "A compiler",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What does Big O notation describe?",
    options: [
      "File type",
      "Screen size",
      "Asymptotic growth of resource use",
      "Programming language age",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "Which complexity is constant time?",
    options: ["O(1)", "O(nÂ²)", "O(n)", "O(log n)"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "Which is generally faster for large n: O(n) or O(nÂ²)?",
    options: ["They are always equal", "Neither", "O(nÂ²)", "O(n)"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "Binary search requires what?",
    options: [
      "A graph only",
      "A database server",
      "A sorted collection",
      "An unsorted collection only",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is the typical time complexity of binary search?",
    options: ["O(1) always", "O(nÂ²)", "O(log n)", "O(n) always"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What does sorting do?",
    options: [
      "Deletes data",
      "Compresses images",
      "Encrypts data",
      "Arranges data according to an order",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText:
        "Which algorithm repeatedly selects the smallest remaining item?",
    options: [
      "Selection sort",
      "Breadth-first search",
      "Binary search",
      "Hashing",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is algorithm efficiency concerned with?",
    options: [
      "Time and space resources",
      "Keyboard colour",
      "Monitor size",
      "Brand names",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is a base case in recursion?",
    options: [
      "A network packet",
      "A variable declaration",
      "A database row",
      "A condition that stops further recursive calls",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText:
        "What can happen if recursion has no valid stopping condition?",
    options: [
      "It becomes a database",
      "It always sorts faster",
      "It may continue until resources are exhausted",
      "It encrypts automatically",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is the main role of an operating system?",
    options: [
      "Replace the CPU",
      "Manage hardware and provide services to programs",
      "Create passwords only",
      "Design websites",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "Which is an operating system?",
    options: ["Linux", "HTML", "SQL", "Python"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a process?",
    options: [
      "A saved image",
      "A network cable",
      "A program in execution",
      "A database column",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is multitasking?",
    options: [
      "Using one program only",
      "Deleting processes",
      "Turning off memory",
      "Running or managing multiple tasks apparently concurrently",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is virtual memory?",
    options: [
      "A type of keyboard",
      "A network protocol",
      "Using secondary storage to extend apparent main memory",
      "A CPU register",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a file system?",
    options: [
      "A router",
      "A method for organising and storing files",
      "A monitor",
      "A programming language",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a device driver?",
    options: [
      "Software that helps the OS communicate with hardware",
      "A spreadsheet",
      "A database",
      "A firewall rule",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is scheduling in an OS?",
    options: [
      "Choosing a wallpaper",
      "Selecting which process gets CPU time",
      "Encrypting a disk",
      "Formatting a web page",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a deadlock?",
    options: [
      "A fast boot",
      "A situation where processes wait indefinitely for resources",
      "A successful login",
      "A network upgrade",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a semaphore used for?",
    options: [
      "Synchronising access to shared resources",
      "Displaying graphics",
      "Compressing files",
      "Editing images",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "Which keyword defines a function in Python?",
    options: ["define", "func", "def", "function"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which Python type stores whole numbers?",
    options: ["int", "float", "list", "str"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which type stores text?",
    options: ["bool", "str", "complex", "int"],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which symbol starts a Python comment?",
    options: ["#", "//", "/*", "<!--"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "What does len([1,2,3]) return?",
    options: ["1", "4", "2", "3"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which Python collection is ordered and mutable?",
    options: ["set", "None", "list", "tuple"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which collection stores key-value pairs?",
    options: ["list", "string", "tuple", "dictionary"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "What does a for loop commonly do?",
    options: [
      "Only import modules",
      "Only define classes",
      "Only handle errors",
      "Iterate over items or a sequence",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which keyword handles an exception?",
    options: ["handle", "error", "except", "catch"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which library is commonly used for numerical arrays?",
    options: ["Django", "Selenium", "Flask", "NumPy"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "What is artificial intelligence?",
    options: [
      "A cable standard",
      "A file format",
      "The study and development of systems performing tasks associated with intelligence",
      "A storage device",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is machine learning?",
    options: [
      "Designing keyboards",
      "Learning patterns from data to make predictions or decisions",
      "Formatting disks",
      "Manually wiring a CPU",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is supervised learning?",
    options: [
      "Learning with no data",
      "Only encryption",
      "Learning from labelled examples",
      "Only clustering",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is unsupervised learning?",
    options: [
      "Learning from labelled targets",
      "Only rule-based programming",
      "Learning patterns from unlabelled data",
      "Only regression",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is classification?",
    options: [
      "Sorting files by size only",
      "Encrypting text",
      "Creating a database",
      "Assigning inputs to categories",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is regression in machine learning?",
    options: [
      "Building hardware",
      "Predicting only classes",
      "Predicting a numerical value",
      "Deleting outliers",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is a feature?",
    options: [
      "A CPU core",
      "A password",
      "A file extension",
      "An input variable used by a model",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is training data?",
    options: [
      "A compiler",
      "Only test results",
      "A network cable",
      "Data used to fit a machine-learning model",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is overfitting?",
    options: [
      "When RAM is full",
      "When a network is disconnected",
      "When a file is too large",
      "When a model fits training data too closely and generalises poorly",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is a neural network inspired by?",
    options: [
      "Interconnected processing units loosely inspired by biological neurons",
      "Routers only",
      "Hard drives",
      "HTML tags",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "Which data structure follows LIFO?",
    options: ["Tree", "Graph", "Queue", "Stack"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "Which data structure follows FIFO?",
    options: ["Heap", "Stack", "Tree", "Queue"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a linked list made of?",
    options: [
      "Only arrays",
      "Nodes connected by links/references",
      "Only tables",
      "Only files",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a tree structure?",
    options: [
      "A CPU register",
      "A network cable",
      "A flat text file",
      "A hierarchical data structure",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a graph made of?",
    options: [
      "Rows and columns only",
      "Vertices and edges",
      "Only nodes without connections",
      "Only arrays",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a binary tree?",
    options: [
      "A tree where each node has at most two children",
      "A graph with no edges",
      "A list of two items",
      "A queue",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a heap commonly used for?",
    options: [
      "Image editing",
      "Web styling",
      "HTML parsing only",
      "Priority queues",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is hashing used for?",
    options: [
      "Creating pixels",
      "Compiling Java only",
      "Mapping keys to positions for fast lookup",
      "Displaying video",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a hash collision?",
    options: [
      "When multiple keys map to the same hash position",
      "A CPU crash",
      "A syntax error",
      "A network outage",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText:
        "Which structure is often best for representing hierarchical folders?",
    options: ["Tree", "Queue", "Stack", "Simple scalar"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a database?",
    options: [
      "An organised collection of data",
      "A CPU",
      "A monitor",
      "A network cable",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What does SQL stand for?",
    options: [
      "Simple Question Language",
      "Structured Queue Logic",
      "System Query Link",
      "Structured Query Language",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "Which SQL command retrieves data?",
    options: ["SELECT", "GETROW", "READONLY", "PUSH"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "Which SQL command adds rows?",
    options: ["INSERT", "PUSH", "APPENDTABLE", "ADDROWONLY"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is a primary key?",
    options: [
      "A field that uniquely identifies a row",
      "A password only",
      "A duplicate field",
      "A table name",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is a foreign key?",
    options: [
      "A filename",
      "A password",
      "A CPU key",
      "A field referencing a key in another table",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is normalization used for?",
    options: [
      "Reducing redundancy and improving data organisation",
      "Increasing duplicate data",
      "Sorting pixels",
      "Encrypting a screen",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText:
        "Which database type stores data in tables with relationships?",
    options: [
      "File compressor",
      "Only NoSQL",
      "Relational database",
      "Image database only",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is an index used for?",
    options: [
      "Deleting rows",
      "Encrypting columns",
      "Creating users only",
      "Speeding up data retrieval",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is NoSQL?",
    options: [
      "A Python loop",
      "A network protocol",
      "A type of monitor",
      "A broad family of non-relational database approaches",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What does HTML provide?",
    options: [
      "Only encryption",
      "Only server hardware",
      "Structure/content of web pages",
      "Only database storage",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What does CSS primarily control?",
    options: [
      "Database queries",
      "Presentation and styling",
      "File permissions",
      "CPU scheduling",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What does JavaScript commonly add to web pages?",
    options: [
      "Interactivity and behaviour",
      "Power supply",
      "RAM",
      "Hard-drive sectors",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "Which HTML element creates a hyperlink?",
    options: ["<table>", "<img>", "<p>", "<a>"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "Which CSS property changes text colour?",
    options: ["font-file", "paint", "color", "text-style-only"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is responsive web design?",
    options: [
      "Design that adapts to different screen sizes/devices",
      "A network topology",
      "A database type",
      "A faster CPU",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is HTTP?",
    options: [
      "A programming IDE",
      "A CPU instruction",
      "A protocol used for web communication",
      "A database language",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is a web framework?",
    options: [
      "A storage device",
      "A monitor",
      "A software framework that supports web application development",
      "A keyboard",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is client-side code?",
    options: [
      "Only server hardware",
      "Code executed in the user's browser",
      "Only router firmware",
      "Only database code",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is server-side code?",
    options: [
      "Code executed only by the monitor",
      "Keyboard firmware",
      "Code executed on the server",
      "HTML tags only",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is data cleaning?",
    options: [
      "Finding and correcting or handling inaccurate/incomplete data",
      "Deleting every record",
      "Printing charts",
      "Encrypting data",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is data visualisation?",
    options: [
      "Encrypting files",
      "Representing data graphically",
      "Deleting data",
      "Writing machine code",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "Which Python library is commonly used for tabular data?",
    options: ["Flask", "Tkinter", "Pandas", "Django"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "Which library is commonly used for plotting in Python?",
    options: ["NumPy only", "Django", "SQLite", "Matplotlib"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is a dataset?",
    options: [
      "A CPU register",
      "A CSS rule",
      "A network cable",
      "A collection of related data",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is an outlier?",
    options: [
      "An observation unusually distant from others",
      "The median always",
      "The mean",
      "A database key",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is data preprocessing?",
    options: [
      "Building a monitor",
      "Printing reports only",
      "Preparing data before analysis/model training",
      "Replacing the OS",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is a histogram useful for?",
    options: [
      "Showing the distribution of numerical data",
      "Only relationships between two variables",
      "Only source code",
      "Only website structure",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is correlation?",
    options: [
      "Proof of causation",
      "A database key",
      "A programming loop",
      "A measure of association between variables",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is feature engineering?",
    options: [
      "Encrypting a database",
      "Creating or transforming input variables for modelling",
      "Designing a keyboard",
      "Replacing a CPU",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is phishing?",
    options: [
      "A graphics format",
      "A database model",
      "A sorting algorithm",
      "A deceptive attempt to obtain sensitive information",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is malware?",
    options: [
      "Malicious software",
      "A database table",
      "A network cable",
      "A legal document",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is ransomware?",
    options: [
      "A backup system",
      "Malware that typically blocks access or encrypts data for extortion",
      "A firewall",
      "A password manager",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is authentication?",
    options: [
      "Deleting accounts",
      "Encrypting only backups",
      "Granting every user access",
      "Verifying an identity",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is authorisation?",
    options: [
      "Creating a virus",
      "Formatting disks",
      "Checking identity only",
      "Determining what an authenticated user is allowed to do",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is encryption?",
    options: [
      "Deleting data",
      "Sorting records",
      "Transforming data so it is unreadable without appropriate decryption",
      "Compressing only",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is a firewall?",
    options: [
      "A spreadsheet",
      "A system that filters network traffic according to rules",
      "A CPU",
      "A compiler",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is multi-factor authentication?",
    options: [
      "Using no password",
      "Using one password twice",
      "Using only a username",
      "Using two or more authentication factors",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is a vulnerability?",
    options: [
      "A user manual",
      "A database row",
      "A weakness that can be exploited",
      "A backup",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is the CIA triad?",
    options: [
      "CPU, Interface and Authentication",
      "Confidentiality, Integrity and Availability",
      "Control, Internet and Access",
      "Code, Input and Algorithms",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is a LAN?",
    options: [
      "Local Application Name",
      "Long Area Number",
      "Large Access Node",
      "A Local Area Network",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What device forwards packets between networks?",
    options: ["Keyboard", "Printer", "Router", "Switch only"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What device commonly connects devices within a LAN?",
    options: ["Switch", "CPU", "Monitor", "Router only"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What does IP address identify?",
    options: [
      "A file type",
      "A database table",
      "A programming language",
      "A network interface/address location",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is DNS used for?",
    options: [
      "Scheduling processes",
      "Encrypting disks",
      "Resolving domain names to IP addresses",
      "Formatting text",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is the OSI model?",
    options: [
      "A file system",
      "A programming language",
      "A database model",
      "A conceptual model with seven networking layers",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "Which protocol is commonly used for secure web browsing?",
    options: ["HTTPS", "FTP only", "HTTP only", "SMTP only"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is bandwidth?",
    options: [
      "A CPU register",
      "A password",
      "The capacity/rate of data transmission",
      "A database key",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is a MAC address?",
    options: [
      "A programming variable",
      "A database index",
      "A web domain",
      "A hardware/network interface address",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is a VPN?",
    options: [
      "A virtual private network",
      "A video format",
      "A database table",
      "A CPU architecture",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is HCI?",
    options: [
      "Database indexing",
      "Network routing",
      "Only hardware repair",
      "The study/design of interaction between people and computers",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is usability?",
    options: [
      "How effectively and satisfactorily users can use a system",
      "File size only",
      "Network range only",
      "CPU speed only",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is user-centred design?",
    options: [
      "Database-only design",
      "Hardware-only design",
      "Design without users",
      "Design focused on users' needs and context",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is accessibility?",
    options: [
      "Using only text",
      "Increasing screen brightness",
      "Designing systems usable by people with diverse abilities",
      "Removing all buttons",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is a prototype?",
    options: [
      "A compiler",
      "A network cable",
      "An early model used to explore and test a design",
      "A final database",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is usability testing?",
    options: [
      "Observing users performing tasks to identify usability issues",
      "Checking file size",
      "Testing a router cable",
      "Testing CPU temperature only",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "Why are consistent interfaces useful?",
    options: [
      "They prevent testing",
      "They remove accessibility",
      "They reduce the learning burden for users",
      "They increase memory usage",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is feedback in an interface?",
    options: [
      "A network address",
      "Information showing the result of a user's action",
      "A CPU instruction",
      "A database backup",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is an affordance?",
    options: [
      "A protocol",
      "A clue about how an object/interface element can be used",
      "A password",
      "A file extension",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "Why is accessibility important?",
    options: [
      "It eliminates databases",
      "It makes all computers faster",
      "It removes security",
      "It helps more people use digital systems effectively",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What does SDLC stand for?",
    options: [
      "Software Development Life Cycle",
      "System Data Logic Cycle",
      "Software Design Link Code",
      "System Development Language Control",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "Which model proceeds through defined sequential phases?",
    options: ["Waterfall", "Agile", "Prototype-only", "Scrum only"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is Agile development?",
    options: [
      "Hardware repair",
      "An iterative approach that adapts through frequent feedback",
      "Database encryption",
      "A fixed one-pass process",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is debugging?",
    options: [
      "Finding and fixing program errors",
      "Designing a logo",
      "Writing documentation only",
      "Backing up files",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is a requirement?",
    options: [
      "A compiler",
      "A needed capability or constraint of a system",
      "A network cable",
      "A keyboard",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is unit testing?",
    options: [
      "Testing the whole organisation",
      "Testing a small component in isolation",
      "Testing only a database server",
      "Testing only hardware",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is version control used for?",
    options: [
      "Tracking changes to files/code",
      "Replacing testing",
      "Increasing CPU speed",
      "Encrypting monitors",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is a software design pattern?",
    options: [
      "A file extension",
      "A random bug",
      "A network packet",
      "A reusable solution approach to a recurring design problem",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is technical documentation?",
    options: [
      "Only advertisements",
      "Only screenshots",
      "Documentation explaining technical aspects of a system",
      "Only user passwords",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "Why is risk analysis performed?",
    options: [
      "To remove requirements",
      "To identify and plan for potential project risks",
      "To increase bugs",
      "To avoid testing",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is a mobile application?",
    options: [
      "A network cable",
      "Software designed to run on mobile devices",
      "A desktop motherboard",
      "A database row",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is an app UI?",
    options: [
      "The user interface of an application",
      "A server rack",
      "A CPU",
      "A database engine",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is an activity/screen in a mobile app?",
    options: [
      "A network packet",
      "A compiler",
      "A user-facing application view or screen",
      "A database index",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is responsive layout important for?",
    options: [
      "Encrypting files",
      "Changing CPU architecture",
      "Increasing storage only",
      "Adapting UI to different screen sizes",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is an emulator?",
    options: [
      "A router",
      "A physical keyboard",
      "Software that imitates a target device/platform",
      "A database",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is app deployment?",
    options: [
      "Formatting a disk",
      "Making an application available for users to install/use",
      "Deleting an app",
      "Changing a password",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "Why is mobile app security important?",
    options: [
      "Mobile apps can handle sensitive user data",
      "Only games need security",
      "Phones have no data",
      "Security is never needed",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is a mobile permission?",
    options: [
      "Access granted to an app for a protected device capability/data",
      "A database key",
      "A CPU instruction",
      "A CSS property",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is cross-platform development?",
    options: [
      "Using one screen",
      "Developing one keyboard",
      "Writing only machine code",
      "Developing software for multiple platforms from shared code or tooling",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText:
        "Which is a mobile development framework listed in the syllabus?",
    options: ["HTML only", "Wireshark", "SQL", "Flutter"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is cryptography?",
    options: [
      "The study of techniques for securing information",
      "A UI design",
      "A sorting method",
      "A database table",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a hash function?",
    options: [
      "A monitor",
      "A function that maps data to a fixed-size digest",
      "A router",
      "A reversible password list",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a digital signature used for?",
    options: [
      "Authenticating origin/integrity of digital data",
      "Compressing video",
      "Formatting disks",
      "Increasing bandwidth",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is symmetric encryption?",
    options: [
      "Using no key",
      "Using only public keys",
      "Using the same secret key for encryption and decryption",
      "Using two unrelated keys",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is asymmetric encryption?",
    options: [
      "Using a public/private key pair",
      "Using one shared password only",
      "Using only hashes",
      "Using no keys",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a blockchain?",
    options: [
      "A single spreadsheet only",
      "A web browser",
      "A distributed ledger organised into linked blocks",
      "A CPU architecture",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a block commonly linked using?",
    options: [
      "A cryptographic hash",
      "A CSS rule",
      "A keyboard driver",
      "A printer cable",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a smart contract?",
    options: [
      "A router",
      "A monitor",
      "A legal paper only",
      "Program logic deployed on a blockchain",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText:
        "What property helps a cryptographic hash detect data changes?",
    options: [
      "No output",
      "Screen resolution",
      "Sensitivity to input changes",
      "Infinite storage",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "Why is a private key kept secret?",
    options: [
      "It is a username",
      "It is a public web page",
      "It can be used to perform private-key operations such as signing",
      "It is a file extension",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is IoT?",
    options: [
      "A compiler",
      "A spreadsheet",
      "A network of connected physical devices that collect/exchange data",
      "Only desktop software",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What does a sensor do?",
    options: [
      "Performs only printing",
      "Compiles code",
      "Measures or detects a physical condition",
      "Stores web pages",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What does an actuator do?",
    options: [
      "Only measures temperature",
      "Produces a physical action in response to a control signal",
      "Only displays text",
      "Only stores data",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "Which is an IoT communication protocol?",
    options: ["HTML", "CSS", "MQTT", "SQL"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What is a smart home an example of?",
    options: [
      "A CPU architecture",
      "An IoT application",
      "A database normal form",
      "A compiler",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What is an edge device?",
    options: [
      "A keyboard key",
      "Only a cloud database",
      "A device near the source of data that can process or transmit it",
      "A spreadsheet",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "Why is IoT security important?",
    options: [
      "IoT has no data",
      "Connected devices can expose data and physical systems to attacks",
      "Only websites can be attacked",
      "Security is unnecessary",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What can a temperature sensor measure?",
    options: [
      "Temperature",
      "Network speed only",
      "File size only",
      "Password length",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What is an IoT gateway?",
    options: [
      "A monitor",
      "A compiler",
      "A device that can connect local IoT devices to other networks/services",
      "A database column",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "Which tool is listed for IoT flow-based programming?",
    options: ["Excel", "Node-RED", "Photoshop", "Word"],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What does a resistor primarily oppose?",
    options: [
      "Current flow",
      "Voltage generation",
      "Internet traffic",
      "Data storage",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What does a capacitor store?",
    options: [
      "Electrical charge/energy in an electric field",
      "Only magnetic data",
      "Only files",
      "Only passwords",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What does an inductor store energy in?",
    options: ["A database", "A keyboard", "A magnetic field", "A web page"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is a logic AND gate output when both inputs are 1?",
    options: ["2", "1", "Undefined", "0"],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText:
        "What is a logic OR gate output when at least one input is 1?",
    options: ["−1", "1", "0", "Undefined"],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is a NOT gate output for input 1?",
    options: ["2", "Undefined", "1", "0"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "Which law says NOT(A AND B)=NOT A OR NOT B?",
    options: ["De Morgan's law", "Newton's law", "Faraday's law", "Ohm's law"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is a voltage divider used for?",
    options: [
      "Routing packets",
      "Producing a fraction of an input voltage",
      "Sorting data",
      "Storing files",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What component can emit light when forward biased?",
    options: ["LED", "Capacitor", "Inductor", "Resistor"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "Which equation is Ohm's law?",
    options: ["V=I+R", "V=IRÂ²", "V=I/R", "V=IR"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is cloud computing?",
    options: [
      "On-demand access to computing resources over a network",
      "Only local storage",
      "A keyboard technology",
      "A file format",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What does IaaS provide?",
    options: [
      "Only source code",
      "Infrastructure resources such as virtual machines and storage",
      "Only user training",
      "Only finished software",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What does PaaS provide?",
    options: [
      "Only physical cables",
      "Only passwords",
      "A platform for developing/deploying applications",
      "Only finished documents",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What does SaaS provide?",
    options: [
      "Only raw electricity",
      "Only CPUs",
      "Software delivered as a service",
      "Only routers",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is virtualisation?",
    options: [
      "Encrypting email only",
      "Sorting data",
      "Creating virtual versions of computing resources",
      "Printing files",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is a public cloud?",
    options: [
      "A CPU register",
      "Cloud infrastructure offered for use by the public/customers",
      "A local-only server",
      "A personal USB drive",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is a private cloud?",
    options: [
      "A keyboard",
      "Cloud infrastructure dedicated to an organisation/user group",
      "A public website",
      "A spreadsheet",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is scalability?",
    options: [
      "Encrypting passwords",
      "Removing users",
      "Formatting disks",
      "Ability to increase/decrease resources as needed",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is a container?",
    options: [
      "A database row",
      "A monitor",
      "A lightweight isolated environment for packaging/running software",
      "A physical hard drive",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "Which containerisation tool is listed in the syllabus?",
    options: ["LibreOffice", "GIMP", "Wireshark", "Docker"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "Which keyword declares a Java class?",
    options: ["struct", "object", "class", "define"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which Java type stores whole numbers such as 10?",
    options: ["int", "char", "double", "boolean"],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which Java type stores true/false?",
    options: ["bit", "bool", "logical", "boolean"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which keyword creates a new object?",
    options: ["create", "object", "make", "new"],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is inheritance?",
    options: [
      "A class acquiring characteristics/behaviour from another class",
      "Encrypting an object",
      "Sorting methods",
      "Deleting a class",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is encapsulation?",
    options: [
      "Opening every field",
      "Repeating code",
      "Deleting variables",
      "Bundling data and methods while controlling access",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is polymorphism?",
    options: [
      "One interface/reference supporting different underlying forms",
      "Only private methods",
      "No inheritance",
      "One variable only",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which keyword refers to the current object?",
    options: ["object", "this", "current", "self only"],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which keyword is used to inherit from a class?",
    options: ["inherits", "superclass", "extends", "uses"],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which block handles an exception in Java?",
    options: ["handle", "catch", "except", "error"],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is a subnet mask used for?",
    options: [
      "Identifying the network and host portions of an IP address",
      "Naming websites",
      "Encrypting traffic",
      "Storing passwords",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is NAT used for?",
    options: [
      "Creating HTML",
      "Managing databases",
      "Sorting packets",
      "Translating between address spaces, commonly private and public IPs",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a wireless LAN?",
    options: [
      "A wired-only LAN",
      "A CPU",
      "A LAN using wireless communication",
      "A database",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is WPA2/WPA3 associated with?",
    options: [
      "Web styling",
      "CPU scheduling",
      "Wi-Fi security",
      "Database indexing",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a packet?",
    options: [
      "A formatted unit of data transmitted over a network",
      "A database table",
      "A compiler",
      "A monitor",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is latency?",
    options: [
      "Delay in data transmission",
      "Screen resolution",
      "Password strength",
      "Storage capacity",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is routing?",
    options: [
      "Formatting disks",
      "Choosing paths for packets across networks",
      "Creating CSS",
      "Editing images",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a default gateway?",
    options: [
      "A web tag",
      "A CPU register",
      "A router/interface used to reach other networks",
      "A database key",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a network topology?",
    options: [
      "A file format",
      "A database query",
      "A programming language",
      "The arrangement of network devices and connections",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "Why use VLANs?",
    options: [
      "To increase monitor size",
      "To replace CPUs",
      "To create passwords",
      "To logically segment a network",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is database transaction atomicity?",
    options: [
      "A transaction is treated as an all-or-nothing unit",
      "Only reads are allowed",
      "Every query is public",
      "Data is always duplicated",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What does ACID stand for?",
    options: [
      "Array, Code, Index, Disk",
      "Atomicity, Consistency, Isolation, Durability",
      "Access, Control, Input, Data",
      "Authentication, Cloud, Internet, Design",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is a NoSQL document database?",
    options: [
      "A database that stores records as document-like structures",
      "A CPU cache",
      "A web protocol",
      "A relational-only table",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is database access control?",
    options: [
      "Deleting all users",
      "Increasing screen brightness",
      "Sorting rows",
      "Restricting who can perform which database operations",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is SQL injection?",
    options: [
      "A UI pattern",
      "A sorting method",
      "An attack that manipulates SQL through unsafe input",
      "A backup technique",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is salting a password hash?",
    options: [
      "Adding random data before hashing to make attacks harder",
      "Removing the password",
      "Encrypting a monitor",
      "Using a username as a key",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is least privilege?",
    options: [
      "Removing authentication",
      "Giving users/processes only the permissions they need",
      "Giving everyone admin access",
      "Sharing all passwords",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is a backup?",
    options: [
      "A separate copy used to restore data",
      "A live CPU",
      "A network packet",
      "A CSS property",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is database optimisation?",
    options: [
      "Improving performance/resource use",
      "Adding unnecessary duplication",
      "Removing all constraints",
      "Deleting indexes always",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is an audit log?",
    options: [
      "A keyboard",
      "A compiler",
      "A monitor",
      "A record of relevant actions/events for review",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is algorithmic bias?",
    options: [
      "A database key",
      "A network cable",
      "A faster algorithm",
      "Systematic unfairness or skew in an algorithm/model",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Why is privacy important in AI systems?",
    options: [
      "Privacy is only for hardware",
      "Models may process personal or sensitive data",
      "AI never uses data",
      "Privacy reduces RAM",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is explainability in AI?",
    options: [
      "Removing all features",
      "Encrypting every file",
      "Making models larger",
      "Ability to provide understandable reasons for model outputs",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is model evaluation?",
    options: [
      "Measuring how well a model performs using suitable metrics/data",
      "Formatting a disk",
      "Changing a monitor",
      "Writing a password",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Why separate training and test data?",
    options: [
      "To assess generalisation on unseen data",
      "To delete labels",
      "To avoid all training",
      "To increase bias",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is a false positive?",
    options: [
      "A correct positive",
      "Predicting a condition/class when it is actually absent",
      "Missing a real condition",
      "A true negative",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is a false negative?",
    options: [
      "Failing to detect a condition/class that is actually present",
      "A correct positive",
      "A true negative",
      "A false positive",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is responsible AI?",
    options: [
      "Using AI without testing",
      "Developing and using AI with attention to safety, fairness, privacy and accountability",
      "Removing all data",
      "Ignoring users",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is automation?",
    options: [
      "Screen repair",
      "Manual typing only",
      "Data deletion",
      "Using technology to perform tasks with reduced human intervention",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Why is human oversight useful in high-impact AI?",
    options: [
      "It makes errors impossible",
      "It can help review errors and contextual decisions",
      "It replaces every rule",
      "It removes the need for data",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Which algorithm explores graph neighbours level by level?",
    options: [
      "Binary search",
      "Depth-first search",
      "Insertion sort",
      "Breadth-first search",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText:
        "Which graph algorithm is commonly used for shortest paths with non-negative edge weights?",
    options: [
      "Bubble sort",
      "Binary search",
      "Selection sort",
      "Dijkstra's algorithm",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a spanning tree?",
    options: [
      "A tree connecting all vertices of a connected graph",
      "A stack",
      "A single vertex",
      "A graph with every possible edge",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is dynamic resizing in a hash table?",
    options: [
      "Encrypting values",
      "Increasing or decreasing table capacity as needed",
      "Changing passwords",
      "Sorting a graph",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is Cuckoo hashing designed to provide?",
    options: [
      "Fast lookup using multiple hash functions and relocation",
      "Database normalisation",
      "Image compression",
      "Graph traversal",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a distributed operating system?",
    options: [
      "An OS that manages resources across multiple networked computers as a coordinated system",
      "A browser",
      "An OS for one calculator",
      "A database",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is paging in memory management?",
    options: [
      "Deleting pages",
      "Creating web pages",
      "Encrypting memory",
      "Dividing memory into fixed-size pages/frames",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a distributed database?",
    options: [
      "A database whose data is stored across multiple locations/nodes",
      "A CPU cache",
      "A database on paper",
      "A single text file",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is server-side scripting useful for?",
    options: [
      "Changing keyboard hardware",
      "Drawing only static images",
      "Generating dynamic responses and processing requests on a server",
      "Formatting RAM",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is a REST API commonly used for?",
    options: [
      "CPU cooling",
      "Screen calibration",
      "Disk partitioning",
      "Communication between software systems using web conventions",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is big data commonly characterised by?",
    options: [
      "Large, fast and diverse datasets",
      "Only small datasets",
      "Only images",
      "Only text files",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is a real-time data pipeline?",
    options: [
      "A CPU register",
      "A static HTML file",
      "A paper report",
      "A system that processes data with low delay as it arrives",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is incident response?",
    options: [
      "Sorting numbers",
      "Writing CSS",
      "Organised handling of a cybersecurity incident",
      "Installing a printer",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is penetration testing?",
    options: [
      "Unauthorised theft",
      "Database backup",
      "Authorised security testing to identify vulnerabilities",
      "UI design",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is IPv6?",
    options: [
      "A database language",
      "A web framework",
      "A newer IP addressing protocol using 128-bit addresses",
      "A 16-bit protocol",
    ],
    correctIndex: 2,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is DNS caching?",
    options: [
      "Temporarily storing DNS results to reduce repeated lookups",
      "Changing IP standards",
      "Deleting domains",
      "Encrypting DNS",
    ],
    correctIndex: 0,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a design requirement?",
    options: [
      "A keyboard shortcut",
      "A random feature",
      "A compiler error",
      "A condition or capability the software must satisfy",
    ],
    correctIndex: 3,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is regression testing?",
    options: [
      "Testing only new hardware",
      "Testing to ensure changes did not break existing functionality",
      "Writing documentation",
      "Deleting old code",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is app signing?",
    options: [
      "Deleting permissions",
      "Using a digital signature to establish app authenticity/integrity",
      "Changing the icon",
      "Increasing RAM",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is a mobile push notification?",
    options: [
      "A database index",
      "A message delivered to a mobile app/device by a service",
      "A screen pixel",
      "A CPU instruction",
    ],
    correctIndex: 1,
    category: "Computer Science",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Mobile Applications"
  ),
];
