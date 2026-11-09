PrintWriter weight_bias_output;
PrintWriter weight_bias_input;

class NeuralNetwork 
{
  NNLayer inputLayer;
  NNLayer hiddenLayer;
  NNLayer outputLayer;
  
  int weightNum_input_hidden = 0;
  int biasNum_input_hidden = 0;
  
  int weightNum_hidden_output = 0;
  int biasNum_hidden_output = 0;
  
  void initialize(int nNodesInput, int nNodesHidden, int nNodesOutput) 
  {
    inputLayer  = new NNLayer();
    hiddenLayer = new NNLayer();
    outputLayer = new NNLayer();
    
    inputLayer.numberOfNodes       = nNodesInput;
    inputLayer.numberOfChildNodes  = nNodesHidden;
    inputLayer.numberOfParentNodes = 0;
    inputLayer.initialize(null, hiddenLayer);
    inputLayer.randomizeWeights();
    
    hiddenLayer.numberOfNodes       = nNodesHidden;
    hiddenLayer.numberOfChildNodes  = nNodesOutput;
    hiddenLayer.numberOfParentNodes = nNodesInput;
    hiddenLayer.initialize(inputLayer, outputLayer);
    hiddenLayer.randomizeWeights();
    
    outputLayer.numberOfNodes       = nNodesOutput;
    outputLayer.numberOfChildNodes  = 0;
    outputLayer.numberOfParentNodes = nNodesHidden;
    outputLayer.initialize(hiddenLayer, null);
    
    weightNum_input_hidden = inputLayer.numberOfNodes*hiddenLayer.numberOfNodes;
    biasNum_input_hidden = inputLayer.numberOfChildNodes;
  
    weightNum_hidden_output = hiddenLayer.numberOfNodes*outputLayer.numberOfNodes;
    biasNum_hidden_output = hiddenLayer.numberOfChildNodes;
    
  }
  
  void setInput(int i, double value) 
  {
    if(i >= 0 && i < inputLayer.numberOfNodes) 
      inputLayer.neuronValues[i] = value;
  }
  
  void setDesiredOutput(int i, double value) 
  {
    if(i >= 0 && i < outputLayer.numberOfNodes) 
      outputLayer.desiredValues[i] = value;
  }
  
  void feedForward() 
  {
    inputLayer.calculateNeuronValues();
    hiddenLayer.calculateNeuronValues();
    outputLayer.calculateNeuronValues();
  }
  
  double calculateAverageError() 
  {
    double error = 0.0;
    double avg = 0.0;
    
    for(int i = 0; i < outputLayer.numberOfNodes; i++) 
      error += Math.pow(outputLayer.neuronValues[i] - outputLayer.desiredValues[i], 2);
    
    avg = error / outputLayer.numberOfNodes;
    return avg;
  }
  
  void backPropagate() 
  {
    outputLayer.calculateErrors();
    hiddenLayer.calculateErrors();
    
    hiddenLayer.adjustWeights();
    inputLayer.adjustWeights();
  }
  
  int getMaxOutputID() 
  {
    double maxval = outputLayer.neuronValues[0];
    int id = 0;
    for(int i = 1; i < outputLayer.numberOfNodes; i++) {
      if(outputLayer.neuronValues[i] > maxval) {
        maxval = outputLayer.neuronValues[i];
        id = i;
      }
    }
    return id;
  }
  
  void setLearningRate(double rate) 
  {
    inputLayer.learningRate  = rate;
    hiddenLayer.learningRate = rate;
    outputLayer.learningRate = rate;
  }
  
  void setLinearOutput(boolean useLinear) 
  {
    inputLayer.linearOutput  = useLinear;
    hiddenLayer.linearOutput = useLinear;
    outputLayer.linearOutput = useLinear;
  }
  
  void setMomentum(boolean useMomentum, double factor) 
  {
    inputLayer.useMomentum  = useMomentum;
    hiddenLayer.useMomentum = useMomentum;
    outputLayer.useMomentum = useMomentum;
    
    inputLayer.momentumFactor  = factor;
    hiddenLayer.momentumFactor = factor;
    outputLayer.momentumFactor = factor;
  }
  
  //////////////////////////////////////////
  void saveAI()
  {
    println("save weights and biases data");
    PrintWriter weight_bias_output = createWriter("weight_bias_data.txt");
    
    println("number of weights between input and hidden layer = " + weightNum_input_hidden);
    println("number of bias between input and hidden layer = " + biasNum_input_hidden);
  
    weightNum_hidden_output = hiddenLayer.numberOfNodes*outputLayer.numberOfNodes;
    biasNum_hidden_output = hiddenLayer.numberOfChildNodes;
    
    println("number of weights between hidden and output layer = " + weightNum_hidden_output);
    println("number of bias between hidden and output layer = " + biasNum_hidden_output);
  
    inputLayer.save_weight_bias(weight_bias_output);
    hiddenLayer.save_weight_bias(weight_bias_output);
    
    weight_bias_output.println("number of weights between input layer and hidden layer " 
    + weightNum_input_hidden);
    weight_bias_output.println("number of bias between input layer and hidden layer " 
    + biasNum_input_hidden);
    
    weight_bias_output.println("number of weights between hidden layer and output layer " 
    + weightNum_hidden_output);
    weight_bias_output.println("number of bias between hidden layer and output layer " 
    + biasNum_hidden_output);
    
    weight_bias_output.flush();
    weight_bias_output.close();
    
    PrintWriter state_output = createWriter("app_state.txt");//画像の枚数を保存
    state_output.println(indexOfImage);
    
    state_output.flush();
    state_output.close();
    
    println("finished saving weights and biases data");
  }
  
  void loadAI()
  {
    println("start inputing weights and biases");

    String[] lines;
    lines = loadStrings("weight_bias_data.txt");
    int line_count = 0;
    
    line_count = inputLayer.load_weight_bias(line_count, lines);
    line_count = hiddenLayer.load_weight_bias(line_count, lines);
    
    println(line_count);
    println("finished inputing weights and biases");
  }
  
  void returnAI()
  {
    // アプリケーションの状態をロードする処理を追加
    String[] state_lines = loadStrings("app_state.txt");
    if (state_lines != null && state_lines.length > 0) {
      int loaded_index = int(state_lines[0]);

      // ロードしたインデックスと現在のインデックスが異なる場合のみ画像を切り替える
      if (indexOfImage != loaded_index) {
          indexOfImage = loaded_index;
          // 画像を切り替えて描画を更新する処理
          displaying_img = originalImages.get(indexOfImage); 
          // myMouseold.pdeにある画像切替時に行っている初期化処理を呼び出す
          // prev_image()やnext_image()の内部処理を参照し、必要な初期化を行う
          init_teacher_data();         
          reset_teacher_data_type();
          redraw();
      }
  }
  }
}
