import '../models/module_model.dart';
import '../models/lesson_model.dart';
import '../models/quiz_model.dart';
import '../config/constants.dart';

class SyllabusContent {
  // All 9 Modules
  static final List<LearningModule> modules = [
    LearningModule(
      id: AppConstants.moduleIntro,
      title: 'Introduction to AI',
      description: 'Discover what AI is and how it\'s changing our world',
      icon: '🤖',
      lessonIds: ['intro-1', 'intro-2', 'intro-3', 'intro-4'],
      quizId: 'quiz-intro',
      order: 1,
      targetRoutes: [
        AppConstants.routeBeginner,
        AppConstants.routeExplorer,
        AppConstants.routeBuilder,
      ],
      difficulty: 'beginner',
    ),
    LearningModule(
      id: AppConstants.moduleDailyLife,
      title: 'AI in Daily Life',
      description: 'See how AI helps you every day',
      icon: '🌍',
      lessonIds: ['daily-1', 'daily-2', 'daily-3'],
      quizId: 'quiz-daily',
      order: 2,
      targetRoutes: [
        AppConstants.routeBeginner,
        AppConstants.routeExplorer,
        AppConstants.routeBuilder,
      ],
      difficulty: 'beginner',
    ),
    LearningModule(
      id: AppConstants.moduleData,
      title: 'Data – The Fuel of AI',
      description: 'Learn why AI needs data to learn',
      icon: '📊',
      lessonIds: ['data-1', 'data-2', 'data-3', 'data-4'],
      quizId: 'quiz-data',
      order: 3,
      targetRoutes: [
        AppConstants.routeExplorer,
        AppConstants.routeBuilder,
      ],
      difficulty: 'intermediate',
    ),
    LearningModule(
      id: AppConstants.moduleModel,
      title: 'What is a Model?',
      description: 'Understand how AI makes decisions',
      icon: '🧩',
      lessonIds: ['model-1', 'model-2', 'model-3', 'model-4'],
      quizId: 'quiz-model',
      order: 4,
      targetRoutes: [
        AppConstants.routeExplorer,
        AppConstants.routeBuilder,
      ],
      difficulty: 'intermediate',
    ),
    LearningModule(
      id: AppConstants.moduleML,
      title: 'Machine Learning Basics',
      description: 'Explore how machines learn from examples',
      icon: '🎓',
      lessonIds: ['ml-1', 'ml-2', 'ml-3', 'ml-4'],
      quizId: 'quiz-ml',
      order: 5,
      targetRoutes: [
        AppConstants.routeExplorer,
        AppConstants.routeBuilder,
      ],
      difficulty: 'intermediate',
    ),
    LearningModule(
      id: AppConstants.moduleNeuralNet,
      title: 'Neural Networks',
      description: 'Discover how AI mimics the brain',
      icon: '🧠',
      lessonIds: ['nn-1', 'nn-2', 'nn-3'],
      quizId: 'quiz-nn',
      order: 6,
      targetRoutes: [
        AppConstants.routeBuilder,
      ],
      difficulty: 'advanced',
    ),
    LearningModule(
      id: AppConstants.moduleLLM,
      title: 'How LLMs Work',
      description: 'Understand ChatGPT and language models',
      icon: '💬',
      lessonIds: ['llm-1', 'llm-2', 'llm-3', 'llm-4'],
      quizId: 'quiz-llm',
      order: 7,
      targetRoutes: [
        AppConstants.routeBuilder,
      ],
      difficulty: 'advanced',
    ),
    LearningModule(
      id: AppConstants.moduleEthics,
      title: 'AI Ethics & Safety',
      description: 'Learn about responsible AI use',
      icon: '⚖️',
      lessonIds: ['ethics-1', 'ethics-2', 'ethics-3'],
      quizId: 'quiz-ethics',
      order: 8,
      targetRoutes: [
        AppConstants.routeBeginner,
        AppConstants.routeExplorer,
        AppConstants.routeBuilder,
      ],
      difficulty: 'intermediate',
    ),
    LearningModule(
      id: AppConstants.moduleCareers,
      title: 'AI Careers',
      description: 'Explore exciting AI career paths',
      icon: '🚀',
      lessonIds: ['career-1', 'career-2', 'career-3'],
      quizId: 'quiz-careers',
      order: 9,
      targetRoutes: [
        AppConstants.routeExplorer,
        AppConstants.routeBuilder,
      ],
      difficulty: 'beginner',
    ),
  ];

