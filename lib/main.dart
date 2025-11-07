import 'package:flutter/material.dart';
import './result.dart';
import './quiz.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  final _questions = const [
  {
    'questionText': 'Q1. Who developed React?',
    'answers': [
      {'text': 'Google', 'score': -2},
      {'text': 'Microsoft', 'score': -2},
      {'text': 'Facebook (Meta)', 'score': 10},
      {'text': 'Twitter', 'score': -2},
    ],
  },
  {
    'questionText': 'Q2. What is React primarily used for?',
    'answers': [
      {'text': 'Backend Development', 'score': -2},
      {'text': 'Building User Interfaces', 'score': 10},
      {'text': 'Database Management', 'score': -2},
      {'text': 'Operating Systems', 'score': -2},
    ],
  },
  {
    'questionText': 'Q3. What is JSX in React?',
    'answers': [
      {'text': 'A JavaScript XML-like syntax', 'score': 10},
      {'text': 'A CSS framework', 'score': -2},
      {'text': 'A database query language', 'score': -2},
      {'text': 'A backend tool', 'score': -2},
    ],
  },
  {
    'questionText': 'Q4. What is used to manage data in a React component?',
    'answers': [
      {'text': 'State', 'score': 10},
      {'text': 'Class', 'score': -2},
      {'text': 'Module', 'score': -2},
      {'text': 'Package', 'score': -2},
    ],
  },
  {
    'questionText': 'Q5. What is a React component?',
    'answers': [
      {'text': 'A reusable piece of UI', 'score': 10},
      {'text': 'A database table', 'score': -2},
      {'text': 'A server', 'score': -2},
      {'text': 'A browser plugin', 'score': -2},
    ],
  },
  {
    'questionText': 'Q6. Which hook is used to handle side effects in functional components?',
    'answers': [
      {'text': 'useState()', 'score': -2},
      {'text': 'useEffect()', 'score': 10},
      {'text': 'useRef()', 'score': -2},
      {'text': 'useMemo()', 'score': -2},
    ],
  },
  {
    'questionText': 'Q7. What is the correct command to create a new React app using Create React App?',
    'answers': [
      {'text': 'npm start react-app', 'score': -2},
      {'text': 'npx create-react-app my-app', 'score': 10},
      {'text': 'npm build react', 'score': -2},
      {'text': 'react-init my-app', 'score': -2},
    ],
  },
  {
    'questionText': 'Q8. What is the Virtual DOM in React?',
    'answers': [
      {'text': 'A lightweight copy of the real DOM', 'score': 10},
      {'text': 'A browser extension', 'score': -2},
      {'text': 'A server-side tool', 'score': -2},
      {'text': 'A CSS preprocessor', 'score': -2},
    ],
  },
  {
    'questionText': 'Q9. Which of the following is used for routing in React applications?',
    'answers': [
      {'text': 'React Router', 'score': 10},
      {'text': 'Redux', 'score': -2},
      {'text': 'Bootstrap', 'score': -2},
      {'text': 'Axios', 'score': -2},
    ],
  },
  {
    'questionText': 'Q10. What is Redux used for in React?',
    'answers': [
      {'text': 'State management', 'score': 10},
      {'text': 'Styling components', 'score': -2},
      {'text': 'Handling HTTP requests', 'score': -2},
      {'text': 'Testing React apps', 'score': -2},
    ],
  },
];


  var _questionIndex = 0;
  var _totalScore = 0;

  void _resetQuiz() {
        setState(() {
              _questionIndex = 0;
              _totalScore = 0;
        });
  }

  void _answerQuestion(int score) {
        
      if (_questionIndex < _questions.length)
        {
        setState(() {
             _totalScore += score;
             _questionIndex = _questionIndex + 1;
        });
        
        // ignore: avoid_print
        print(_questionIndex);
        if (_questionIndex < _questions.length) {
             
            // ignore: avoid_print
            print('We have more questions!');
        } else {
              
            // ignore: avoid_print
            print('No more questions!');
        }
        }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
              title: const Text('Geeks for Geeks'),
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(30.0),
          child: _questionIndex < _questions.length
              ? Quiz(
                  answerQuestion: _answerQuestion,
                  questionIndex: _questionIndex,
                  questions: _questions,
                ) //Quiz
              : Result(_totalScore, _resetQuiz),
        ), //Padding
      ), //Scaffold
      debugShowCheckedModeBanner: false,
    ); //MaterialApp
  }
}