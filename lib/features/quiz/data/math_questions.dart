import '../models/question.dart';

/// Curated mathematics questions with explicit difficulty metadata.
const List<Question> mathQuestions = [
  Question(
    questionText: "If A = {1,2,3} and B = {3,4,5}, what is A ∩ B?",
    options: ["{1,2,3,4,5}", "{1,2}", "∅", "{3}"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If A = {1,2,3} and B = {3,4,5}, what is A ∪ B?",
    options: ["∅", "{1,2}", "{1,2,3,4,5}", "{3}"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "What is the cardinality of {2,4,6,8}?",
    options: ["3", "8", "5", "4"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which symbol represents the empty set?",
    options: ["U", "⊂", "∅", "∞"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "How many subsets does a set with 3 elements have?",
    options: ["3", "6", "9", "8"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which set is infinite?",
    options: ["{1,2,3}", "{5,10,15}", "{a,b,c}", "The set of integers"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which notation represents the set of positive integers?",
    options: ["{-1,0,1}", "{0,1,2}", "{1,2,3,...}", "{1,2,3}"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If A = {1,2,3,4}, what is A \\ {2,4}?",
    options: ["{2,4}", "∅", "{1,3}", "{1,2,3,4}"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If U = {1,2,3,4,5} and A = {2,4}, what is Aá¶œ?",
    options: ["{1,3,5}", "{1,2,3}", "{2,4}", "{4,5}"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which law states (A ∪ B)á¶œ = Aá¶œ ∩ Bá¶œ?",
    options: [
      "Commutative law",
      "Idempotent law",
      "De Morgan's law",
      "Identity law",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which operation is commutative?",
    options: ["A/B = B/A", "A − B = B − A", "Aá¶œ = Bá¶œ", "A ∪ B = B ∪ A"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "What is the power set of {a,b}?",
    options: ["{∅,a,b}", "{a,b}", "{{a},{b}}", "{∅,{a},{b},{a,b}}"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which interval represents 2 ≤ x < 5?",
    options: ["(2,5]", "(2,5)", "[2,5)", "[2,5]"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which number is irrational?",
    options: ["3/4", "0.125", "0.5", "√2"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "What is |−7|?",
    options: ["7", "−7", "14", "0"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If f(x)=2x+3, find f(4).",
    options: ["12", "11", "10", "8"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the domain of f(x)=√(x−2)?",
    options: ["x > 2", "All real x", "x ≤ 2", "x ≥ 2"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the range of f(x)=xÂ² for real x?",
    options: ["y > 0", "All real y", "y ≥ 0", "y ≤ 0"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText:
        "A function in which distinct inputs have distinct outputs is called what?",
    options: ["Identity", "Constant", "Many-one", "One-to-one"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText:
        "A function that maps onto every element of its codomain is called what?",
    options: ["Onto", "One-to-one", "Constant", "Even"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "Which function is even?",
    options: ["f(x)=xÂ²", "f(x)=x+1", "f(x)=2x", "f(x)=xÂ³"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "Which function is odd?",
    options: ["f(x)=xÂ³", "f(x)=4", "f(x)=xÂ²+1", "f(x)=xÂ²"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the inverse of f(x)=x+5?",
    options: ["x+5", "x/5", "5−x", "f⁻Â¹(x)=x−5"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=2x and g(x)=x+1, what is (f∘g)(x)?",
    options: ["x+2", "2x−2", "2x+2", "2x+1"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the identity function?",
    options: ["f(x)=0", "f(x)=x", "f(x)=1", "f(x)=xÂ²"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText:
        "A relation from A to B is a function when each element of A has what?",
    options: [
      "At least two images",
      "Exactly two images",
      "Exactly one image in B",
      "No image",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=3x−1, find f(0).",
    options: ["3", "1", "0", "−1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "Which graph represents y=|x|?",
    options: [
      "A circle",
      "A parabola opening downward",
      "A V-shaped graph",
      "A horizontal line",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=xÂ²−1, find f(−2).",
    options: ["5", "−5", "3", "−3"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=5 is constant, what is f(100)?",
    options: ["5", "100", "0", "500"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the degree of 4xÂ³−2x+1?",
    options: ["2", "3", "4", "1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the leading coefficient of 5x⁴−x+2?",
    options: ["5", "2", "−1", "4"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If P(x)=xÂ²−5x+6, which is a factor?",
    options: ["x−2", "x+2", "x−3", "x+6"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the remainder when P(x)=xÂ²+3x+2 is divided by x−1?",
    options: ["2", "5", "6", "4"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If P(2)=0, what theorem tells us that x−2 is a factor?",
    options: [
      "Remainder Theorem",
      "Binomial Theorem",
      "Factor Theorem",
      "Pythagoras' theorem",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "Which is a quadratic polynomial?",
    options: ["xÂ³+1", "4x+2", "7", "3xÂ²+2x−1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the degree of 7?",
    options: ["1", "0", "7", "−1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is (x+2)(x+3)?",
    options: ["xÂ²+5x+6", "xÂ²+4x+6", "xÂ²+6", "xÂ²+5x+5"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is xÂ²−9 factorised?",
    options: ["(x−9)(x+1)", "(x−3)(x+3)", "(x+9)(x−1)", "(x−3)Â²"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "How many roots can a non-zero quadratic have at most?",
    options: ["4", "1", "3", "2"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If the roots of xÂ²−7x+12 are Î± and Î², what is Î±+Î²?",
    options: ["5", "12", "7", "−7"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If the roots of xÂ²−7x+12 are Î± and Î², what is Î±Î²?",
    options: ["−12", "7", "12", "19"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the coefficient of xÂ² in 3xÂ²−4x+9?",
    options: ["2", "−4", "9", "3"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "Which method can divide polynomials of any degree?",
    options: [
      "Only differentiation",
      "Polynomial long division",
      "Only graphing",
      "Only factorisation",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What happens to the graph of y=f(x)+3 compared with y=f(x)?",
    options: [
      "It shifts down by 3",
      "It shifts up by 3",
      "It is reflected",
      "It shifts right by 3",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "Solve xÂ²−5x+6=0.",
    options: ["x=1 or 6", "x=2 or x=3", "x=−1 or 6", "x=−2 or −3"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve 2x+5=13.",
    options: ["x=9", "x=3", "x=8", "x=4"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve 3x−2<7.",
    options: ["x>3", "x≤3", "x<3", "x>−3"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve |x|=5.",
    options: ["x=0", "x=5 or x=−5", "x=5 only", "x=−5 only"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "What is the discriminant of axÂ²+bx+c=0?",
    options: ["bÂ²+4ac", "4ac−bÂ²", "2b−4ac", "bÂ²−4ac"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.beginner,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText:
        "If a quadratic has discriminant 0, how many distinct real roots does it have?",
    options: ["Three", "None", "Two", "One"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve xÂ²−9>0.",
    options: ["−3<x<3", "x<3", "x>−3", "x<−3 or x>3"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve x/2=6.",
    options: ["x=12", "x=4", "x=8", "x=3"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve √x=4 for real x.",
    options: ["x=16", "x=2", "x=12", "x=8"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Which inequality has solution x≥2?",
    options: ["2−x>0", "x−2≥0", "x+2≤0", "x−2≤0"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "What is the solution of xÂ²=0?",
    options: ["x=0", "No solution", "x=1", "x=−1"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve xÂ²−4x=0.",
    options: ["x=0 or x=4", "x=−4 or 0", "x=2 only", "x=4 only"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "What is the solution set of 2<x≤5 in interval notation?",
    options: ["[2,5)", "(2,5)", "[2,5]", "(2,5]"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "For √(x−1), what must be true for real x?",
    options: ["x>0", "x<1", "x≤1", "x≥1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText:
        "A system containing one linear and one quadratic equation can have at most how many real intersection points?",
    options: ["4", "2", "3", "1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText:
        "Which type of expression is commonly decomposed using partial fractions?",
    options: [
      "A trigonometric identity",
      "A constant only",
      "A matrix",
      "A rational function",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "What is the first step for an improper rational fraction?",
    options: [
      "Use sine",
      "Take its square root",
      "Perform polynomial division",
      "Differentiate it",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText:
        "A distinct linear factor (x−a) normally receives which partial-fraction form?",
    options: ["AxÂ²", "A/(x−a)Â² only", "A/(x−a)", "A(x−a)"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "For a repeated factor (x−a)Â², which terms are required?",
    options: ["A/(x−a) + B/(x−a)Â²", "A/(x−a) only", "A/(x−a)Â³", "Ax+B only"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText:
        "If the denominator contains xÂ²+1, what numerator form is normally used?",
    options: ["A/x", "Ax+B", "AxÂ²", "A only"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "Why are partial fractions useful in calculus?",
    options: [
      "They turn every function into a polynomial",
      "They always remove variables",
      "They can simplify integration",
      "They eliminate constants",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText:
        "What must be true before decomposing a proper rational function?",
    options: [
      "The numerator must be zero",
      "The denominator must be 1",
      "The denominator is factored as far as appropriate",
      "The degree of numerator must be greater",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "Which denominator is a repeated linear factor?",
    options: ["x+5", "(x−2)(x+3)", "xÂ²+4", "(x−2)Â²"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "What is the degree of 3xÂ²+1?",
    options: ["2", "0", "1", "3"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText:
        "Partial fractions are applied to expressions of the form what?",
    options: ["P(x)+Q(x)", "P(x)/Q(x)", "P(x)Q(x) only", "√P(x)"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "Evaluate log₁₀(100).",
    options: ["10", "1", "100", "2"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "If 2Â³=8, then log₂(8)=?",
    options: ["2", "8", "3", "4"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is ln(e)?",
    options: ["e", "10", "1", "0"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is ln(1)?",
    options: ["−1", "0", "e", "1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Simplify log_a(xy).",
    options: [
      "log_a(x+y)",
      "log_a x + log_a y",
      "log_a x − log_a y",
      "(log_a x)(log_a y)",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Simplify log_a(x/y).",
    options: [
      "log_a(x−y)",
      "(log_a x)/(log_a y)",
      "log_a x + log_a y",
      "log_a x − log_a y",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is log_a(x^n)?",
    options: ["log_a x/n", "n+log_a x", "log_a(x+n)", "n log_a x"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Solve 3^x=27.",
    options: ["x=2", "x=4", "x=9", "x=3"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Solve 10^x=0.01.",
    options: ["x=−2", "x=−1", "x=2", "x=1"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is the change-of-base formula for log_a b?",
    options: ["a ln(b)", "ln(b)/ln(a)", "b ln(a)", "ln(a)/ln(b)"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Which function is the inverse of y=e^x?",
    options: ["y=10^x", "y=ln x", "y=1/x", "y=xÂ²"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText:
        "An exponential growth model has a constant ratio greater than what between successive equal time intervals?",
    options: ["1", "−1", "0", "−2"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "In an exponential decay model, the base is typically what?",
    options: [
      "Between 0 and 1",
      "Negative",
      "Greater than 2 only",
      "Equal to 2 only",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is the domain of ln(x)?",
    options: ["x<0", "All real x", "x>0", "x≥0"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is the range of e^x for real x?",
    options: ["All real y", "y<0", "y>0", "y≥0"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Find the common difference of 4,7,10,13,...",
    options: ["2", "−3", "3", "4"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "Find the 10th term of 2,5,8,...",
    options: ["26", "29", "30", "32"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText:
        "What is the nth term of an arithmetic sequence with first term a and difference d?",
    options: ["a+nd", "a−nd", "ad⁷", "a+(n−1)d"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText:
        "What is the sum of the first n terms of an arithmetic series?",
    options: ["a/d", "n(a+d)", "n/2[2a+(n−1)d]", "a+(n−1)d"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the common ratio of 3,6,12,24,...?",
    options: ["1/2", "2", "4", "3"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "Find the 5th term of 2,4,8,16,...",
    options: ["64", "32", "30", "24"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "A sequence with constant ratio is called what?",
    options: [
      "Linear function",
      "Periodic sequence",
      "Arithmetic sequence",
      "Geometric sequence",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the nth term of a geometric sequence?",
    options: ["a/r^n", "a+(n−1)r", "ar^(n−1)", "ar+n"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText:
        "What is the sum to infinity of a geometric series when |r|<1?",
    options: ["a/(1−r)", "ar/(1−a)", "a(1−r)", "a/(1+r)"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "Is 1,3,5,7,... increasing or decreasing?",
    options: ["Increasing", "Periodic only", "Constant", "Decreasing"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the 1st term of the sequence a_n=3n+2?",
    options: ["3", "5", "2", "6"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "If a_n=2n−1, what is a_6?",
    options: ["12", "13", "10", "11"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the sum 1+2+3+4+5?",
    options: ["10", "20", "12", "15"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the common difference of 20,17,14,11,...?",
    options: ["−4", "3", "−3", "−2"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "A sequence that repeats its values is called what?",
    options: [
      "Arithmetic sequence",
      "Geometric sequence",
      "Constant sequence",
      "Periodic sequence",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.easyIntermediate,
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the gradient of y=3x+2?",
    options: ["1", "2", "3", "−3"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the y-intercept of y=4x−7?",
    options: ["4", "−7", "−4", "7"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "Find the distance between (0,0) and (3,4).",
    options: ["6", "5", "4", "7"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "Find the midpoint of (2,4) and (6,8).",
    options: ["(2,6)", "(4,6)", "(3,4)", "(8,12)"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the gradient of a horizontal line?",
    options: ["1", "Undefined", "−1", "0"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the gradient of a vertical line?",
    options: ["−1", "Undefined", "0", "1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText:
        "The slopes of two perpendicular non-vertical lines satisfy what relation?",
    options: ["m₁=m₂", "m₁+m₂=−1", "m₁m₂=−1", "m₁m₂=1"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText:
        "What is the equation of a line through (0,2) with gradient 3?",
    options: ["y=3x−2", "y=3x+2", "y=2x+3", "y=x+2"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the radius of xÂ²+yÂ²=25?",
    options: ["√25/2", "25", "10", "5"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the centre of xÂ²+yÂ²=25?",
    options: ["(5,5)", "(0,25)", "(0,0)", "(25,0)"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText:
        "What is the equation of a circle with centre (2,3) and radius 4?",
    options: [
      "(x−2)+(y−3)=16",
      "(x+2)Â²+(y+3)Â²=4",
      "(x−2)Â²+(y−3)Â²=16",
      "xÂ²+yÂ²=4",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the gradient between (1,2) and (3,6)?",
    options: ["2", "4", "3", "1"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the x-intercept of y=2x−6?",
    options: ["−3", "3", "2", "6"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText:
        "If two lines have equal gradients, they are either identical or what?",
    options: [
      "Perpendicular",
      "Intersecting at right angles",
      "Curved",
      "Parallel",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the slope-intercept form of a line?",
    options: ["y=m/c+x", "axÂ²+bx+c=0", "x=my+c", "y=mx+c"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is sin 30Â°?",
    options: ["√3/2", "1", "1/2", "0"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is cos 60Â°?",
    options: ["0", "1/2", "√3/2", "1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is tan 45Â°?",
    options: ["0", "√3", "1", "1/2"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is sin 90Â°?",
    options: ["−1", "1/2", "0", "1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is cos 0Â°?",
    options: ["1/2", "−1", "1", "0"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is tan 0Â°?",
    options: ["−1", "0", "Undefined", "1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the period of sin x in degrees?",
    options: ["360Â°", "720Â°", "90Â°", "180Â°"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the period of tan x in degrees?",
    options: ["360Â°", "180Â°", "90Â°", "45Â°"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Convert 180Â° to radians.",
    options: ["Ï€/2", "Ï€/4", "Ï€", "2Ï€"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Convert 90Â° to radians.",
    options: ["2Ï€", "Ï€", "Ï€/2", "Ï€/4"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Convert Ï€/3 radians to degrees.",
    options: ["90Â°", "120Â°", "60Â°", "30Â°"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What identity is always true?",
    options: [
      "sinÂ²x−cosÂ²x=1",
      "sinÂ²x+cosÂ²x=1",
      "sin x+cos x=1",
      "tanÂ²x+cosÂ²x=1",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is tan x in terms of sine and cosine?",
    options: ["1/(sin x cos x)", "sin xÂ·cos x", "sin x/cos x", "cos x/sin x"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the arc length formula when Î¸ is in radians?",
    options: ["s=rÎ¸", "s=2r+Î¸", "s=r/Î¸", "s=Ï€rÂ²Î¸"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the area of a sector with angle Î¸ in radians?",
    options: ["2rÎ¸", "Ï€rÂ²", "rÎ¸", "1/2 rÂ²Î¸"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Differentiate xÂ².",
    options: ["2x", "x", "xÂ²", "2"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate 5x.",
    options: ["5x", "x", "0", "5"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate a constant 7.",
    options: ["0", "−7", "1", "7"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate xÂ³.",
    options: ["3x", "xÂ²", "x⁴", "3xÂ²"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate x⁵.",
    options: ["5x⁴", "x⁴", "x⁶", "5x"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of sin x?",
    options: ["−sin x", "cos x", "tan x", "−cos x"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of cos x?",
    options: ["sin x", "−sin x", "cos x", "tan x"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of e^x?",
    options: ["ln x", "xe^(x−1)", "e^x", "1"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What does dy/dx represent?",
    options: [
      "The integral of y",
      "The inverse of y",
      "The value of y",
      "The derivative of y with respect to x",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "At a stationary point, what is usually true?",
    options: ["x=0", "dy/dx=0", "y=0", "dÂ²y/dxÂ²=0 always"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What does a positive derivative indicate on an interval?",
    options: [
      "The function is increasing",
      "The function is decreasing",
      "The function is undefined",
      "The function is constant",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of 1/x?",
    options: ["x", "1/xÂ²", "−xÂ²", "−1/xÂ²"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate 3xÂ²+4x.",
    options: ["6x+4", "3x+4", "xÂ²+4", "6x"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the product rule used for?",
    options: [
      "Differentiating a product of functions",
      "A sum of constants",
      "A quotient only",
      "A constant only",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the chain rule used for?",
    options: [
      "Finding sets",
      "Solving matrices",
      "Differentiating composite functions",
      "Adding fractions",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "∫x dx = ?",
    options: ["x+C", "xÂ²/2 + C", "2x+C", "xÂ²+C"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫1 dx = ?",
    options: ["xÂ²+C", "x+C", "1+C", "0"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫xÂ² dx = ?",
    options: ["xÂ³+C", "xÂ³/3 + C", "2x+C", "xÂ²/2+C"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫e^x dx = ?",
    options: ["e^x+C", "xe^x+C", "ln x+C", "1/e^x+C"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫cos x dx = ?",
    options: ["sin x+C", "cos x+C", "−sin x+C", "tan x+C"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.intermediate,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫sin x dx = ?",
    options: ["−cos x+C", "tan x+C", "sin x+C", "cos x+C"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What does C represent in an indefinite integral?",
    options: [
      "The upper limit",
      "A constant of integration",
      "The derivative",
      "A variable",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is the area under a curve between a and b found using?",
    options: [
      "A definite integral",
      "Only differentiation",
      "A set union",
      "A determinant",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫2x dx = ?",
    options: ["x+C", "2xÂ²+C", "xÂ²/2+C", "xÂ²+C"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫3 dx = ?",
    options: ["0", "x/3+C", "3x+C", "3+C"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "If F'(x)=f(x), what is F called?",
    options: [
      "A factor of f",
      "A root of f",
      "A limit only",
      "An antiderivative of f",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is the power rule for ∫x^n dx, n≠−1?",
    options: ["nx^(n−1)+C", "x^(n+1)/(n+1)+C", "x^n/n+C", "(n+1)x^n+C"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is ∫1/x dx?",
    options: ["x+C", "ln|x|+C", "1/xÂ²+C", "e^x+C"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What theorem connects differentiation and integration?",
    options: [
      "Fundamental Theorem of Calculus",
      "Binomial Theorem",
      "Factor Theorem",
      "Remainder Theorem",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "A definite integral can represent what geometrically?",
    options: ["Only volume", "Only slope", "Signed area", "Only perimeter"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is the mean of 2,4,6,8?",
    options: ["6", "20", "4", "5"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the median of 1,3,5,7,9?",
    options: ["5", "7", "4", "3"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the mode of 2,2,3,4?",
    options: ["3", "No mode", "4", "2"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the range of 4,9,12,15?",
    options: ["15", "19", "9", "11"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "Which measure is most affected by extreme values?",
    options: ["Mean", "Mode", "Median", "Quartile position"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the probability of an impossible event?",
    options: ["0", "1", "−1", "1/2"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the probability of a certain event?",
    options: ["−1", "0", "1", "1/2"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the complement rule?",
    options: [
      "P(Aá¶œ)=P(A)",
      "P(Aá¶œ)=1−P(A)",
      "P(Aá¶œ)=P(A)+1",
      "P(Aá¶œ)=P(A)/2",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is a population in statistics?",
    options: [
      "The entire group under study",
      "A single observation",
      "A graph",
      "Only the sample mean",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is a sample?",
    options: [
      "A subset of a population",
      "A parameter only",
      "A frequency table",
      "The whole population",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the variance related to?",
    options: [
      "Sample size only",
      "Only location",
      "Only category names",
      "Spread of data",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What does standard deviation measure?",
    options: [
      "Typical spread around the mean",
      "The median only",
      "The number of observations only",
      "The maximum value only",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the interquartile range?",
    options: ["Q1+Q3", "Q3−Q1", "Q3/Q1", "Q2−Q1"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "Which graph is suitable for continuous grouped data?",
    options: [
      "Bar chart with gaps only",
      "Pictogram only",
      "Histogram",
      "Pie chart only",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What does a scatter diagram help investigate?",
    options: [
      "A single median",
      "Relationship between two variables",
      "Set complements",
      "Polynomial division",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "A fair coin is tossed once. Probability of heads?",
    options: ["1/4", "0", "1/2", "1"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "A fair die is rolled. Probability of a 6?",
    options: ["1/6", "1/3", "1/2", "1/5"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "A fair die is rolled. Probability of an even number?",
    options: ["1/6", "1/3", "1/2", "2/3"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "If P(A)=0.3, what is P(Aá¶œ)?",
    options: ["1.3", "0.7", "0.3", "0"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "If A and B are mutually exclusive, what is P(A∩B)?",
    options: ["P(A)+P(B)", "0", "1", "P(A)P(B)"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "For independent events, P(A∩B)=?",
    options: ["P(A)P(B)", "P(A)/P(B)", "P(A)+P(B)", "P(A)−P(B)"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is conditional probability P(A|B)?",
    options: ["P(A)+P(B)", "P(A∩B)/P(B)", "P(A)P(B)", "P(B)/P(A)"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText:
        "How many outcomes are possible when two fair coins are tossed?",
    options: ["3", "2", "4", "6"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText:
        "What is the probability of getting two heads in two fair coin tosses?",
    options: ["1/3", "1/4", "1/2", "3/4"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is the sample space for a single die?",
    options: ["{1,2,3,4,5,6}", "{2,4,6,8}", "{0,1,2}", "{H,T}"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is the addition rule for mutually exclusive A and B?",
    options: [
      "P(A∪B)=P(A)−P(B)",
      "P(A∪B)=P(A)+P(B)",
      "P(A∪B)=0",
      "P(A∪B)=P(A)P(B)",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "If P(A)=0.4 and P(B)=0.5 and A,B are independent, P(A∩B)=?",
    options: ["0.1", "0.45", "0.9", "0.2"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is a random variable?",
    options: [
      "A set only",
      "A constant",
      "A fixed equation",
      "A variable whose value is determined by chance",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText:
        "Which distribution is associated with repeated independent Bernoulli trials?",
    options: [
      "Uniform only",
      "Binomial distribution",
      "Poisson only",
      "Normal only",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText:
        "What is the sum of probabilities of all outcomes in a sample space?",
    options: ["1/2", "2", "0", "1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is 5!?",
    options: ["720", "60", "120", "24"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "How many ways can 3 distinct books be arranged?",
    options: ["6", "12", "3", "9"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What does nPr count?",
    options: [
      "Ordered selections",
      "Only subsets of size 1",
      "Unordered selections",
      "Only repetitions",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What does nCr count?",
    options: [
      "Only arrangements",
      "Only permutations with repetition",
      "Ordered selections",
      "Unordered selections",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is 5C2?",
    options: ["5", "15", "20", "10"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is 5P2?",
    options: ["10", "25", "15", "20"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is 0!?",
    options: ["0", "Undefined", "−1", "1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "How many ways can 4 people stand in a line?",
    options: ["16", "8", "12", "24"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is the combinations formula?",
    options: ["r!/(n−r)!", "n!/(n+r)!", "n!/[r!(n−r)!]", "n!/r!"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "When does order matter?",
    options: ["In combinations", "Only in sets", "Never", "In permutations"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.hard,
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is the coefficient of x in (1+x)^3?",
    options: ["3", "1", "2", "6"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is 4C2?",
    options: ["4", "12", "6", "8"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "How many terms are in (a+b)^5?",
    options: ["10", "6", "4", "5"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "Which triangle gives binomial coefficients?",
    options: [
      "Fibonacci triangle",
      "Sierpinski only",
      "Pythagorean triangle",
      "Pascal's triangle",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is the general term in (a+b)^n?",
    options: ["nPr a^r", "nCr a^(n−r)b^r", "a+b+n", "n(a+b)"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is the coefficient of xÂ² in (1+x)^4?",
    options: ["4", "12", "8", "6"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is the constant term of (x+2)^3?",
    options: ["4", "2", "6", "8"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText:
        "The binomial series for rational powers generally requires what condition?",
    options: ["|x|>1", "x<−1", "x=1 only", "|x|<1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is (1+x)^2?",
    options: ["1+2x+xÂ²", "1+xÂ²", "1+3x+xÂ²", "1+x+xÂ²"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What identity relates adjacent binomial coefficients?",
    options: ["nCr=nr", "nCr=nPr", "nCr + nC(r−1) = (n+1)Cr", "nCr+nPr=1"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is iÂ²?",
    options: ["−i", "i", "1", "−1"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the real part of 3+4i?",
    options: ["i", "−3", "4", "3"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the imaginary part of 3+4i?",
    options: ["3", "4", "−4", "0"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the conjugate of 5−2i?",
    options: ["5−2i", "−5+2i", "5+2i", "−5−2i"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is |3+4i|?",
    options: ["5", "1", "7", "25"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is (2+i)+(3+2i)?",
    options: ["1+3i", "5+3i", "5+i", "6+2i"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is (2+i)(3−i)?",
    options: ["7−i", "6−i", "5+3i", "7+i"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText:
        "In an Argand diagram, what does the horizontal axis represent?",
    options: ["Real part", "Modulus", "Argument only", "Imaginary part"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the modulus of a+bi?",
    options: ["√(a+b)", "a+b", "√(aÂ²+bÂ²)", "aÂ²+bÂ²"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "If two complex numbers are equal, what must match?",
    options: [
      "Only real parts",
      "Only moduli",
      "Their real and imaginary parts",
      "Only arguments",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the determinant of [[a,b],[c,d]]?",
    options: ["ad−bc", "ac−bd", "ad+bc", "ab−cd"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the identity matrix of order 2?",
    options: [
      "[[1,0],[0,1]]",
      "[[0,0],[0,0]]",
      "[[0,1],[1,0]]",
      "[[1,1],[0,1]]",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is (1,2)+(3,4)?",
    options: ["(3,6)", "(2,2)", "(4,8)", "(4,6)"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is 2(3,−1)?",
    options: ["(6,−1)", "(5,1)", "(3,−2)", "(6,−2)"],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the magnitude of vector (3,4)?",
    options: ["7", "5", "1", "12"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText:
        "Two vectors are perpendicular when their dot product is what?",
    options: ["0", "1", "−1", "Their magnitudes"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the order of a matrix with 3 rows and 2 columns?",
    options: ["2Ã—3", "3+2", "3Ã—2", "6Ã—1"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "When does a square matrix have an inverse?",
    options: [
      "Only if entries are positive",
      "When determinant is zero",
      "When its determinant is non-zero",
      "Always",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What does a position vector describe?",
    options: [
      "A point relative to the origin",
      "A determinant",
      "A probability",
      "Only a scalar",
    ],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the zero vector?",
    options: ["(0,0) in 2D", "(1,1)", "(0,1)", "(−1,−1)"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the second derivative of xÂ³?",
    options: ["6x", "3xÂ²", "6", "x"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "If s(t) is displacement, what does s''(t) represent?",
    options: ["Acceleration", "Velocity", "Jerk only", "Displacement"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is d/dx[ln x]?",
    options: ["1/x", "e^x", "x", "ln x"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is d/dx[e^(2x)]?",
    options: ["e^x", "2x e^(2x)", "2e^(2x)", "e^(2x)"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is d/dx[sin(3x)]?",
    options: ["cos(3x)", "3sin(3x)", "3cos(3x)", "−3sin(3x)"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is the quotient rule used for?",
    options: [
      "Finding a determinant",
      "Solving a set",
      "Differentiating a quotient",
      "Integrating a sum",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText:
        "At a local maximum, what is the first derivative often equal to?",
    options: ["0", "1", "Infinity", "−1"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText:
        "A second derivative greater than zero at a stationary point indicates what?",
    options: [
      "A point of inflection always",
      "A local maximum",
      "No information",
      "A local minimum",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is implicit differentiation used for?",
    options: [
      "Only matrices",
      "Relations where y is not isolated",
      "Only sequences",
      "Only constants",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is related rates about?",
    options: [
      "Only integration",
      "Only sets",
      "Rates of change of related quantities",
      "Only probability",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText:
        "Which method is useful for integrating a product such as x e^x?",
    options: [
      "Factor theorem",
      "Remainder theorem",
      "Integration by parts",
      "Completing the square only",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "In integration by parts, ∫u dv = ?",
    options: ["uv+∫v du", "uv−∫v du", "v/u", "u/v"],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is ∫secÂ²x dx?",
    options: ["sec x+C", "−tan x+C", "tan x+C", "sin x+C"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is ∫1/(1+xÂ²) dx?",
    options: ["arctan x+C", "1/x+C", "ln(1+xÂ²)+C", "tan x+C"],
    correctIndex: 0,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is substitution in integration mainly used for?",
    options: [
      "Sorting data",
      "Simplifying a composite integrand",
      "Finding a median",
      "Finding a determinant",
    ],
    correctIndex: 1,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is an improper integral?",
    options: [
      "An integral equal to zero",
      "A definite integral only",
      "An integral of a polynomial",
      "An integral with an infinite limit or unbounded integrand",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What can a double integral be used to find?",
    options: [
      "Only roots",
      "Only slope",
      "Only permutations",
      "Volume or area in suitable contexts",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What does ∫_a^b f(x)dx represent?",
    options: [
      "Only maximum value",
      "Only derivative",
      "Net signed area from a to b",
      "Only perimeter",
    ],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is ∫2/(x) dx?",
    options: ["ln|2x|+C", "xÂ²+C", "2ln|x|+C", "2/x+C"],
    correctIndex: 2,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText:
        "Which technique is often used for rational functions after decomposition?",
    options: [
      "Pascal's triangle",
      "Matrix inversion",
      "Induction",
      "Partial fractions",
    ],
    correctIndex: 3,
    category: "Mathematics",
    difficulty: Difficulty.expert,
    // syllabusTopic: "Integral Calculus II"
  ),
];
