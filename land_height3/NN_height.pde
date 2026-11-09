PrintWriter weight_bias_output_height;
PrintWriter weight_bias_input_height;

class NeuralNetwork_height 
{
  NNLayer inputLayer;
  NNLayer hiddenLayer;
  NNLayer outputLayer;
  
  int weightNum_input_hidden_height = 0;
  int biasNum_input_hidden_height = 0;
  
  int weightNum_hidden_output_height = 0;
  int biasNum_hidden_output_height = 0;
  
  void initialize_height(int nNodesInput, int nNodesHidden, int nNodesOutput) 
  {
    inputLayer  = new NNLayer();
    hiddenLayer = new NNLayer();
    outputLayer = new NNLayer();
    
    inputLayer.numberOfNodes        = nNodesInput;
    inputLayer.numberOfChildNodes   = nNodesHidden;
    inputLayer.numberOfParentNodes = 0;
    inputLayer.initialize(null, hiddenLayer);
    inputLayer.randomizeWeights();
    
    hiddenLayer.numberOfNodes        = nNodesHidden;
    hiddenLayer.numberOfChildNodes   = nNodesOutput;
    hiddenLayer.numberOfParentNodes = nNodesInput;
    hiddenLayer.initialize(inputLayer, outputLayer);
    hiddenLayer.randomizeWeights();
    
    outputLayer.numberOfNodes        = nNodesOutput;
    outputLayer.numberOfChildNodes   = 0;
    outputLayer.numberOfParentNodes = nNodesHidden;
    outputLayer.initialize(hiddenLayer, null);
    
    weightNum_input_hidden_height = inputLayer.numberOfNodes * hiddenLayer.numberOfNodes;
    biasNum_input_hidden_height = inputLayer.numberOfChildNodes;
  
    weightNum_hidden_output_height = hiddenLayer.numberOfNodes * outputLayer.numberOfNodes;
    biasNum_hidden_output_height = hiddenLayer.numberOfChildNodes;
  }
  
  void setInput_height(int i, double value) 
  {
    if(i >= 0 && i < inputLayer.numberOfNodes) 
      inputLayer.neuronValues[i] = value;
  }
  
  void setDesiredOutput_height(int i, double value) 
  {
    if(i >= 0 && i < outputLayer.numberOfNodes) 
      outputLayer.desiredValues[i] = value;
  }
  
  void feedForward_height() 
  {
    inputLayer.calculateNeuronValues();
    hiddenLayer.calculateNeuronValues();
    outputLayer.calculateNeuronValues();
  }
  
  double calculateAverageError_height() 
  {
    double error = 0.0;
    double avg = 0.0;
    
    for(int i = 0; i < outputLayer.numberOfNodes; i++) 
      error += Math.pow(outputLayer.neuronValues[i] - outputLayer.desiredValues[i], 2);
    
    avg = error / outputLayer.numberOfNodes;
    return avg;
  }
  
  void backPropagate_height() 
  {
    outputLayer.calculateErrors();
    hiddenLayer.calculateErrors();
    
    hiddenLayer.adjustWeights();
    inputLayer.adjustWeights();
  }
  
  int getMaxOutputID_height() 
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
  
  void setLearningRate_height(double rate) 
  {
    inputLayer.learningRate  = rate;
    hiddenLayer.learningRate = rate;
    outputLayer.learningRate = rate;
  }
  
  void setLinearOutput_height(boolean useLinear) 
  {
    inputLayer.linearOutput  = useLinear;
    hiddenLayer.linearOutput = useLinear;
    outputLayer.linearOutput = useLinear;
  }
  
  void setMomentum_height(boolean useMomentum, double factor) 
  {
    inputLayer.useMomentum  = useMomentum;
    hiddenLayer.useMomentum = useMomentum;
    outputLayer.useMomentum = useMomentum;
    
    inputLayer.momentumFactor  = factor;
    hiddenLayer.momentumFactor = factor;
    outputLayer.momentumFactor = factor;
  }
  
  //////////////////////////////////////////
  void saveAI_height()
  {
    println("save weights and biases data (height)");
    PrintWriter weight_bias_output_height = createWriter("weight_bias_data_height.txt");
    
    println("number of weights between input and hidden layer = " + weightNum_input_hidden_height);
    println("number of bias between input and hidden layer = " + biasNum_input_hidden_height);
  
    weightNum_hidden_output_height = hiddenLayer.numberOfNodes * outputLayer.numberOfNodes;
    biasNum_hidden_output_height = hiddenLayer.numberOfChildNodes;
    
    println("number of weights between hidden and output layer = " + weightNum_hidden_output_height);
    println("number of bias between hidden and output layer = " + biasNum_hidden_output_height);
  
    inputLayer.save_weight_bias(weight_bias_output_height);
    hiddenLayer.save_weight_bias(weight_bias_output_height);
    
    weight_bias_output_height.println("number of weights between input layer and hidden layer " 
    + weightNum_input_hidden_height);
    weight_bias_output_height.println("number of bias between input layer and hidden layer " 
    + biasNum_input_hidden_height);
    
    weight_bias_output_height.println("number of weights between hidden layer and output layer " 
    + weightNum_hidden_output_height);
    weight_bias_output_height.println("number of bias between hidden layer and output layer " 
    + biasNum_hidden_output_height);
    
    weight_bias_output_height.flush();
    weight_bias_output_height.close();
    
    PrintWriter state_output_height = createWriter("app_state_height.txt");
    state_output_height.println(indexOfImage);
    
    state_output_height.flush();
    state_output_height.close();
    
    println("finished saving weights and biases data (height)");
  }
  
  void loadAI_height()
  {
    println("start inputing weights and biases (height)");

    String[] lines;
    lines = loadStrings("weight_bias_data_height.txt");
    int line_count = 0;
    
    line_count = inputLayer.load_weight_bias(line_count, lines);
    line_count = hiddenLayer.load_weight_bias(line_count, lines);
    
    println(line_count);
    println("finished inputing weights and biases (height)");
  }
  
  void returnAI_height()
  {
    String[] state_lines = loadStrings("app_state_height.txt");
    if (state_lines != null && state_lines.length > 0) {
      int loaded_index = int(state_lines[0]);

      if (indexOfImage != loaded_index) {
          indexOfImage = loaded_index;
          dstImg = originalImages.get(indexOfImage); 
          init_teacher_data_height();           
          reset_teacher_data_type_height();
          redraw();
      }
    }
  }
}