  // Lessons for each module
  static final Map<String, List<Lesson>> moduleLessons = {
    AppConstants.moduleIntro: [
      Lesson(
        id: 'intro-1',
        moduleId: AppConstants.moduleIntro,
        title: 'What is Artificial Intelligence?',
        content: '''Artificial Intelligence (AI) is when computers and machines can do things that normally need human intelligence.

Think of it like this: When you recognize your friend's face, solve a math problem, or understand a joke, you're using your intelligence. AI is about teaching computers to do similar things!

AI can:
• Recognize images and faces
• Understand and speak languages
• Play games like chess
• Help doctors diagnose diseases
• Drive cars automatically''',
        keyPoints: [
          'AI mimics human intelligence',
          'Computers learn to solve problems',
          'AI helps make our lives easier',
        ],
        order: 1,
      ),
      Lesson(
        id: 'intro-2',
        moduleId: AppConstants.moduleIntro,
        title: 'History of AI',
        content: '''AI has an exciting history!

1950s: Scientists first dreamed of "thinking machines"
1960s-1970s: Early AI programs that could play checkers
1980s-1990s: Expert systems that helped solve specific problems
2000s: AI started beating humans at chess and Jeopardy
2010s: Deep learning revolution - AI got really good!
2020s: ChatGPT and modern AI that can chat with us

It took over 70 years to get where we are today!''',
        keyPoints: [
          'AI research started in the 1950s',
          'Progress was slow but steady',
          'Recent advances are the fastest ever',
        ],
        order: 2,
      ),
      Lesson(
        id: 'intro-3',
        moduleId: AppConstants.moduleIntro,
        title: 'AI vs Human Intelligence',
        content: '''How is AI different from human intelligence?

Humans are better at:
• Understanding emotions and feelings
• Being creative in unique ways
• Learning from just a few examples
• Common sense reasoning
• Adapting to completely new situations

AI is better at:
• Processing huge amounts of data quickly
• Never getting tired
• Doing the same thing perfectly every time
• Finding patterns in complex data
• Remembering everything it learns

The best solutions combine both!''',
        keyPoints: [
          'Humans excel at creativity and emotions',
          'AI excels at data processing and consistency',
          'Both have unique strengths',
        ],
        order: 3,
      ),
      Lesson(
        id: 'intro-4',
        moduleId: AppConstants.moduleIntro,
        title: 'AI Myths vs Facts',
        content: '''Let\'s bust some AI myths!

Myth: AI will replace all humans
Fact: AI is a tool to help humans, not replace them

Myth: AI is smarter than humans
Fact: AI is only good at specific tasks it's trained for

Myth: AI has feelings and consciousness
Fact: AI doesn't feel emotions - it's just really good at math!

Myth: AI always makes perfect decisions
Fact: AI can make mistakes, especially with biased data

Understanding the truth helps us use AI wisely!''',
        keyPoints: [
          'AI is a helpful tool, not a replacement',
          'AI doesn\'t have consciousness',
          'AI can make mistakes too',
        ],
        activity: LessonActivity(
          type: 'game',
          title: 'Myth or Fact Quiz',
          description: 'Test your knowledge about AI myths',
        ),
        order: 4,
      ),
    ],
    AppConstants.moduleDailyLife: [
      Lesson(
        id: 'daily-1',
        moduleId: AppConstants.moduleDailyLife,
        title: 'AI in Your Phone',
        content: '''Your smartphone is full of AI!

Face Unlock: AI recognizes your face instantly
Voice Assistants: Siri, Google Assistant understand your voice
Photo Organization: AI groups photos by people and places
Autocorrect: AI predicts what you want to type
Camera: AI makes your photos look better automatically

Every time you use your phone, you\'re using AI!''',
        keyPoints: [
          'Face recognition uses AI',
          'Voice assistants understand speech',
          'AI improves your photos',
        ],
        order: 1,
      ),
      Lesson(
        id: 'daily-2',
        moduleId: AppConstants.moduleDailyLife,
        title: 'AI in Entertainment',
        content: '''AI powers your favorite apps!

YouTube & Netflix: Recommend videos you might like
Spotify: Creates playlists based on your taste
Instagram & TikTok: Shows content you\'ll enjoy
Video Games: AI controls non-player characters
Filters: AI adds fun effects to your photos

AI learns what you like and finds more of it!''',
        keyPoints: [
          'Recommendation systems use AI',
          'AI personalizes your experience',
          'Gaming AI creates realistic characters',
        ],
        order: 2,
      ),
      Lesson(
        id: 'daily-3',
        moduleId: AppConstants.moduleDailyLife,
        title: 'AI Helping Society',
        content: '''AI is making the world better!

Healthcare: Helps doctors spot diseases early
Education: Personalized learning for students
Environment: Predicts weather and climate changes
Safety: Detects fraud and cybersecurity threats
Transportation: Makes traffic flow smoother
Agriculture: Helps farmers grow more food

AI solves real problems that help everyone!''',
        keyPoints: [
          'AI assists in medical diagnosis',
          'AI helps protect the environment',
          'AI makes everyday services better',
        ],
        activity: LessonActivity(
          type: 'interactive',
          title: 'Identify AI Around You',
          description: 'Find 5 examples of AI in your daily life',
        ),
        order: 3,
      ),
    ],
    AppConstants.moduleData: [
      Lesson(
        id: 'data-1',
        moduleId: AppConstants.moduleData,
        title: 'What is Data?',
        content: '''Data is information that computers can understand.

Types of Data:
• Text: Words, sentences, books
• Numbers: Measurements, counts, scores
• Images: Photos, drawings, videos
• Audio: Music, speech, sounds

Example: When you post a photo with a caption, you're creating both image data and text data!

Data is everywhere in our digital world.''',
        keyPoints: [
          'Data comes in many forms',
          'Text, numbers, images, audio are all data',
          'We create data constantly',
        ],
        order: 1,
      ),
      Lesson(
        id: 'data-2',
        moduleId: AppConstants.moduleData,
        title: 'Why AI Needs Data',
        content: '''AI learns from data, just like you learn from examples!

Think about learning to recognize dogs:
• You see many dog pictures
• Your brain learns what dogs look like
• Now you can spot dogs anywhere

AI does the same thing:
• Show it thousands of dog pictures
• It learns the patterns
• Now it can recognize dogs too!

More data = Smarter AI (usually!)''',
        keyPoints: [
          'AI learns from examples',
          'Data teaches AI patterns',
          'Quality and quantity both matter',
        ],
        order: 2,
      ),
      Lesson(
        id: 'data-3',
        moduleId: AppConstants.moduleData,
        title: 'Good Data vs Bad Data',
        content: '''Not all data is helpful!

Good Data:
• Accurate and correct
• Diverse and representative
• Relevant to the problem
• Enough examples

Bad Data:
• Contains errors or lies
• Missing important variety
• Biased or unfair
• Too little to learn from

Bad data → Bad AI!
It's like learning from wrong textbooks.''',
        keyPoints: [
          'Data quality is crucial',
          'Biased data creates biased AI',
          'More isn\'t always better',
        ],
        order: 3,
      ),
      Lesson(
        id: 'data-4',
        moduleId: AppConstants.moduleData,
        title: 'Data Privacy',
        content: '''Your data is valuable - protect it!

Personal Data includes:
• Your name, age, location
• Photos and videos of you
• What you search and browse
• Messages and emails

Stay Safe:
• Don't share passwords
• Check privacy settings
• Be careful what you post
• Ask before sharing others' info

Remember: Once online, data can spread forever!''',
        keyPoints: [
          'Personal data needs protection',
          'Privacy settings are important',
          'Think before you share',
        ],
        activity: LessonActivity(
          type: 'simulation',
          title: 'Good vs Bad Data',
          description: 'See how data quality affects AI',
        ),
        order: 4,
      ),
    ],
    AppConstants.moduleModel: [
      Lesson(
        id: 'model-1',
        moduleId: AppConstants.moduleModel,
        title: 'What is an AI Model?',
        content: '''An AI model is like a smart decision-maker!

Think of it as a recipe:
• Input: Ingredients (data)
• Process: Cooking steps (the model)
• Output: Finished dish (result)

Example: Email Spam Filter
• Input: New email
• Process: Check patterns
• Output: Spam or Not Spam

Models learn patterns to make predictions!''',
        keyPoints: [
          'Models take input and give output',
          'They learn patterns from data',
          'Like a smart decision-making tool',
        ],
        order: 1,
      ),
      Lesson(
        id: 'model-2',
        moduleId: AppConstants.moduleModel,
        title: 'How Models Learn',
        content: '''Models learn through training!

The Learning Process:
1. Show examples with correct answers
2. Model makes guesses
3. Check if guesses are right or wrong
4. Adjust to get better
5. Repeat thousands of times!

It's like practicing math problems - you get better with practice!

Over time, the model becomes an expert.''',
        keyPoints: [
          'Training teaches the model',
          'Practice makes perfect',
          'Feedback improves accuracy',
        ],
        order: 2,
      ),
      Lesson(
        id: 'model-3',
        moduleId: AppConstants.moduleModel,
        title: 'Model Accuracy',
        content: '''How do we know if a model is good?

We measure accuracy:
• 90% accurate = Right 9 out of 10 times
• 75% accurate = Right 3 out of 4 times

Testing:
• Train on some data
• Test on NEW data it hasn't seen
• See how well it does

Even good models make mistakes sometimes - just like humans!''',
        keyPoints: [
          'Accuracy measures correctness',
          'Test on new, unseen data',
          'No model is perfect',
        ],
        order: 3,
      ),
      Lesson(
        id: 'model-4',
        moduleId: AppConstants.moduleModel,
        title: 'Different Types of Models',
        content: '''Different problems need different models!

Classification Models:
• Decide which category something belongs to
• Example: Is this email spam?

Prediction Models:
• Forecast future values
• Example: What will temperature be tomorrow?

Generation Models:
• Create new content
• Example: Generate images or text

The right model depends on what you need!''',
        keyPoints: [
          'Classification sorts things into groups',
          'Prediction forecasts future values',
          'Generation creates new content',
        ],
        activity: LessonActivity(
          type: 'simulation',
          title: 'Build Your Own Model',
          description: 'Train a simple classifier',
        ),
        order: 4,
      ),
    ],
    AppConstants.moduleML: [
      Lesson(
        id: 'ml-1',
        moduleId: AppConstants.moduleML,
        title: 'What is Machine Learning?',
        content: '''Machine Learning (ML) is teaching computers to learn from experience!

Traditional Programming:
• Humans write exact rules
• Computer follows rules

Machine Learning:
• Give computer examples
• Computer finds the rules itself!

It's like the difference between:
• Following a recipe step-by-step
• Tasting many dishes and learning to cook

ML discovers patterns we might not even notice!''',
        keyPoints: [
          'ML learns from examples',
          'Computers find patterns themselves',
          'No need to program every rule',
        ],
        order: 1,
      ),
      Lesson(
        id: 'ml-2',
        moduleId: AppConstants.moduleML,
        title: 'Supervised Learning',
        content: '''Supervised Learning = Learning with a teacher!

How it works:
1. Give labeled examples (with answers)
2. Model learns the patterns
3. Model can predict answers for new data

Example: Teaching to recognize fruits
• Show: "This is an apple"
• Show: "This is an orange"
• Model learns the difference
• Now it can identify new fruits!

Most common type of ML!''',
        keyPoints: [
          'Uses labeled training data',
          'Learns from correct answers',
          'Makes predictions on new data',
        ],
        order: 2,
      ),
      Lesson(
        id: 'ml-3',
        moduleId: AppConstants.moduleML,
        title: 'Unsupervised Learning',
        content: '''Unsupervised Learning = Learning without a teacher!

How it works:
• No labels or answers given
• Model finds patterns on its own
• Groups similar things together

Example: Organizing music
• No one tells it genres
• It finds songs that sound similar
• Creates groups automatically

It discovers hidden patterns!''',
        keyPoints: [
          'No labels needed',
          'Finds patterns independently',
          'Groups similar items',
        ],
        order: 3,
      ),
      Lesson(
        id: 'ml-4',
        moduleId: AppConstants.moduleML,
        title: 'Reinforcement Learning',
        content: '''Reinforcement Learning = Learning by trial and error!

How it works:
• AI tries different actions
• Gets rewards for good actions
• Gets penalties for bad actions
• Learns what works best

Example: Teaching AI to play games
• Try moving in a direction
• Win? Get reward!
• Lose? Get penalty
• Eventually becomes a pro player!

This is how AI learned to beat chess champions!''',
        keyPoints: [
          'Learns through trial and error',
          'Rewards guide learning',
          'Gets better over time',
        ],
        activity: LessonActivity(
          type: 'simulation',
          title: 'Train a Fruit Classifier',
          description: 'Use supervised learning',
        ),
        order: 4,
      ),
    ],
    AppConstants.moduleNeuralNet: [
      Lesson(
        id: 'nn-1',
        moduleId: AppConstants.moduleNeuralNet,
        title: 'Neurons in the Brain',
        content: '''Your brain has billions of neurons!

How neurons work:
• Receive signals from other neurons
• Process the information
• Send signals to other neurons
• Create a network of connections

This network lets you:
• Think and reason
• Learn and remember
• Recognize patterns

Scientists wanted to copy this amazing system!''',
        keyPoints: [
          'Neurons are brain cells',
          'They connect in networks',
          'Networks enable learning',
        ],
        order: 1,
      ),
      Lesson(
        id: 'nn-2',
        moduleId: AppConstants.moduleNeuralNet,
        title: 'Artificial Neural Networks',
        content: '''Artificial Neural Networks mimic the brain!

Structure:
• Input Layer: Receives data
• Hidden Layers: Process information
• Output Layer: Gives results

Like a team working together:
• First layer sees the data
• Middle layers find patterns
• Last layer makes decision

More layers = "Deep" Learning
That's why it's so powerful!''',
        keyPoints: [
          'Layers of artificial neurons',
          'Each layer transforms data',
          'Deep networks learn complex patterns',
        ],
        order: 2,
      ),
      Lesson(
        id: 'nn-3',
        moduleId: AppConstants.moduleNeuralNet,
        title: 'Why Neural Networks Work',
        content: '''Neural networks are amazing at finding patterns!

What they excel at:
• Image recognition
• Speech understanding
• Language translation
• Playing complex games
• Creating art and music

Why they work:
• Can learn very complex patterns
• Improve with more data
• Adapt to different problems

They've revolutionized AI!''',
        keyPoints: [
          'Excel at pattern recognition',
          'Handle complex problems',
          'Power modern AI',
        ],
        activity: LessonActivity(
          type: 'interactive',
          title: 'Neural Network Visualization',
          description: 'See how signals flow through layers',
        ),
        order: 3,
      ),
    ],
    AppConstants.moduleLLM: [
      Lesson(
        id: 'llm-1',
        moduleId: AppConstants.moduleLLM,
        title: 'What is an LLM?',
        content: '''LLM = Large Language Model

Think of it as a super-smart text predictor!

LLMs like ChatGPT can:
• Write essays and stories
• Answer questions
• Translate languages
• Write code
• Have conversations

They work by predicting the next word, over and over!

"The cat sat on the ___"
LLM predicts: "mat"

Simple idea, powerful results!''',
        keyPoints: [
          'LLM stands for Large Language Model',
          'Predicts text based on patterns',
          'Trained on massive text data',
        ],
        order: 1,
      ),
      Lesson(
        id: 'llm-2',
        moduleId: AppConstants.moduleLLM,
        title: 'How LLMs Learn Language',
        content: '''LLMs read billions of words to learn!

Training Process:
1. Read books, websites, articles
2. Learn grammar and patterns
3. Understand word relationships
4. Practice predicting text

Like reading the entire internet!

They learn:
• How sentences are structured
• What words go together
• How to answer questions
• Different writing styles

The more they read, the smarter they get!''',
        keyPoints: [
          'Trained on huge text datasets',
          'Learn language patterns',
          'Understand context and meaning',
        ],
        order: 2,
      ),
      Lesson(
        id: 'llm-3',
        moduleId: AppConstants.moduleLLM,
        title: 'Prompting Basics',
        content: '''How you ask makes a big difference!

Good Prompt:
"Write a 100-word story about a robot learning to paint"
• Clear and specific
• Gives helpful details
• Easy to understand

Bad Prompt:
"Write something"
• Too vague
• No direction
• Hard to give good answer

Pro Tips:
• Be specific about what you want
• Provide context
• Ask for specific format
• Try different phrasings

Practice makes perfect!''',
        keyPoints: [
          'Clear prompts get better results',
          'Be specific in your requests',
          'Experiment with phrasing',
        ],
        order: 3,
      ),
      Lesson(
        id: 'llm-4',
        moduleId: AppConstants.moduleLLM,
        title: 'LLM Limitations',
        content: '''LLMs are amazing but not perfect!

What they CAN'T do:
• Know current events (unless recently trained)
• Truly understand like humans
• Have real emotions
• Always give correct information
• Access the internet (usually)

Common Mistakes:
• Making up false facts ("hallucinating")
• Misunderstanding context
• Being too confident when wrong
• Repeating biases from training data

Always verify important information!''',
        keyPoints: [
          'LLMs can make mistakes',
          'Don\'t have real understanding',
          'May generate false information',
        ],
        activity: LessonActivity(
          type: 'interactive',
          title: 'Prompt Engineering Challenge',
          description: 'Practice writing effective prompts',
        ),
        order: 4,
      ),
    ],
    AppConstants.moduleEthics: [
      Lesson(
        id: 'ethics-1',
        moduleId: AppConstants.moduleEthics,
        title: 'Bias in AI',
        content: '''AI can accidentally learn unfair biases!

How bias happens:
• Training data reflects human biases
• AI learns these biases
• AI makes unfair decisions

Examples:
• Hiring AI favoring one gender
• Face recognition working poorly for some skin tones
• Loan approval being unfair

Solution:
• Use diverse, fair data
• Test AI carefully
• Have diverse teams build AI

Fairness matters!''',
        keyPoints: [
          'AI learns from biased data',
          'Can make unfair decisions',
          'Diversity in data and teams helps',
        ],
        order: 1,
      ),
      Lesson(
        id: 'ethics-2',
        moduleId: AppConstants.moduleEthics,
        title: 'Privacy and AI',
        content: '''AI needs data, but privacy matters!

Privacy Concerns:
• AI can analyze personal information
• Facial recognition everywhere
• Data might be used without permission
• Hard to delete your data

Your Rights:
• Know what data is collected
• Choose what to share
• Ask for data deletion
• Opt out of tracking

Balance: Using AI while protecting privacy

Be aware and be careful!''',
        keyPoints: [
          'AI uses personal data',
          'You have privacy rights',
          'Balance innovation and privacy',
        ],
        order: 2,
      ),
      Lesson(
        id: 'ethics-3',
        moduleId: AppConstants.moduleEthics,
        title: 'Responsible AI Use',
        content: '''How should we use AI responsibly?

Key Principles:
• Transparency: Explain how AI works
• Accountability: Someone is responsible
• Fairness: Treat everyone equally
• Safety: Make sure AI is safe
• Privacy: Protect personal data

Questions to Ask:
• Is this AI use helpful?
• Could it harm anyone?
• Is it fair to everyone?
• Do people know AI is being used?

You can help shape AI's future!''',
        keyPoints: [
          'AI should be transparent and fair',
          'Consider potential harms',
          'Everyone can advocate for responsible AI',
        ],
        activity: LessonActivity(
          type: 'game',
          title: 'AI Ethics Scenarios',
          description: 'Decide: responsible or not?',
        ),
        order: 3,
      ),
    ],
    AppConstants.moduleCareers: [
      Lesson(
        id: 'career-1',
        moduleId: AppConstants.moduleCareers,
        title: 'AI Engineer',
        content: '''Build the AI systems of tomorrow!

What they do:
• Design AI models
• Train neural networks
• Improve AI accuracy
• Deploy AI in products

Skills needed:
• Programming (Python, etc.)
• Math and statistics
• Machine learning knowledge
• Problem-solving

Path:
• Study computer science
• Learn ML online
• Build projects
• Never stop learning!

Exciting and in-demand!''',
        keyPoints: [
          'Build and train AI models',
          'Requires technical skills',
          'High demand, great salary',
        ],
        order: 1,
      ),
      Lesson(
        id: 'career-2',
        moduleId: AppConstants.moduleCareers,
        title: 'Data Scientist & More',
        content: '''So many AI career paths!

Data Scientist:
• Analyze data for insights
• Build prediction models
• Help businesses decide

Product Designer:
• Design AI-powered products
• Focus on user experience
• Make AI user-friendly

AI Ethics Specialist:
• Ensure AI is fair and safe
• Study AI impact
• Guide responsible AI use

Choose what excites you!''',
        keyPoints: [
          'Many roles beyond engineering',
          'Combine AI with other interests',
          'New roles emerging constantly',
        ],
        order: 2,
      ),
      Lesson(
        id: 'career-3',
        moduleId: AppConstants.moduleCareers,
        title: 'Your AI Learning Path',
        content: '''Start your AI journey today!

Step 1: Foundation (Now!)
• Learn basic AI concepts
• Understand how it works
• Complete this course!

Step 2: Build Skills (Next)
• Learn programming (Python)
• Take online ML courses
• Practice with projects

Step 3: Specialize (Later)
• Choose your interest area
• Deep dive into it
• Build a portfolio

Remember: Everyone starts as a beginner!
The best time to start is now!''',
        keyPoints: [
          'Start with concepts',
          'Learn programming gradually',
          'Build projects to practice',
        ],
        activity: LessonActivity(
          type: 'interactive',
          title: 'Design Your AI Future',
          description: 'Plan your learning roadmap',
        ),
        order: 3,
      ),
    ],
  };

