import '../models/question.dart';

class QuestionBank {
  const QuestionBank._();

  static const List<Question> questionBank = [
  Question(
    questionText: "If A = {1,2,3} and B = {3,4,5}, what is A ∩ B?",
    options: ["{1,2,3,4,5}", "{1,2}", "∅", "{3}"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If A = {1,2,3} and B = {3,4,5}, what is A ∪ B?",
    options: ["∅", "{1,2}", "{1,2,3,4,5}", "{3}"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "What is the cardinality of {2,4,6,8}?",
    options: ["3", "8", "5", "4"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which symbol represents the empty set?",
    options: ["U", "⊂", "∅", "∞"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "How many subsets does a set with 3 elements have?",
    options: ["3", "6", "9", "8"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which set is infinite?",
    options: ["{1,2,3}", "{5,10,15}", "{a,b,c}", "The set of integers"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which notation represents the set of positive integers?",
    options: ["{-1,0,1}", "{0,1,2}", "{1,2,3,...}", "{1,2,3}"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If A = {1,2,3,4}, what is A \\ {2,4}?",
    options: ["{2,4}", "∅", "{1,3}", "{1,2,3,4}"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If U = {1,2,3,4,5} and A = {2,4}, what is Aá¶œ?",
    options: ["{1,3,5}", "{1,2,3}", "{2,4}", "{4,5}"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which law states (A ∪ B)á¶œ = Aá¶œ ∩ Bá¶œ?",
    options: ["Commutative law", "Idempotent law", "De Morgan's law", "Identity law"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which operation is commutative?",
    options: ["A/B = B/A", "A − B = B − A", "Aá¶œ = Bá¶œ", "A ∪ B = B ∪ A"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "What is the power set of {a,b}?",
    options: ["{∅,a,b}", "{a,b}", "{{a},{b}}", "{∅,{a},{b},{a,b}}"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which interval represents 2 ≤ x < 5?",
    options: ["(2,5]", "(2,5)", "[2,5)", "[2,5]"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "Which number is irrational?",
    options: ["3/4", "0.125", "0.5", "√2"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "What is |−7|?",
    options: ["7", "−7", "14", "0"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Sets"
  ),
  Question(
    questionText: "If f(x)=2x+3, find f(4).",
    options: ["12", "11", "10", "8"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the domain of f(x)=√(x−2)?",
    options: ["x > 2", "All real x", "x ≤ 2", "x ≥ 2"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the range of f(x)=xÂ² for real x?",
    options: ["y > 0", "All real y", "y ≥ 0", "y ≤ 0"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "A function in which distinct inputs have distinct outputs is called what?",
    options: ["Identity", "Constant", "Many-one", "One-to-one"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "A function that maps onto every element of its codomain is called what?",
    options: ["Onto", "One-to-one", "Constant", "Even"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "Which function is even?",
    options: ["f(x)=xÂ²", "f(x)=x+1", "f(x)=2x", "f(x)=xÂ³"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "Which function is odd?",
    options: ["f(x)=xÂ³", "f(x)=4", "f(x)=xÂ²+1", "f(x)=xÂ²"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the inverse of f(x)=x+5?",
    options: ["x+5", "x/5", "5−x", "f⁻Â¹(x)=x−5"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=2x and g(x)=x+1, what is (f∘g)(x)?",
    options: ["x+2", "2x−2", "2x+2", "2x+1"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the identity function?",
    options: ["f(x)=0", "f(x)=x", "f(x)=1", "f(x)=xÂ²"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "A relation from A to B is a function when each element of A has what?",
    options: ["At least two images", "Exactly two images", "Exactly one image in B", "No image"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=3x−1, find f(0).",
    options: ["3", "1", "0", "−1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "Which graph represents y=|x|?",
    options: ["A circle", "A parabola opening downward", "A V-shaped graph", "A horizontal line"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=xÂ²−1, find f(−2).",
    options: ["5", "−5", "3", "−3"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "If f(x)=5 is constant, what is f(100)?",
    options: ["5", "100", "0", "500"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Functions"
  ),
  Question(
    questionText: "What is the degree of 4xÂ³−2x+1?",
    options: ["2", "3", "4", "1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the leading coefficient of 5x⁴−x+2?",
    options: ["5", "2", "−1", "4"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If P(x)=xÂ²−5x+6, which is a factor?",
    options: ["x−2", "x+2", "x−3", "x+6"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the remainder when P(x)=xÂ²+3x+2 is divided by x−1?",
    options: ["2", "5", "6", "4"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If P(2)=0, what theorem tells us that x−2 is a factor?",
    options: ["Remainder Theorem", "Binomial Theorem", "Factor Theorem", "Pythagoras' theorem"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "Which is a quadratic polynomial?",
    options: ["xÂ³+1", "4x+2", "7", "3xÂ²+2x−1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the degree of 7?",
    options: ["1", "0", "7", "−1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is (x+2)(x+3)?",
    options: ["xÂ²+5x+6", "xÂ²+4x+6", "xÂ²+6", "xÂ²+5x+5"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is xÂ²−9 factorised?",
    options: ["(x−9)(x+1)", "(x−3)(x+3)", "(x+9)(x−1)", "(x−3)Â²"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "How many roots can a non-zero quadratic have at most?",
    options: ["4", "1", "3", "2"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If the roots of xÂ²−7x+12 are Î± and Î², what is Î±+Î²?",
    options: ["5", "12", "7", "−7"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "If the roots of xÂ²−7x+12 are Î± and Î², what is Î±Î²?",
    options: ["−12", "7", "12", "19"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What is the coefficient of xÂ² in 3xÂ²−4x+9?",
    options: ["2", "−4", "9", "3"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "Which method can divide polynomials of any degree?",
    options: ["Only differentiation", "Polynomial long division", "Only graphing", "Only factorisation"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "What happens to the graph of y=f(x)+3 compared with y=f(x)?",
    options: ["It shifts down by 3", "It shifts up by 3", "It is reflected", "It shifts right by 3"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Polynomial Functions"
  ),
  Question(
    questionText: "Solve xÂ²−5x+6=0.",
    options: ["x=1 or 6", "x=2 or x=3", "x=−1 or 6", "x=−2 or −3"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve 2x+5=13.",
    options: ["x=9", "x=3", "x=8", "x=4"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve 3x−2<7.",
    options: ["x>3", "x≤3", "x<3", "x>−3"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve |x|=5.",
    options: ["x=0", "x=5 or x=−5", "x=5 only", "x=−5 only"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "What is the discriminant of axÂ²+bx+c=0?",
    options: ["bÂ²+4ac", "4ac−bÂ²", "2b−4ac", "bÂ²−4ac"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "If a quadratic has discriminant 0, how many distinct real roots does it have?",
    options: ["Three", "None", "Two", "One"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve xÂ²−9>0.",
    options: ["−3<x<3", "x<3", "x>−3", "x<−3 or x>3"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve x/2=6.",
    options: ["x=12", "x=4", "x=8", "x=3"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve √x=4 for real x.",
    options: ["x=16", "x=2", "x=12", "x=8"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Which inequality has solution x≥2?",
    options: ["2−x>0", "x−2≥0", "x+2≤0", "x−2≤0"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "What is the solution of xÂ²=0?",
    options: ["x=0", "No solution", "x=1", "x=−1"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Solve xÂ²−4x=0.",
    options: ["x=0 or x=4", "x=−4 or 0", "x=2 only", "x=4 only"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "What is the solution set of 2<x≤5 in interval notation?",
    options: ["[2,5)", "(2,5)", "[2,5]", "(2,5]"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "For √(x−1), what must be true for real x?",
    options: ["x>0", "x<1", "x≤1", "x≥1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "A system containing one linear and one quadratic equation can have at most how many real intersection points?",
    options: ["4", "2", "3", "1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Equations and Inequalities"
  ),
  Question(
    questionText: "Which type of expression is commonly decomposed using partial fractions?",
    options: ["A trigonometric identity", "A constant only", "A matrix", "A rational function"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "What is the first step for an improper rational fraction?",
    options: ["Use sine", "Take its square root", "Perform polynomial division", "Differentiate it"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "A distinct linear factor (x−a) normally receives which partial-fraction form?",
    options: ["AxÂ²", "A/(x−a)Â² only", "A/(x−a)", "A(x−a)"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "For a repeated factor (x−a)Â², which terms are required?",
    options: ["A/(x−a) + B/(x−a)Â²", "A/(x−a) only", "A/(x−a)Â³", "Ax+B only"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "If the denominator contains xÂ²+1, what numerator form is normally used?",
    options: ["A/x", "Ax+B", "AxÂ²", "A only"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "Why are partial fractions useful in calculus?",
    options: ["They turn every function into a polynomial", "They always remove variables", "They can simplify integration", "They eliminate constants"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "What must be true before decomposing a proper rational function?",
    options: ["The numerator must be zero", "The denominator must be 1", "The denominator is factored as far as appropriate", "The degree of numerator must be greater"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "Which denominator is a repeated linear factor?",
    options: ["x+5", "(x−2)(x+3)", "xÂ²+4", "(x−2)Â²"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "What is the degree of 3xÂ²+1?",
    options: ["2", "0", "1", "3"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "Partial fractions are applied to expressions of the form what?",
    options: ["P(x)+Q(x)", "P(x)/Q(x)", "P(x)Q(x) only", "√P(x)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Partial Fractions"
  ),
  Question(
    questionText: "Evaluate log₁₀(100).",
    options: ["10", "1", "100", "2"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "If 2Â³=8, then log₂(8)=?",
    options: ["2", "8", "3", "4"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is ln(e)?",
    options: ["e", "10", "1", "0"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is ln(1)?",
    options: ["−1", "0", "e", "1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Simplify log_a(xy).",
    options: ["log_a(x+y)", "log_a x + log_a y", "log_a x − log_a y", "(log_a x)(log_a y)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Simplify log_a(x/y).",
    options: ["log_a(x−y)", "(log_a x)/(log_a y)", "log_a x + log_a y", "log_a x − log_a y"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is log_a(x^n)?",
    options: ["log_a x/n", "n+log_a x", "log_a(x+n)", "n log_a x"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Solve 3^x=27.",
    options: ["x=2", "x=4", "x=9", "x=3"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Solve 10^x=0.01.",
    options: ["x=−2", "x=−1", "x=2", "x=1"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is the change-of-base formula for log_a b?",
    options: ["a ln(b)", "ln(b)/ln(a)", "b ln(a)", "ln(a)/ln(b)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Which function is the inverse of y=e^x?",
    options: ["y=10^x", "y=ln x", "y=1/x", "y=xÂ²"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "An exponential growth model has a constant ratio greater than what between successive equal time intervals?",
    options: ["1", "−1", "0", "−2"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "In an exponential decay model, the base is typically what?",
    options: ["Between 0 and 1", "Negative", "Greater than 2 only", "Equal to 2 only"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is the domain of ln(x)?",
    options: ["x<0", "All real x", "x>0", "x≥0"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "What is the range of e^x for real x?",
    options: ["All real y", "y<0", "y>0", "y≥0"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Exponential and Logarithmic Functions"
  ),
  Question(
    questionText: "Find the common difference of 4,7,10,13,...",
    options: ["2", "−3", "3", "4"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "Find the 10th term of 2,5,8,...",
    options: ["26", "29", "30", "32"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the nth term of an arithmetic sequence with first term a and difference d?",
    options: ["a+nd", "a−nd", "ad⁷", "a+(n−1)d"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the sum of the first n terms of an arithmetic series?",
    options: ["a/d", "n(a+d)", "n/2[2a+(n−1)d]", "a+(n−1)d"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the common ratio of 3,6,12,24,...?",
    options: ["1/2", "2", "4", "3"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "Find the 5th term of 2,4,8,16,...",
    options: ["64", "32", "30", "24"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "A sequence with constant ratio is called what?",
    options: ["Linear function", "Periodic sequence", "Arithmetic sequence", "Geometric sequence"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the nth term of a geometric sequence?",
    options: ["a/r^n", "a+(n−1)r", "ar^(n−1)", "ar+n"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the sum to infinity of a geometric series when |r|<1?",
    options: ["a/(1−r)", "ar/(1−a)", "a(1−r)", "a/(1+r)"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "Is 1,3,5,7,... increasing or decreasing?",
    options: ["Increasing", "Periodic only", "Constant", "Decreasing"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the 1st term of the sequence a_n=3n+2?",
    options: ["3", "5", "2", "6"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "If a_n=2n−1, what is a_6?",
    options: ["12", "13", "10", "11"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the sum 1+2+3+4+5?",
    options: ["10", "20", "12", "15"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the common difference of 20,17,14,11,...?",
    options: ["−4", "3", "−3", "−2"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "A sequence that repeats its values is called what?",
    options: ["Arithmetic sequence", "Geometric sequence", "Constant sequence", "Periodic sequence"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Sequences and Series"
  ),
  Question(
    questionText: "What is the gradient of y=3x+2?",
    options: ["1", "2", "3", "−3"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the y-intercept of y=4x−7?",
    options: ["4", "−7", "−4", "7"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "Find the distance between (0,0) and (3,4).",
    options: ["6", "5", "4", "7"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "Find the midpoint of (2,4) and (6,8).",
    options: ["(2,6)", "(4,6)", "(3,4)", "(8,12)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the gradient of a horizontal line?",
    options: ["1", "Undefined", "−1", "0"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the gradient of a vertical line?",
    options: ["−1", "Undefined", "0", "1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "The slopes of two perpendicular non-vertical lines satisfy what relation?",
    options: ["m₁=m₂", "m₁+m₂=−1", "m₁m₂=−1", "m₁m₂=1"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the equation of a line through (0,2) with gradient 3?",
    options: ["y=3x−2", "y=3x+2", "y=2x+3", "y=x+2"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the radius of xÂ²+yÂ²=25?",
    options: ["√25/2", "25", "10", "5"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the centre of xÂ²+yÂ²=25?",
    options: ["(5,5)", "(0,25)", "(0,0)", "(25,0)"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the equation of a circle with centre (2,3) and radius 4?",
    options: ["(x−2)+(y−3)=16", "(x+2)Â²+(y+3)Â²=4", "(x−2)Â²+(y−3)Â²=16", "xÂ²+yÂ²=4"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the gradient between (1,2) and (3,6)?",
    options: ["2", "4", "3", "1"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the x-intercept of y=2x−6?",
    options: ["−3", "3", "2", "6"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "If two lines have equal gradients, they are either identical or what?",
    options: ["Perpendicular", "Intersecting at right angles", "Curved", "Parallel"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is the slope-intercept form of a line?",
    options: ["y=m/c+x", "axÂ²+bx+c=0", "x=my+c", "y=mx+c"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Analytic Geometry"
  ),
  Question(
    questionText: "What is sin 30Â°?",
    options: ["√3/2", "1", "1/2", "0"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is cos 60Â°?",
    options: ["0", "1/2", "√3/2", "1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is tan 45Â°?",
    options: ["0", "√3", "1", "1/2"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is sin 90Â°?",
    options: ["−1", "1/2", "0", "1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is cos 0Â°?",
    options: ["1/2", "−1", "1", "0"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is tan 0Â°?",
    options: ["−1", "0", "Undefined", "1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the period of sin x in degrees?",
    options: ["360Â°", "720Â°", "90Â°", "180Â°"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the period of tan x in degrees?",
    options: ["360Â°", "180Â°", "90Â°", "45Â°"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Convert 180Â° to radians.",
    options: ["Ï€/2", "Ï€/4", "Ï€", "2Ï€"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Convert 90Â° to radians.",
    options: ["2Ï€", "Ï€", "Ï€/2", "Ï€/4"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Convert Ï€/3 radians to degrees.",
    options: ["90Â°", "120Â°", "60Â°", "30Â°"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What identity is always true?",
    options: ["sinÂ²x−cosÂ²x=1", "sinÂ²x+cosÂ²x=1", "sin x+cos x=1", "tanÂ²x+cosÂ²x=1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is tan x in terms of sine and cosine?",
    options: ["1/(sin x cos x)", "sin xÂ·cos x", "sin x/cos x", "cos x/sin x"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the arc length formula when Î¸ is in radians?",
    options: ["s=rÎ¸", "s=2r+Î¸", "s=r/Î¸", "s=Ï€rÂ²Î¸"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "What is the area of a sector with angle Î¸ in radians?",
    options: ["2rÎ¸", "Ï€rÂ²", "rÎ¸", "1/2 rÂ²Î¸"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Trigonometry and Circular Measure"
  ),
  Question(
    questionText: "Differentiate xÂ².",
    options: ["2x", "x", "xÂ²", "2"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate 5x.",
    options: ["5x", "x", "0", "5"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate a constant 7.",
    options: ["0", "−7", "1", "7"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate xÂ³.",
    options: ["3x", "xÂ²", "x⁴", "3xÂ²"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate x⁵.",
    options: ["5x⁴", "x⁴", "x⁶", "5x"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of sin x?",
    options: ["−sin x", "cos x", "tan x", "−cos x"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of cos x?",
    options: ["sin x", "−sin x", "cos x", "tan x"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of e^x?",
    options: ["ln x", "xe^(x−1)", "e^x", "1"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What does dy/dx represent?",
    options: ["The integral of y", "The inverse of y", "The value of y", "The derivative of y with respect to x"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "At a stationary point, what is usually true?",
    options: ["x=0", "dy/dx=0", "y=0", "dÂ²y/dxÂ²=0 always"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What does a positive derivative indicate on an interval?",
    options: ["The function is increasing", "The function is decreasing", "The function is undefined", "The function is constant"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the derivative of 1/x?",
    options: ["x", "1/xÂ²", "−xÂ²", "−1/xÂ²"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "Differentiate 3xÂ²+4x.",
    options: ["6x+4", "3x+4", "xÂ²+4", "6x"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the product rule used for?",
    options: ["Differentiating a product of functions", "A sum of constants", "A quotient only", "A constant only"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "What is the chain rule used for?",
    options: ["Finding sets", "Solving matrices", "Differentiating composite functions", "Adding fractions"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus I"
  ),
  Question(
    questionText: "∫x dx = ?",
    options: ["x+C", "xÂ²/2 + C", "2x+C", "xÂ²+C"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫1 dx = ?",
    options: ["xÂ²+C", "x+C", "1+C", "0"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫xÂ² dx = ?",
    options: ["xÂ³+C", "xÂ³/3 + C", "2x+C", "xÂ²/2+C"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫e^x dx = ?",
    options: ["e^x+C", "xe^x+C", "ln x+C", "1/e^x+C"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫cos x dx = ?",
    options: ["sin x+C", "cos x+C", "−sin x+C", "tan x+C"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫sin x dx = ?",
    options: ["−cos x+C", "tan x+C", "sin x+C", "cos x+C"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What does C represent in an indefinite integral?",
    options: ["The upper limit", "A constant of integration", "The derivative", "A variable"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is the area under a curve between a and b found using?",
    options: ["A definite integral", "Only differentiation", "A set union", "A determinant"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫2x dx = ?",
    options: ["x+C", "2xÂ²+C", "xÂ²/2+C", "xÂ²+C"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "∫3 dx = ?",
    options: ["0", "x/3+C", "3x+C", "3+C"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "If F'(x)=f(x), what is F called?",
    options: ["A factor of f", "A root of f", "A limit only", "An antiderivative of f"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is the power rule for ∫x^n dx, n≠−1?",
    options: ["nx^(n−1)+C", "x^(n+1)/(n+1)+C", "x^n/n+C", "(n+1)x^n+C"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is ∫1/x dx?",
    options: ["x+C", "ln|x|+C", "1/xÂ²+C", "e^x+C"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What theorem connects differentiation and integration?",
    options: ["Fundamental Theorem of Calculus", "Binomial Theorem", "Factor Theorem", "Remainder Theorem"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "A definite integral can represent what geometrically?",
    options: ["Only volume", "Only slope", "Signed area", "Only perimeter"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus I"
  ),
  Question(
    questionText: "What is the mean of 2,4,6,8?",
    options: ["6", "20", "4", "5"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the median of 1,3,5,7,9?",
    options: ["5", "7", "4", "3"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the mode of 2,2,3,4?",
    options: ["3", "No mode", "4", "2"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the range of 4,9,12,15?",
    options: ["15", "19", "9", "11"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "Which measure is most affected by extreme values?",
    options: ["Mean", "Mode", "Median", "Quartile position"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the probability of an impossible event?",
    options: ["0", "1", "−1", "1/2"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the probability of a certain event?",
    options: ["−1", "0", "1", "1/2"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the complement rule?",
    options: ["P(Aá¶œ)=P(A)", "P(Aá¶œ)=1−P(A)", "P(Aá¶œ)=P(A)+1", "P(Aá¶œ)=P(A)/2"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is a population in statistics?",
    options: ["The entire group under study", "A single observation", "A graph", "Only the sample mean"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is a sample?",
    options: ["A subset of a population", "A parameter only", "A frequency table", "The whole population"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the variance related to?",
    options: ["Sample size only", "Only location", "Only category names", "Spread of data"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What does standard deviation measure?",
    options: ["Typical spread around the mean", "The median only", "The number of observations only", "The maximum value only"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What is the interquartile range?",
    options: ["Q1+Q3", "Q3−Q1", "Q3/Q1", "Q2−Q1"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "Which graph is suitable for continuous grouped data?",
    options: ["Bar chart with gaps only", "Pictogram only", "Histogram", "Pie chart only"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "What does a scatter diagram help investigate?",
    options: ["A single median", "Relationship between two variables", "Set complements", "Polynomial division"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Statistics I"
  ),
  Question(
    questionText: "A fair coin is tossed once. Probability of heads?",
    options: ["1/4", "0", "1/2", "1"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "A fair die is rolled. Probability of a 6?",
    options: ["1/6", "1/3", "1/2", "1/5"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "A fair die is rolled. Probability of an even number?",
    options: ["1/6", "1/3", "1/2", "2/3"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "If P(A)=0.3, what is P(Aá¶œ)?",
    options: ["1.3", "0.7", "0.3", "0"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "If A and B are mutually exclusive, what is P(A∩B)?",
    options: ["P(A)+P(B)", "0", "1", "P(A)P(B)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "For independent events, P(A∩B)=?",
    options: ["P(A)P(B)", "P(A)/P(B)", "P(A)+P(B)", "P(A)−P(B)"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is conditional probability P(A|B)?",
    options: ["P(A)+P(B)", "P(A∩B)/P(B)", "P(A)P(B)", "P(B)/P(A)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "How many outcomes are possible when two fair coins are tossed?",
    options: ["3", "2", "4", "6"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is the probability of getting two heads in two fair coin tosses?",
    options: ["1/3", "1/4", "1/2", "3/4"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is the sample space for a single die?",
    options: ["{1,2,3,4,5,6}", "{2,4,6,8}", "{0,1,2}", "{H,T}"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is the addition rule for mutually exclusive A and B?",
    options: ["P(A∪B)=P(A)−P(B)", "P(A∪B)=P(A)+P(B)", "P(A∪B)=0", "P(A∪B)=P(A)P(B)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "If P(A)=0.4 and P(B)=0.5 and A,B are independent, P(A∩B)=?",
    options: ["0.1", "0.45", "0.9", "0.2"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is a random variable?",
    options: ["A set only", "A constant", "A fixed equation", "A variable whose value is determined by chance"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "Which distribution is associated with repeated independent Bernoulli trials?",
    options: ["Uniform only", "Binomial distribution", "Poisson only", "Normal only"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is the sum of probabilities of all outcomes in a sample space?",
    options: ["1/2", "2", "0", "1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Probability I"
  ),
  Question(
    questionText: "What is 5!?",
    options: ["720", "60", "120", "24"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "How many ways can 3 distinct books be arranged?",
    options: ["6", "12", "3", "9"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What does nPr count?",
    options: ["Ordered selections", "Only subsets of size 1", "Unordered selections", "Only repetitions"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What does nCr count?",
    options: ["Only arrangements", "Only permutations with repetition", "Ordered selections", "Unordered selections"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is 5C2?",
    options: ["5", "15", "20", "10"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is 5P2?",
    options: ["10", "25", "15", "20"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is 0!?",
    options: ["0", "Undefined", "−1", "1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "How many ways can 4 people stand in a line?",
    options: ["16", "8", "12", "24"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is the combinations formula?",
    options: ["r!/(n−r)!", "n!/(n+r)!", "n!/[r!(n−r)!]", "n!/r!"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "When does order matter?",
    options: ["In combinations", "Only in sets", "Never", "In permutations"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Permutations and Combinations"
  ),
  Question(
    questionText: "What is the coefficient of x in (1+x)^3?",
    options: ["3", "1", "2", "6"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is 4C2?",
    options: ["4", "12", "6", "8"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "How many terms are in (a+b)^5?",
    options: ["10", "6", "4", "5"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "Which triangle gives binomial coefficients?",
    options: ["Fibonacci triangle", "Sierpinski only", "Pythagorean triangle", "Pascal's triangle"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is the general term in (a+b)^n?",
    options: ["nPr a^r", "nCr a^(n−r)b^r", "a+b+n", "n(a+b)"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is the coefficient of xÂ² in (1+x)^4?",
    options: ["4", "12", "8", "6"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is the constant term of (x+2)^3?",
    options: ["4", "2", "6", "8"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "The binomial series for rational powers generally requires what condition?",
    options: ["|x|>1", "x<−1", "x=1 only", "|x|<1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is (1+x)^2?",
    options: ["1+2x+xÂ²", "1+xÂ²", "1+3x+xÂ²", "1+x+xÂ²"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What identity relates adjacent binomial coefficients?",
    options: ["nCr=nr", "nCr=nPr", "nCr + nC(r−1) = (n+1)Cr", "nCr+nPr=1"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Binomial Expansions"
  ),
  Question(
    questionText: "What is iÂ²?",
    options: ["−i", "i", "1", "−1"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the real part of 3+4i?",
    options: ["i", "−3", "4", "3"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the imaginary part of 3+4i?",
    options: ["3", "4", "−4", "0"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the conjugate of 5−2i?",
    options: ["5−2i", "−5+2i", "5+2i", "−5−2i"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is |3+4i|?",
    options: ["5", "1", "7", "25"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is (2+i)+(3+2i)?",
    options: ["1+3i", "5+3i", "5+i", "6+2i"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is (2+i)(3−i)?",
    options: ["7−i", "6−i", "5+3i", "7+i"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "In an Argand diagram, what does the horizontal axis represent?",
    options: ["Real part", "Modulus", "Argument only", "Imaginary part"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the modulus of a+bi?",
    options: ["√(a+b)", "a+b", "√(aÂ²+bÂ²)", "aÂ²+bÂ²"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "If two complex numbers are equal, what must match?",
    options: ["Only real parts", "Only moduli", "Their real and imaginary parts", "Only arguments"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Further Complex Numbers"
  ),
  Question(
    questionText: "What is the determinant of [[a,b],[c,d]]?",
    options: ["ad−bc", "ac−bd", "ad+bc", "ab−cd"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the identity matrix of order 2?",
    options: ["[[1,0],[0,1]]", "[[0,0],[0,0]]", "[[0,1],[1,0]]", "[[1,1],[0,1]]"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is (1,2)+(3,4)?",
    options: ["(3,6)", "(2,2)", "(4,8)", "(4,6)"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is 2(3,−1)?",
    options: ["(6,−1)", "(5,1)", "(3,−2)", "(6,−2)"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the magnitude of vector (3,4)?",
    options: ["7", "5", "1", "12"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "Two vectors are perpendicular when their dot product is what?",
    options: ["0", "1", "−1", "Their magnitudes"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the order of a matrix with 3 rows and 2 columns?",
    options: ["2Ã—3", "3+2", "3Ã—2", "6Ã—1"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "When does a square matrix have an inverse?",
    options: ["Only if entries are positive", "When determinant is zero", "When its determinant is non-zero", "Always"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What does a position vector describe?",
    options: ["A point relative to the origin", "A determinant", "A probability", "Only a scalar"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the zero vector?",
    options: ["(0,0) in 2D", "(1,1)", "(0,1)", "(−1,−1)"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Vectors and Matrices"
  ),
  Question(
    questionText: "What is the second derivative of xÂ³?",
    options: ["6x", "3xÂ²", "6", "x"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "If s(t) is displacement, what does s''(t) represent?",
    options: ["Acceleration", "Velocity", "Jerk only", "Displacement"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is d/dx[ln x]?",
    options: ["1/x", "e^x", "x", "ln x"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is d/dx[e^(2x)]?",
    options: ["e^x", "2x e^(2x)", "2e^(2x)", "e^(2x)"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is d/dx[sin(3x)]?",
    options: ["cos(3x)", "3sin(3x)", "3cos(3x)", "−3sin(3x)"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is the quotient rule used for?",
    options: ["Finding a determinant", "Solving a set", "Differentiating a quotient", "Integrating a sum"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "At a local maximum, what is the first derivative often equal to?",
    options: ["0", "1", "Infinity", "−1"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "A second derivative greater than zero at a stationary point indicates what?",
    options: ["A point of inflection always", "A local maximum", "No information", "A local minimum"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is implicit differentiation used for?",
    options: ["Only matrices", "Relations where y is not isolated", "Only sequences", "Only constants"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "What is related rates about?",
    options: ["Only integration", "Only sets", "Rates of change of related quantities", "Only probability"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Differential Calculus II"
  ),
  Question(
    questionText: "Which method is useful for integrating a product such as x e^x?",
    options: ["Factor theorem", "Remainder theorem", "Integration by parts", "Completing the square only"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "In integration by parts, ∫u dv = ?",
    options: ["uv+∫v du", "uv−∫v du", "v/u", "u/v"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is ∫secÂ²x dx?",
    options: ["sec x+C", "−tan x+C", "tan x+C", "sin x+C"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is ∫1/(1+xÂ²) dx?",
    options: ["arctan x+C", "1/x+C", "ln(1+xÂ²)+C", "tan x+C"],
    correctIndex: 0,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is substitution in integration mainly used for?",
    options: ["Sorting data", "Simplifying a composite integrand", "Finding a median", "Finding a determinant"],
    correctIndex: 1,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is an improper integral?",
    options: ["An integral equal to zero", "A definite integral only", "An integral of a polynomial", "An integral with an infinite limit or unbounded integrand"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What can a double integral be used to find?",
    options: ["Only roots", "Only slope", "Only permutations", "Volume or area in suitable contexts"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What does ∫_a^b f(x)dx represent?",
    options: ["Only maximum value", "Only derivative", "Net signed area from a to b", "Only perimeter"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "What is ∫2/(x) dx?",
    options: ["ln|2x|+C", "xÂ²+C", "2ln|x|+C", "2/x+C"],
    correctIndex: 2,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "Which technique is often used for rational functions after decomposition?",
    options: ["Pascal's triangle", "Matrix inversion", "Induction", "Partial fractions"],
    correctIndex: 3,
    category: "Mathematics",
    // syllabusTopic: "Integral Calculus II"
  ),
  Question(
    questionText: "Which component performs arithmetic and logical operations?",
    options: ["ALU", "SSD", "NIC", "RAM"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "Which memory is volatile?",
    options: ["SSD", "RAM", "ROM", "Flash ROM"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What does CPU stand for?",
    options: ["Central Program Utility", "Central Processing Unit", "Computer Primary Unit", "Control Processing User"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "Which storage device normally has no moving parts?",
    options: ["Magnetic tape", "Floppy disk", "HDD", "SSD"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is an input device?",
    options: ["A device used to enter data", "A device that only stores data", "A network protocol", "A device that only displays data"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is the main role of RAM?",
    options: ["Temporarily hold data and programs in use", "Print documents", "Permanent archival storage", "Provide internet access"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "Which is an example of system software?",
    options: ["Operating system", "Web page", "Presentation", "Spreadsheet"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What does ROM generally retain when power is removed?",
    options: ["Only RAM data", "Nothing", "Only browser history", "Its stored contents"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is a register?",
    options: ["A small, fast storage location inside the CPU", "A database table", "A web page", "A network cable"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "RISC and CISC are types of what?",
    options: ["File systems", "Database models", "Processor instruction-set architectures", "Network cables"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Fundamentals of Computing"
  ),
  Question(
    questionText: "What is decomposition?",
    options: ["Combining all problems", "Encrypting files", "Breaking a complex problem into smaller parts", "Deleting data"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is pattern recognition?",
    options: ["Deleting duplicates only", "Identifying similarities or regularities", "Random guessing", "Formatting text"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is abstraction?",
    options: ["Adding every detail", "Writing machine code only", "Focusing on essential details while hiding unnecessary detail", "Deleting the problem"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "Which is a computational thinking technique?",
    options: ["Typing speed", "Decomposition", "File compression only", "Screen brightness"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "Why is logical reasoning useful in computing?",
    options: ["It increases RAM", "It replaces testing", "It changes hardware", "It supports systematic problem solving"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "A flowchart is mainly used to represent what?",
    options: ["A keyboard layout", "An algorithm or process", "A database file", "A computer virus"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is generalisation in problem solving?",
    options: ["Removing all patterns", "Applying a solution pattern to similar problems", "Changing hardware", "Using one example only"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "Which activity best demonstrates decomposition?",
    options: ["Printing a page", "Changing wallpaper", "Buying a monitor", "Dividing a school system into enrolment, fees and reporting modules"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is an algorithm?",
    options: ["A computer brand", "A storage device", "A finite sequence of steps for solving a problem", "A network cable"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What is a test case?",
    options: ["A set of inputs and expected results used to test a solution", "A power supply", "A database server", "A compiler"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Computational Thinking"
  ),
  Question(
    questionText: "What does Big O notation describe?",
    options: ["File type", "Screen size", "Asymptotic growth of resource use", "Programming language age"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "Which complexity is constant time?",
    options: ["O(1)", "O(nÂ²)", "O(n)", "O(log n)"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "Which is generally faster for large n: O(n) or O(nÂ²)?",
    options: ["They are always equal", "Neither", "O(nÂ²)", "O(n)"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "Binary search requires what?",
    options: ["A graph only", "A database server", "A sorted collection", "An unsorted collection only"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is the typical time complexity of binary search?",
    options: ["O(1) always", "O(nÂ²)", "O(log n)", "O(n) always"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What does sorting do?",
    options: ["Deletes data", "Compresses images", "Encrypts data", "Arranges data according to an order"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "Which algorithm repeatedly selects the smallest remaining item?",
    options: ["Selection sort", "Breadth-first search", "Binary search", "Hashing"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is algorithm efficiency concerned with?",
    options: ["Time and space resources", "Keyboard colour", "Monitor size", "Brand names"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is a base case in recursion?",
    options: ["A network packet", "A variable declaration", "A database row", "A condition that stops further recursive calls"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What can happen if recursion has no valid stopping condition?",
    options: ["It becomes a database", "It always sorts faster", "It may continue until resources are exhausted", "It encrypts automatically"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Algorithms"
  ),
  Question(
    questionText: "What is the main role of an operating system?",
    options: ["Replace the CPU", "Manage hardware and provide services to programs", "Create passwords only", "Design websites"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "Which is an operating system?",
    options: ["Linux", "HTML", "SQL", "Python"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a process?",
    options: ["A saved image", "A network cable", "A program in execution", "A database column"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is multitasking?",
    options: ["Using one program only", "Deleting processes", "Turning off memory", "Running or managing multiple tasks apparently concurrently"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is virtual memory?",
    options: ["A type of keyboard", "A network protocol", "Using secondary storage to extend apparent main memory", "A CPU register"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a file system?",
    options: ["A router", "A method for organising and storing files", "A monitor", "A programming language"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a device driver?",
    options: ["Software that helps the OS communicate with hardware", "A spreadsheet", "A database", "A firewall rule"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is scheduling in an OS?",
    options: ["Choosing a wallpaper", "Selecting which process gets CPU time", "Encrypting a disk", "Formatting a web page"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a deadlock?",
    options: ["A fast boot", "A situation where processes wait indefinitely for resources", "A successful login", "A network upgrade"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a semaphore used for?",
    options: ["Synchronising access to shared resources", "Displaying graphics", "Compressing files", "Editing images"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "Which keyword defines a function in Python?",
    options: ["define", "func", "def", "function"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which Python type stores whole numbers?",
    options: ["int", "float", "list", "str"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which type stores text?",
    options: ["bool", "str", "complex", "int"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which symbol starts a Python comment?",
    options: ["#", "//", "/*", "<!--"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "What does len([1,2,3]) return?",
    options: ["1", "4", "2", "3"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which Python collection is ordered and mutable?",
    options: ["set", "None", "list", "tuple"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which collection stores key-value pairs?",
    options: ["list", "string", "tuple", "dictionary"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "What does a for loop commonly do?",
    options: ["Only import modules", "Only define classes", "Only handle errors", "Iterate over items or a sequence"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which keyword handles an exception?",
    options: ["handle", "error", "except", "catch"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "Which library is commonly used for numerical arrays?",
    options: ["Django", "Selenium", "Flask", "NumPy"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Python Programming"
  ),
  Question(
    questionText: "What is artificial intelligence?",
    options: ["A cable standard", "A file format", "The study and development of systems performing tasks associated with intelligence", "A storage device"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is machine learning?",
    options: ["Designing keyboards", "Learning patterns from data to make predictions or decisions", "Formatting disks", "Manually wiring a CPU"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is supervised learning?",
    options: ["Learning with no data", "Only encryption", "Learning from labelled examples", "Only clustering"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is unsupervised learning?",
    options: ["Learning from labelled targets", "Only rule-based programming", "Learning patterns from unlabelled data", "Only regression"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is classification?",
    options: ["Sorting files by size only", "Encrypting text", "Creating a database", "Assigning inputs to categories"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is regression in machine learning?",
    options: ["Building hardware", "Predicting only classes", "Predicting a numerical value", "Deleting outliers"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is a feature?",
    options: ["A CPU core", "A password", "A file extension", "An input variable used by a model"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is training data?",
    options: ["A compiler", "Only test results", "A network cable", "Data used to fit a machine-learning model"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is overfitting?",
    options: ["When RAM is full", "When a network is disconnected", "When a file is too large", "When a model fits training data too closely and generalises poorly"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "What is a neural network inspired by?",
    options: ["Interconnected processing units loosely inspired by biological neurons", "Routers only", "Hard drives", "HTML tags"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Artificial Intelligence"
  ),
  Question(
    questionText: "Which data structure follows LIFO?",
    options: ["Tree", "Graph", "Queue", "Stack"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "Which data structure follows FIFO?",
    options: ["Heap", "Stack", "Tree", "Queue"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a linked list made of?",
    options: ["Only arrays", "Nodes connected by links/references", "Only tables", "Only files"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a tree structure?",
    options: ["A CPU register", "A network cable", "A flat text file", "A hierarchical data structure"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a graph made of?",
    options: ["Rows and columns only", "Vertices and edges", "Only nodes without connections", "Only arrays"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a binary tree?",
    options: ["A tree where each node has at most two children", "A graph with no edges", "A list of two items", "A queue"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a heap commonly used for?",
    options: ["Image editing", "Web styling", "HTML parsing only", "Priority queues"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is hashing used for?",
    options: ["Creating pixels", "Compiling Java only", "Mapping keys to positions for fast lookup", "Displaying video"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a hash collision?",
    options: ["When multiple keys map to the same hash position", "A CPU crash", "A syntax error", "A network outage"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "Which structure is often best for representing hierarchical folders?",
    options: ["Tree", "Queue", "Stack", "Simple scalar"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a database?",
    options: ["An organised collection of data", "A CPU", "A monitor", "A network cable"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What does SQL stand for?",
    options: ["Simple Question Language", "Structured Queue Logic", "System Query Link", "Structured Query Language"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "Which SQL command retrieves data?",
    options: ["SELECT", "GETROW", "READONLY", "PUSH"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "Which SQL command adds rows?",
    options: ["INSERT", "PUSH", "APPENDTABLE", "ADDROWONLY"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is a primary key?",
    options: ["A field that uniquely identifies a row", "A password only", "A duplicate field", "A table name"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is a foreign key?",
    options: ["A filename", "A password", "A CPU key", "A field referencing a key in another table"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is normalization used for?",
    options: ["Reducing redundancy and improving data organisation", "Increasing duplicate data", "Sorting pixels", "Encrypting a screen"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "Which database type stores data in tables with relationships?",
    options: ["File compressor", "Only NoSQL", "Relational database", "Image database only"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is an index used for?",
    options: ["Deleting rows", "Encrypting columns", "Creating users only", "Speeding up data retrieval"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is NoSQL?",
    options: ["A Python loop", "A network protocol", "A type of monitor", "A broad family of non-relational database approaches"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What does HTML provide?",
    options: ["Only encryption", "Only server hardware", "Structure/content of web pages", "Only database storage"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What does CSS primarily control?",
    options: ["Database queries", "Presentation and styling", "File permissions", "CPU scheduling"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What does JavaScript commonly add to web pages?",
    options: ["Interactivity and behaviour", "Power supply", "RAM", "Hard-drive sectors"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "Which HTML element creates a hyperlink?",
    options: ["<table>", "<img>", "<p>", "<a>"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "Which CSS property changes text colour?",
    options: ["font-file", "paint", "color", "text-style-only"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is responsive web design?",
    options: ["Design that adapts to different screen sizes/devices", "A network topology", "A database type", "A faster CPU"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is HTTP?",
    options: ["A programming IDE", "A CPU instruction", "A protocol used for web communication", "A database language"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is a web framework?",
    options: ["A storage device", "A monitor", "A software framework that supports web application development", "A keyboard"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is client-side code?",
    options: ["Only server hardware", "Code executed in the user's browser", "Only router firmware", "Only database code"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is server-side code?",
    options: ["Code executed only by the monitor", "Keyboard firmware", "Code executed on the server", "HTML tags only"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is data cleaning?",
    options: ["Finding and correcting or handling inaccurate/incomplete data", "Deleting every record", "Printing charts", "Encrypting data"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is data visualisation?",
    options: ["Encrypting files", "Representing data graphically", "Deleting data", "Writing machine code"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "Which Python library is commonly used for tabular data?",
    options: ["Flask", "Tkinter", "Pandas", "Django"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "Which library is commonly used for plotting in Python?",
    options: ["NumPy only", "Django", "SQLite", "Matplotlib"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is a dataset?",
    options: ["A CPU register", "A CSS rule", "A network cable", "A collection of related data"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is an outlier?",
    options: ["An observation unusually distant from others", "The median always", "The mean", "A database key"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is data preprocessing?",
    options: ["Building a monitor", "Printing reports only", "Preparing data before analysis/model training", "Replacing the OS"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is a histogram useful for?",
    options: ["Showing the distribution of numerical data", "Only relationships between two variables", "Only source code", "Only website structure"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is correlation?",
    options: ["Proof of causation", "A database key", "A programming loop", "A measure of association between variables"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is feature engineering?",
    options: ["Encrypting a database", "Creating or transforming input variables for modelling", "Designing a keyboard", "Replacing a CPU"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is phishing?",
    options: ["A graphics format", "A database model", "A sorting algorithm", "A deceptive attempt to obtain sensitive information"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is malware?",
    options: ["Malicious software", "A database table", "A network cable", "A legal document"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is ransomware?",
    options: ["A backup system", "Malware that typically blocks access or encrypts data for extortion", "A firewall", "A password manager"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is authentication?",
    options: ["Deleting accounts", "Encrypting only backups", "Granting every user access", "Verifying an identity"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is authorisation?",
    options: ["Creating a virus", "Formatting disks", "Checking identity only", "Determining what an authenticated user is allowed to do"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is encryption?",
    options: ["Deleting data", "Sorting records", "Transforming data so it is unreadable without appropriate decryption", "Compressing only"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is a firewall?",
    options: ["A spreadsheet", "A system that filters network traffic according to rules", "A CPU", "A compiler"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is multi-factor authentication?",
    options: ["Using no password", "Using one password twice", "Using only a username", "Using two or more authentication factors"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is a vulnerability?",
    options: ["A user manual", "A database row", "A weakness that can be exploited", "A backup"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is the CIA triad?",
    options: ["CPU, Interface and Authentication", "Confidentiality, Integrity and Availability", "Control, Internet and Access", "Code, Input and Algorithms"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is a LAN?",
    options: ["Local Application Name", "Long Area Number", "Large Access Node", "A Local Area Network"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What device forwards packets between networks?",
    options: ["Keyboard", "Printer", "Router", "Switch only"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What device commonly connects devices within a LAN?",
    options: ["Switch", "CPU", "Monitor", "Router only"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What does IP address identify?",
    options: ["A file type", "A database table", "A programming language", "A network interface/address location"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is DNS used for?",
    options: ["Scheduling processes", "Encrypting disks", "Resolving domain names to IP addresses", "Formatting text"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is the OSI model?",
    options: ["A file system", "A programming language", "A database model", "A conceptual model with seven networking layers"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "Which protocol is commonly used for secure web browsing?",
    options: ["HTTPS", "FTP only", "HTTP only", "SMTP only"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is bandwidth?",
    options: ["A CPU register", "A password", "The capacity/rate of data transmission", "A database key"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is a MAC address?",
    options: ["A programming variable", "A database index", "A web domain", "A hardware/network interface address"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is a VPN?",
    options: ["A virtual private network", "A video format", "A database table", "A CPU architecture"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Networking"
  ),
  Question(
    questionText: "What is HCI?",
    options: ["Database indexing", "Network routing", "Only hardware repair", "The study/design of interaction between people and computers"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is usability?",
    options: ["How effectively and satisfactorily users can use a system", "File size only", "Network range only", "CPU speed only"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is user-centred design?",
    options: ["Database-only design", "Hardware-only design", "Design without users", "Design focused on users' needs and context"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is accessibility?",
    options: ["Using only text", "Increasing screen brightness", "Designing systems usable by people with diverse abilities", "Removing all buttons"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is a prototype?",
    options: ["A compiler", "A network cable", "An early model used to explore and test a design", "A final database"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is usability testing?",
    options: ["Observing users performing tasks to identify usability issues", "Checking file size", "Testing a router cable", "Testing CPU temperature only"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "Why are consistent interfaces useful?",
    options: ["They prevent testing", "They remove accessibility", "They reduce the learning burden for users", "They increase memory usage"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is feedback in an interface?",
    options: ["A network address", "Information showing the result of a user's action", "A CPU instruction", "A database backup"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What is an affordance?",
    options: ["A protocol", "A clue about how an object/interface element can be used", "A password", "A file extension"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "Why is accessibility important?",
    options: ["It eliminates databases", "It makes all computers faster", "It removes security", "It helps more people use digital systems effectively"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Human-Computer Interaction"
  ),
  Question(
    questionText: "What does SDLC stand for?",
    options: ["Software Development Life Cycle", "System Data Logic Cycle", "Software Design Link Code", "System Development Language Control"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "Which model proceeds through defined sequential phases?",
    options: ["Waterfall", "Agile", "Prototype-only", "Scrum only"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is Agile development?",
    options: ["Hardware repair", "An iterative approach that adapts through frequent feedback", "Database encryption", "A fixed one-pass process"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is debugging?",
    options: ["Finding and fixing program errors", "Designing a logo", "Writing documentation only", "Backing up files"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is a requirement?",
    options: ["A compiler", "A needed capability or constraint of a system", "A network cable", "A keyboard"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is unit testing?",
    options: ["Testing the whole organisation", "Testing a small component in isolation", "Testing only a database server", "Testing only hardware"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is version control used for?",
    options: ["Tracking changes to files/code", "Replacing testing", "Increasing CPU speed", "Encrypting monitors"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is a software design pattern?",
    options: ["A file extension", "A random bug", "A network packet", "A reusable solution approach to a recurring design problem"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is technical documentation?",
    options: ["Only advertisements", "Only screenshots", "Documentation explaining technical aspects of a system", "Only user passwords"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "Why is risk analysis performed?",
    options: ["To remove requirements", "To identify and plan for potential project risks", "To increase bugs", "To avoid testing"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is a mobile application?",
    options: ["A network cable", "Software designed to run on mobile devices", "A desktop motherboard", "A database row"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is an app UI?",
    options: ["The user interface of an application", "A server rack", "A CPU", "A database engine"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is an activity/screen in a mobile app?",
    options: ["A network packet", "A compiler", "A user-facing application view or screen", "A database index"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is responsive layout important for?",
    options: ["Encrypting files", "Changing CPU architecture", "Increasing storage only", "Adapting UI to different screen sizes"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is an emulator?",
    options: ["A router", "A physical keyboard", "Software that imitates a target device/platform", "A database"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is app deployment?",
    options: ["Formatting a disk", "Making an application available for users to install/use", "Deleting an app", "Changing a password"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "Why is mobile app security important?",
    options: ["Mobile apps can handle sensitive user data", "Only games need security", "Phones have no data", "Security is never needed"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is a mobile permission?",
    options: ["Access granted to an app for a protected device capability/data", "A database key", "A CPU instruction", "A CSS property"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is cross-platform development?",
    options: ["Using one screen", "Developing one keyboard", "Writing only machine code", "Developing software for multiple platforms from shared code or tooling"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "Which is a mobile development framework listed in the syllabus?",
    options: ["HTML only", "Wireshark", "SQL", "Flutter"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is cryptography?",
    options: ["The study of techniques for securing information", "A UI design", "A sorting method", "A database table"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a hash function?",
    options: ["A monitor", "A function that maps data to a fixed-size digest", "A router", "A reversible password list"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a digital signature used for?",
    options: ["Authenticating origin/integrity of digital data", "Compressing video", "Formatting disks", "Increasing bandwidth"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is symmetric encryption?",
    options: ["Using no key", "Using only public keys", "Using the same secret key for encryption and decryption", "Using two unrelated keys"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is asymmetric encryption?",
    options: ["Using a public/private key pair", "Using one shared password only", "Using only hashes", "Using no keys"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a blockchain?",
    options: ["A single spreadsheet only", "A web browser", "A distributed ledger organised into linked blocks", "A CPU architecture"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a block commonly linked using?",
    options: ["A cryptographic hash", "A CSS rule", "A keyboard driver", "A printer cable"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is a smart contract?",
    options: ["A router", "A monitor", "A legal paper only", "Program logic deployed on a blockchain"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What property helps a cryptographic hash detect data changes?",
    options: ["No output", "Screen resolution", "Sensitivity to input changes", "Infinite storage"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "Why is a private key kept secret?",
    options: ["It is a username", "It is a public web page", "It can be used to perform private-key operations such as signing", "It is a file extension"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Blockchain and Cryptography"
  ),
  Question(
    questionText: "What is IoT?",
    options: ["A compiler", "A spreadsheet", "A network of connected physical devices that collect/exchange data", "Only desktop software"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What does a sensor do?",
    options: ["Performs only printing", "Compiles code", "Measures or detects a physical condition", "Stores web pages"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What does an actuator do?",
    options: ["Only measures temperature", "Produces a physical action in response to a control signal", "Only displays text", "Only stores data"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "Which is an IoT communication protocol?",
    options: ["HTML", "CSS", "MQTT", "SQL"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What is a smart home an example of?",
    options: ["A CPU architecture", "An IoT application", "A database normal form", "A compiler"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What is an edge device?",
    options: ["A keyboard key", "Only a cloud database", "A device near the source of data that can process or transmit it", "A spreadsheet"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "Why is IoT security important?",
    options: ["IoT has no data", "Connected devices can expose data and physical systems to attacks", "Only websites can be attacked", "Security is unnecessary"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What can a temperature sensor measure?",
    options: ["Temperature", "Network speed only", "File size only", "Password length"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What is an IoT gateway?",
    options: ["A monitor", "A compiler", "A device that can connect local IoT devices to other networks/services", "A database column"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "Which tool is listed for IoT flow-based programming?",
    options: ["Excel", "Node-RED", "Photoshop", "Word"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Internet of Things"
  ),
  Question(
    questionText: "What does a resistor primarily oppose?",
    options: ["Current flow", "Voltage generation", "Internet traffic", "Data storage"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What does a capacitor store?",
    options: ["Electrical charge/energy in an electric field", "Only magnetic data", "Only files", "Only passwords"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What does an inductor store energy in?",
    options: ["A database", "A keyboard", "A magnetic field", "A web page"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is a logic AND gate output when both inputs are 1?",
    options: ["2", "1", "Undefined", "0"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is a logic OR gate output when at least one input is 1?",
    options: ["−1", "1", "0", "Undefined"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is a NOT gate output for input 1?",
    options: ["2", "Undefined", "1", "0"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "Which law says NOT(A AND B)=NOT A OR NOT B?",
    options: ["De Morgan's law", "Newton's law", "Faraday's law", "Ohm's law"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is a voltage divider used for?",
    options: ["Routing packets", "Producing a fraction of an input voltage", "Sorting data", "Storing files"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What component can emit light when forward biased?",
    options: ["LED", "Capacitor", "Inductor", "Resistor"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "Which equation is Ohm's law?",
    options: ["V=I+R", "V=IRÂ²", "V=I/R", "V=IR"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Basic Electronics"
  ),
  Question(
    questionText: "What is cloud computing?",
    options: ["On-demand access to computing resources over a network", "Only local storage", "A keyboard technology", "A file format"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What does IaaS provide?",
    options: ["Only source code", "Infrastructure resources such as virtual machines and storage", "Only user training", "Only finished software"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What does PaaS provide?",
    options: ["Only physical cables", "Only passwords", "A platform for developing/deploying applications", "Only finished documents"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What does SaaS provide?",
    options: ["Only raw electricity", "Only CPUs", "Software delivered as a service", "Only routers"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is virtualisation?",
    options: ["Encrypting email only", "Sorting data", "Creating virtual versions of computing resources", "Printing files"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is a public cloud?",
    options: ["A CPU register", "Cloud infrastructure offered for use by the public/customers", "A local-only server", "A personal USB drive"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is a private cloud?",
    options: ["A keyboard", "Cloud infrastructure dedicated to an organisation/user group", "A public website", "A spreadsheet"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is scalability?",
    options: ["Encrypting passwords", "Removing users", "Formatting disks", "Ability to increase/decrease resources as needed"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "What is a container?",
    options: ["A database row", "A monitor", "A lightweight isolated environment for packaging/running software", "A physical hard drive"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "Which containerisation tool is listed in the syllabus?",
    options: ["LibreOffice", "GIMP", "Wireshark", "Docker"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Cloud Computing"
  ),
  Question(
    questionText: "Which keyword declares a Java class?",
    options: ["struct", "object", "class", "define"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which Java type stores whole numbers such as 10?",
    options: ["int", "char", "double", "boolean"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which Java type stores true/false?",
    options: ["bit", "bool", "logical", "boolean"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which keyword creates a new object?",
    options: ["create", "object", "make", "new"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is inheritance?",
    options: ["A class acquiring characteristics/behaviour from another class", "Encrypting an object", "Sorting methods", "Deleting a class"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is encapsulation?",
    options: ["Opening every field", "Repeating code", "Deleting variables", "Bundling data and methods while controlling access"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is polymorphism?",
    options: ["One interface/reference supporting different underlying forms", "Only private methods", "No inheritance", "One variable only"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which keyword refers to the current object?",
    options: ["object", "this", "current", "self only"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which keyword is used to inherit from a class?",
    options: ["inherits", "superclass", "extends", "uses"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "Which block handles an exception in Java?",
    options: ["handle", "catch", "except", "error"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Java Programming"
  ),
  Question(
    questionText: "What is a subnet mask used for?",
    options: ["Identifying the network and host portions of an IP address", "Naming websites", "Encrypting traffic", "Storing passwords"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is NAT used for?",
    options: ["Creating HTML", "Managing databases", "Sorting packets", "Translating between address spaces, commonly private and public IPs"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a wireless LAN?",
    options: ["A wired-only LAN", "A CPU", "A LAN using wireless communication", "A database"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is WPA2/WPA3 associated with?",
    options: ["Web styling", "CPU scheduling", "Wi-Fi security", "Database indexing"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a packet?",
    options: ["A formatted unit of data transmitted over a network", "A database table", "A compiler", "A monitor"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is latency?",
    options: ["Delay in data transmission", "Screen resolution", "Password strength", "Storage capacity"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is routing?",
    options: ["Formatting disks", "Choosing paths for packets across networks", "Creating CSS", "Editing images"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a default gateway?",
    options: ["A web tag", "A CPU register", "A router/interface used to reach other networks", "A database key"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a network topology?",
    options: ["A file format", "A database query", "A programming language", "The arrangement of network devices and connections"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "Why use VLANs?",
    options: ["To increase monitor size", "To replace CPUs", "To create passwords", "To logically segment a network"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is database transaction atomicity?",
    options: ["A transaction is treated as an all-or-nothing unit", "Only reads are allowed", "Every query is public", "Data is always duplicated"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What does ACID stand for?",
    options: ["Array, Code, Index, Disk", "Atomicity, Consistency, Isolation, Durability", "Access, Control, Input, Data", "Authentication, Cloud, Internet, Design"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is a NoSQL document database?",
    options: ["A database that stores records as document-like structures", "A CPU cache", "A web protocol", "A relational-only table"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is database access control?",
    options: ["Deleting all users", "Increasing screen brightness", "Sorting rows", "Restricting who can perform which database operations"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is SQL injection?",
    options: ["A UI pattern", "A sorting method", "An attack that manipulates SQL through unsafe input", "A backup technique"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is salting a password hash?",
    options: ["Adding random data before hashing to make attacks harder", "Removing the password", "Encrypting a monitor", "Using a username as a key"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is least privilege?",
    options: ["Removing authentication", "Giving users/processes only the permissions they need", "Giving everyone admin access", "Sharing all passwords"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is a backup?",
    options: ["A separate copy used to restore data", "A live CPU", "A network packet", "A CSS property"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is database optimisation?",
    options: ["Improving performance/resource use", "Adding unnecessary duplication", "Removing all constraints", "Deleting indexes always"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is an audit log?",
    options: ["A keyboard", "A compiler", "A monitor", "A record of relevant actions/events for review"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Advanced Database and Security"
  ),
  Question(
    questionText: "What is algorithmic bias?",
    options: ["A database key", "A network cable", "A faster algorithm", "Systematic unfairness or skew in an algorithm/model"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Why is privacy important in AI systems?",
    options: ["Privacy is only for hardware", "Models may process personal or sensitive data", "AI never uses data", "Privacy reduces RAM"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is explainability in AI?",
    options: ["Removing all features", "Encrypting every file", "Making models larger", "Ability to provide understandable reasons for model outputs"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is model evaluation?",
    options: ["Measuring how well a model performs using suitable metrics/data", "Formatting a disk", "Changing a monitor", "Writing a password"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Why separate training and test data?",
    options: ["To assess generalisation on unseen data", "To delete labels", "To avoid all training", "To increase bias"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is a false positive?",
    options: ["A correct positive", "Predicting a condition/class when it is actually absent", "Missing a real condition", "A true negative"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is a false negative?",
    options: ["Failing to detect a condition/class that is actually present", "A correct positive", "A true negative", "A false positive"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is responsible AI?",
    options: ["Using AI without testing", "Developing and using AI with attention to safety, fairness, privacy and accountability", "Removing all data", "Ignoring users"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "What is automation?",
    options: ["Screen repair", "Manual typing only", "Data deletion", "Using technology to perform tasks with reduced human intervention"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Why is human oversight useful in high-impact AI?",
    options: ["It makes errors impossible", "It can help review errors and contextual decisions", "It replaces every rule", "It removes the need for data"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "AI Ethics and Applications"
  ),
  Question(
    questionText: "Which algorithm explores graph neighbours level by level?",
    options: ["Binary search", "Depth-first search", "Insertion sort", "Breadth-first search"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "Which graph algorithm is commonly used for shortest paths with non-negative edge weights?",
    options: ["Bubble sort", "Binary search", "Selection sort", "Dijkstra's algorithm"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a spanning tree?",
    options: ["A tree connecting all vertices of a connected graph", "A stack", "A single vertex", "A graph with every possible edge"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is dynamic resizing in a hash table?",
    options: ["Encrypting values", "Increasing or decreasing table capacity as needed", "Changing passwords", "Sorting a graph"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is Cuckoo hashing designed to provide?",
    options: ["Fast lookup using multiple hash functions and relocation", "Database normalisation", "Image compression", "Graph traversal"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Structures"
  ),
  Question(
    questionText: "What is a distributed operating system?",
    options: ["An OS that manages resources across multiple networked computers as a coordinated system", "A browser", "An OS for one calculator", "A database"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is paging in memory management?",
    options: ["Deleting pages", "Creating web pages", "Encrypting memory", "Dividing memory into fixed-size pages/frames"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Operating Systems"
  ),
  Question(
    questionText: "What is a distributed database?",
    options: ["A database whose data is stored across multiple locations/nodes", "A CPU cache", "A database on paper", "A single text file"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Database Management"
  ),
  Question(
    questionText: "What is server-side scripting useful for?",
    options: ["Changing keyboard hardware", "Drawing only static images", "Generating dynamic responses and processing requests on a server", "Formatting RAM"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is a REST API commonly used for?",
    options: ["CPU cooling", "Screen calibration", "Disk partitioning", "Communication between software systems using web conventions"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Web Technology"
  ),
  Question(
    questionText: "What is big data commonly characterised by?",
    options: ["Large, fast and diverse datasets", "Only small datasets", "Only images", "Only text files"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is a real-time data pipeline?",
    options: ["A CPU register", "A static HTML file", "A paper report", "A system that processes data with low delay as it arrives"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Data Science and Analytics"
  ),
  Question(
    questionText: "What is incident response?",
    options: ["Sorting numbers", "Writing CSS", "Organised handling of a cybersecurity incident", "Installing a printer"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is penetration testing?",
    options: ["Unauthorised theft", "Database backup", "Authorised security testing to identify vulnerabilities", "UI design"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Cybersecurity"
  ),
  Question(
    questionText: "What is IPv6?",
    options: ["A database language", "A web framework", "A newer IP addressing protocol using 128-bit addresses", "A 16-bit protocol"],
    correctIndex: 2,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is DNS caching?",
    options: ["Temporarily storing DNS results to reduce repeated lookups", "Changing IP standards", "Deleting domains", "Encrypting DNS"],
    correctIndex: 0,
    category: "Computer Science",
    // syllabusTopic: "Advanced Networking"
  ),
  Question(
    questionText: "What is a design requirement?",
    options: ["A keyboard shortcut", "A random feature", "A compiler error", "A condition or capability the software must satisfy"],
    correctIndex: 3,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is regression testing?",
    options: ["Testing only new hardware", "Testing to ensure changes did not break existing functionality", "Writing documentation", "Deleting old code"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Software Development"
  ),
  Question(
    questionText: "What is app signing?",
    options: ["Deleting permissions", "Using a digital signature to establish app authenticity/integrity", "Changing the icon", "Increasing RAM"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
  Question(
    questionText: "What is a mobile push notification?",
    options: ["A database index", "A message delivered to a mobile app/device by a service", "A screen pixel", "A CPU instruction"],
    correctIndex: 1,
    category: "Computer Science",
    // syllabusTopic: "Mobile Applications"
  ),
];

  /// Returns the questions for the category labels shown on the home screen.
  static List<Question> questionsForCategory(String category) {
    final dataCategory = switch (category) {
      'Programming' => 'Computer Science',
      'Math' => 'Mathematics',
      _ => category,
    };

    return questionBank
        .where((question) => question.category == dataCategory)
        .toList(growable: false);
  }
}
