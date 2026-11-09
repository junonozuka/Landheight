boolean init_pg_first = true;

int repeat_num;
int L = 10;

boolean key_pressed_sign;
boolean finish = false;

int training_times = 0;
int testing_times = 0;
float average_test_error = 0.0;
float average_training_error = 0.0;


//int inputN =2;//canny, scharr, sobel, median
//int mid1 = 100;
//int mid2 = 500;
//int mid3 = 100;
//int outputN = 5;//x, y, type

//NeuralNetwork theBrain;


int totalLearn = 0;    //トレーニング数
int totalTest = 0;     //テスト数
int totalRight = 0;    //正解数
float success = 0;      //正解率



//void setup_neural() 
//{
//  theBrain = new NeuralNetwork();     
//  theBrain.initialize(inputN, mid1,outputN);
//  theBrain.setLearningRate(0.005);  // 学習係数
//  theBrain.setMomentum(true, 0.8);// 局所解回避
//  theBrain.setLinearOutput(false) ;
//}



int learn_repeat_Num = 0;


float current_accuracy = 0.0;
float[] class_accuracies = new float[4];



////////////////////////////////////////////////////////////


boolean init_pg_first_height = true;

int repeat_num_height;
int L_height = 10;

boolean key_pressed_sign_height;
boolean finish_height = false;

int training_times_height = 0;
int testing_times_height = 0;
float average_test_error_height = 0.0;
float average_training_error_height = 0.0;

int totalLearn_height = 0;
int totalTest_height = 0;
int totalRight_height = 0;
float success_height = 0;

int learn_repeat_Num_height = 0;

float current_accuracy_height = 0.0;
float[] class_accuracies_height = new float[4];


// ///////////////////////////////
//void shuffleArray(int[] arr) 
//{
//  for (int i = arr.length - 1; i > 0; i--) 
//  {
//    int j = int(random(i + 1));

//    // arr[i] と arr[j] を交換
//    int temp = arr[i];
//    arr[i] = arr[j];
//    arr[j] = temp;
//  }
//}    




//double learn_L_times()
//{
//  double error = 0;//3333
//  int c = 0;

//  while(c < L) 
//  {
//    c++;
    
//    int []use = new int[training_set.size()];
//    for(int i = 0; i < training_set.size(); i++)
//      use[i] = i;
  
//    shuffleArray(use);

//    for(int i = 0; i < training_set.size(); i++) 
//    {
//      training_card_index = use[i];
//      displaying_card = training_set.get(training_card_index);

//      for(int k = 0; k < displaying_card.inputs.size(); k++)
//      {
//        theBrain.setInput(4*k, displaying_card.inputs.get(k).img0_v);
//        theBrain.setInput(4*k + 1, displaying_card.inputs.get(k).img1_v);
//        theBrain.setInput(4*k + 2, displaying_card.inputs.get(k).img2_v);
//        theBrain.setInput(4*k + 3, displaying_card.inputs.get(k).img3_v);
//      }
      
      
//      for(int m = 0; m < 10; m++)
//      {
//          theBrain.setDesiredOutput(3*m, displaying_card.ans_points.get(m).xx);
//          theBrain.setDesiredOutput(3*m + 1, displaying_card.ans_points.get(m).yy);
//          theBrain.setDesiredOutput(3*m + 2, displaying_card.ans_points.get(m).type);
//      }

//      theBrain.feedForward();//learn forward
      
//      displaying_card.AI_ans = new ArrayList<Control_Point>();
//      for(int m = 0; m < 10; m++)
//      { 
//          displaying_card.AI_ans.add(new Control_Point (m,
//          (float)theBrain.outputLayer.neuronValues[3*m],
//          (float)theBrain.outputLayer.neuronValues[3*m + 1],
//          (float)theBrain.outputLayer.neuronValues[3*m + 2]));
//      }

        
//        // 計算によって得られたニューロンの値
          
//        error += theBrain.calculateAverageError();
//        theBrain.backPropagate();// 誤差逆伝播
//      }
//    }

//    // 誤差の平均化
//    error = error / (float)(training_set.size());
//    return error;
//} 