  // Quizzes for each module
  static final Map<String, Quiz> quizzes = {
    'quiz-intro': Quiz(
      id: 'quiz-intro',
      moduleId: AppConstants.moduleIntro,
      title: 'Introduction to AI Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What is Artificial Intelligence?',
          options: [
            'A type of robot',
            'Computers doing tasks that need human intelligence',
            'A video game',
            'A programming language'
          ],
          correctAnswerIndex: 1,
          explanation:
              'AI is about computers performing tasks that typically require human intelligence!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'When did AI research begin?',
          options: ['1950s', '1990s', '2000s', '2020s'],
          correctAnswerIndex: 0,
          explanation: 'AI research started in the 1950s!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'Which is true about AI?',
          options: [
            'AI has real feelings',
            'AI will replace all humans',
            'AI is good at specific tasks it\'s trained for',
            'AI never makes mistakes'
          ],
          correctAnswerIndex: 2,
          explanation:
              'AI excels at specific tasks but doesn\'t have consciousness or emotions!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'What does AI do better than humans?',
          options: [
            'Understanding emotions',
            'Processing huge amounts of data quickly',
            'Being creative',
            'Common sense'
          ],
          correctAnswerIndex: 1,
          explanation: 'AI can process massive data much faster than humans!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'Is AI a tool to help humans?',
          options: ['Yes', 'No', 'Sometimes', 'Never'],
          correctAnswerIndex: 0,
          explanation: 'AI is designed as a tool to assist and empower humans!',
        ),
      ],
    ),
    'quiz-daily': Quiz(
      id: 'quiz-daily',
      moduleId: AppConstants.moduleDailyLife,
      title: 'AI in Daily Life Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'Which uses AI in your phone?',
          options: [
            'Calculator',
            'Face unlock',
            'Flashlight',
            'Clock'
          ],
          correctAnswerIndex: 1,
          explanation: 'Face unlock uses AI to recognize your face!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'How does YouTube recommend videos?',
          options: [
            'Random selection',
            'AI learning what you like',
            'Manual curation',
            'Alphabetical order'
          ],
          correctAnswerIndex: 1,
          explanation: 'YouTube uses AI to learn your preferences and recommend videos!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'Where does AI help in healthcare?',
          options: [
            'Only in hospitals',
            'Spotting diseases early',
            'Nowhere',
            'Only for surgeries'
          ],
          correctAnswerIndex: 1,
          explanation: 'AI helps doctors detect diseases early and more accurately!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'Which app uses AI for recommendations?',
          options: ['Calculator', 'Notes', 'Spotify', 'Calendar'],
          correctAnswerIndex: 2,
          explanation: 'Spotify uses AI to create personalized playlists!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'AI in gaming controls what?',
          options: [
            'Your joystick',
            'Non-player characters',
            'Game price',
            'Download speed'
          ],
          correctAnswerIndex: 1,
          explanation: 'AI controls NPCs to make them behave realistically!',
        ),
      ],
    ),
    'quiz-data': Quiz(
      id: 'quiz-data',
      moduleId: AppConstants.moduleData,
      title: 'Data Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What is data?',
          options: [
            'Only numbers',
            'Information computers can understand',
            'Only text',
            'Only images'
          ],
          correctAnswerIndex: 1,
          explanation: 'Data is any information in a form computers can process!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'Why does AI need data?',
          options: [
            'To learn patterns',
            'To look smart',
            'For decoration',
            'It doesn\'t need data'
          ],
          correctAnswerIndex: 0,
          explanation: 'AI learns from data to recognize patterns and make predictions!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What makes data "bad"?',
          options: [
            'Too much of it',
            'Contains errors and biases',
            'Too organized',
            'Too accurate'
          ],
          correctAnswerIndex: 1,
          explanation: 'Bad data has errors, biases, or doesn\'t represent reality well!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'What is personal data?',
          options: [
            'Weather information',
            'Your name and photos',
            'Movie reviews',
            'Sports scores'
          ],
          correctAnswerIndex: 1,
          explanation: 'Personal data is information that identifies or relates to you!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'Should you protect your data?',
          options: [
            'Yes, always',
            'No, never',
            'Only sometimes',
            'It doesn\'t matter'
          ],
          correctAnswerIndex: 0,
          explanation: 'Always protect your personal data and privacy!',
        ),
      ],
    ),
    'quiz-model': Quiz(
      id: 'quiz-model',
      moduleId: AppConstants.moduleModel,
      title: 'AI Models Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What is an AI model?',
          options: [
            'A robot',
            'A decision-making tool',
            'A database',
            'A website'
          ],
          correctAnswerIndex: 1,
          explanation: 'An AI model is like a smart tool that makes decisions!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'How do models learn?',
          options: [
            'By reading books',
            'Through training with examples',
            'They don\'t learn',
            'Magic'
          ],
          correctAnswerIndex: 1,
          explanation: 'Models learn by training on examples with feedback!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What is model accuracy?',
          options: [
            'How fast it runs',
            'How often it\'s correct',
            'How big it is',
            'How expensive it is'
          ],
          correctAnswerIndex: 1,
          explanation: 'Accuracy measures how often the model gives correct answers!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'Can AI models make mistakes?',
          options: [
            'Yes, they can',
            'No, never',
            'Only old models',
            'Only big models'
          ],
          correctAnswerIndex: 0,
          explanation: 'Even good AI models can make mistakes!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'What do classification models do?',
          options: [
            'Predict numbers',
            'Sort things into categories',
            'Generate images',
            'Translate languages'
          ],
          correctAnswerIndex: 1,
          explanation: 'Classification models sort items into different categories!',
        ),
      ],
    ),
    'quiz-ml': Quiz(
      id: 'quiz-ml',
      moduleId: AppConstants.moduleML,
      title: 'Machine Learning Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What is Machine Learning?',
          options: [
            'Robots in factories',
            'Computers learning from examples',
            'Building machines',
            'Writing code manually'
          ],
          correctAnswerIndex: 1,
          explanation: 'ML is when computers learn patterns from data!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'What is supervised learning?',
          options: [
            'Learning without labels',
            'Learning with labeled examples',
            'Learning by trial and error',
            'No learning'
          ],
          correctAnswerIndex: 1,
          explanation: 'Supervised learning uses labeled data to train!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What does unsupervised learning do?',
          options: [
            'Needs a teacher',
            'Finds patterns without labels',
            'Doesn\'t learn',
            'Only works with images'
          ],
          correctAnswerIndex: 1,
          explanation: 'Unsupervised learning finds patterns in unlabeled data!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'Reinforcement learning uses what?',
          options: [
            'Labeled data',
            'Rewards and penalties',
            'No data',
            'Only images'
          ],
          correctAnswerIndex: 1,
          explanation: 'Reinforcement learning learns through rewards and penalties!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'Which learned to beat chess champions?',
          options: [
            'Supervised learning',
            'Unsupervised learning',
            'Reinforcement learning',
            'No ML'
          ],
          correctAnswerIndex: 2,
          explanation: 'Reinforcement learning trained AI to master chess!',
        ),
      ],
    ),
    'quiz-nn': Quiz(
      id: 'quiz-nn',
      moduleId: AppConstants.moduleNeuralNet,
      title: 'Neural Networks Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What do neural networks mimic?',
          options: [
            'The ocean',
            'The human brain',
            'A calculator',
            'A book'
          ],
          correctAnswerIndex: 1,
          explanation: 'Neural networks are inspired by how the brain works!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'What are the parts of a neural network?',
          options: [
            'Wheels and gears',
            'Layers of neurons',
            'Pages and chapters',
            'Buttons and switches'
          ],
          correctAnswerIndex: 1,
          explanation: 'Neural networks have layers of artificial neurons!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What does "deep" in deep learning mean?',
          options: [
            'Underwater',
            'Many layers',
            'Very difficult',
            'Old technology'
          ],
          correctAnswerIndex: 1,
          explanation: 'Deep learning means using neural networks with many layers!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'What are neural networks good at?',
          options: [
            'Only math',
            'Pattern recognition',
            'Nothing',
            'Only text'
          ],
          correctAnswerIndex: 1,
          explanation: 'Neural networks excel at recognizing complex patterns!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'Do neural networks improve with more data?',
          options: [
            'Yes',
            'No',
            'Sometimes',
            'Never'
          ],
          correctAnswerIndex: 0,
          explanation: 'Neural networks generally get better with more quality data!',
        ),
      ],
    ),
    'quiz-llm': Quiz(
      id: 'quiz-llm',
      moduleId: AppConstants.moduleLLM,
      title: 'LLM Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What does LLM stand for?',
          options: [
            'Large Language Model',
            'Little Learning Machine',
            'Logical Language Method',
            'Long List Manager'
          ],
          correctAnswerIndex: 0,
          explanation: 'LLM means Large Language Model!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'How do LLMs work?',
          options: [
            'Magic',
            'Predicting next words',
            'Reading minds',
            'Guessing randomly'
          ],
          correctAnswerIndex: 1,
          explanation: 'LLMs predict the most likely next word based on patterns!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What helps LLMs learn language?',
          options: [
            'Watching videos',
            'Reading billions of words',
            'Listening to music',
            'Looking at pictures'
          ],
          correctAnswerIndex: 1,
          explanation: 'LLMs train on massive amounts of text data!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'What makes a good prompt?',
          options: [
            'Being vague',
            'Being clear and specific',
            'Being short only',
            'Using symbols'
          ],
          correctAnswerIndex: 1,
          explanation: 'Clear, specific prompts get better results!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'Can LLMs make up false information?',
          options: [
            'Yes, sometimes',
            'No, never',
            'Always',
            'Only when tired'
          ],
          correctAnswerIndex: 0,
          explanation: 'LLMs can "hallucinate" or generate false information!',
        ),
      ],
    ),
    'quiz-ethics': Quiz(
      id: 'quiz-ethics',
      moduleId: AppConstants.moduleEthics,
      title: 'AI Ethics Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What is AI bias?',
          options: [
            'AI being too fast',
            'AI learning unfair patterns',
            'AI being expensive',
            'AI being too smart'
          ],
          correctAnswerIndex: 1,
          explanation: 'Bias happens when AI learns unfair patterns from data!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'How can we reduce AI bias?',
          options: [
            'Use only one data source',
            'Use diverse, representative data',
            'Ignore the problem',
            'Make AI faster'
          ],
          correctAnswerIndex: 1,
          explanation: 'Diverse data and diverse teams help reduce bias!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'Should AI respect privacy?',
          options: [
            'Absolutely yes',
            'No',
            'Maybe',
            'Doesn\'t matter'
          ],
          correctAnswerIndex: 0,
          explanation: 'Privacy protection is essential in AI systems!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'What is responsible AI?',
          options: [
            'Fast AI',
            'AI that is fair, safe, and transparent',
            'Expensive AI',
            'Old AI'
          ],
          correctAnswerIndex: 1,
          explanation: 'Responsible AI is fair, safe, transparent, and accountable!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'Can you help shape AI\'s future?',
          options: [
            'Yes!',
            'No',
            'Only adults can',
            'Only experts can'
          ],
          correctAnswerIndex: 0,
          explanation: 'Everyone can advocate for responsible AI!',
        ),
      ],
    ),
    'quiz-careers': Quiz(
      id: 'quiz-careers',
      moduleId: AppConstants.moduleCareers,
      title: 'AI Careers Quiz',
      questions: [
        QuizQuestion(
          id: 'q1',
          question: 'What does an AI Engineer do?',
          options: [
            'Fix cars',
            'Build and train AI models',
            'Teach in schools',
            'Sell products'
          ],
          correctAnswerIndex: 1,
          explanation: 'AI Engineers design, build, and train AI systems!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'What does a Data Scientist do?',
          options: [
            'Conduct chemistry experiments',
            'Analyze data for insights',
            'Study stars',
            'Teach math'
          ],
          correctAnswerIndex: 1,
          explanation: 'Data Scientists analyze data to find valuable insights!',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What does an AI Ethics Specialist focus on?',
          options: [
            'Making AI faster',
            'Ensuring AI is fair and safe',
            'Selling AI',
            'Designing logos'
          ],
          correctAnswerIndex: 1,
          explanation: 'Ethics Specialists ensure AI is used responsibly!',
        ),
        QuizQuestion(
          id: 'q4',
          question: 'What\'s a good first step to learn AI?',
          options: [
            'Build a robot immediately',
            'Learn basic concepts first',
            'Get a PhD',
            'Wait until college'
          ],
          correctAnswerIndex: 1,
          explanation: 'Start with understanding basic AI concepts!',
        ),
        QuizQuestion(
          id: 'q5',
          question: 'When should you start learning AI?',
          options: [
            'Never',
            'Only in university',
            'Now!',
            'When you\'re 30'
          ],
          correctAnswerIndex: 2,
          explanation: 'The best time to start is now!',
        ),
      ],
    ),
  };
}
