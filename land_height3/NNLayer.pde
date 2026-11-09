
class NNLayer 
{
  int        numberOfNodes;       // 当該レイヤのノード数
  int        numberOfChildNodes;  // 子レイヤのノード数
  int        numberOfParentNodes; // 親レイヤのノード数
  

  
  double[][] weights;             // 親子レイヤを接続するノードの重み値
  double[][] weightChanges;       // 重み値の調整に使われる値
  
  double[]   neuronValues;        // 計算によって得られたニューロンの値
  double[]   desiredValues;       // 目的となるニューロンの値
  double[]   errors;              // 各ニューロンに関連するエラー値
  double[]   biasWeights;         // 各ニューロンに接続するバイアス重み
  double[]   biasValues;          // バイアス値 通常は +1 または -1
  double     learningRate;        // 重みの調整を計算する学習率
  
  boolean    linearOutput;        // 線型活性化関数を使用するかどうか
                                  // false ならロジスティック関数
  boolean    useMomentum;         // 重みの調整にモーメンタムを使用するかどうか
                                  // デフォルトはfalse
  double     momentumFactor;      // モーメンタム因数
  
  NNLayer parentLayer; // 親レイヤへの参照 入力層の場合は null
  NNLayer childLayer;  // 子レイヤへの参照 出力層の場合は null
  
  // コンストラクタ
  NNLayer() 
  {
    parentLayer    = null;
    childLayer     = null;
    linearOutput   = false;
    momentumFactor = 0.9;
  }
  
  // 初期化メソッド
  void initialize( // int numNodes, 
                  NNLayer parent, 
                  NNLayer child) 
 {

    neuronValues  = new double[numberOfNodes];
    desiredValues = new double[numberOfNodes];
    errors        = new double[numberOfNodes];
    
    if(parent != null) {
      parentLayer = parent;
    }
    
    if(child != null) {
      childLayer = child;
      
      weights       = new double[numberOfNodes][numberOfChildNodes];
      weightChanges = new double[numberOfNodes][numberOfChildNodes];

      biasValues = new double[numberOfChildNodes];
      biasWeights = new double[numberOfChildNodes];
      
    }
    
    // すべてに0が含まれるようにする
    for(int i = 0; i < numberOfNodes; i++) {
      neuronValues[i] = 0;
      desiredValues[i] = 0;
      errors[i] = 0;
      
      if(childLayer != null)
        for(int j = 0; j < numberOfChildNodes; j++) {
          weights[i][j] = 0;
          weightChanges[i][j] = 0;
        }
    }
    
    // バイアス値と重みを初期化する
    if(childLayer != null)
      for(int j = 0; j < numberOfChildNodes; j++) {
        biasValues[j]  = -1;
        biasWeights[j] = 0;
      }
  }
  
  
  
  void randomizeWeights() 
  {
    for(int i = 0; i < numberOfNodes; i++) {
      for(int j = 0; j < numberOfChildNodes; j++) {
        weights[i][j] = random(-1.0, 1.0);
      }
    }
    
    for(int j = 0; j < numberOfChildNodes; j++) {
      biasWeights[j] = random(-1.0, 1.0);
    }   
  }
  
  
  
  void calculateNeuronValues() 
  {
    if(parentLayer != null) {
      for(int j = 0; j < numberOfNodes; j++) {
        double x = 0;
        for(int i = 0; i < numberOfParentNodes; i++) {
          x += parentLayer.neuronValues[i] * parentLayer.weights[i][j];
        }
        x += parentLayer.biasValues[j] * parentLayer.biasWeights[j];
        
        if((childLayer == null) && linearOutput)
          neuronValues[j] = x;
        else
          neuronValues[j] = 1.0 / (1.0 + Math.exp(-x));
      }
    }
  }
  
  
  
  void calculateErrors() 
  {
    if(childLayer == null) {
      // 出力層
      for(int i = 0; i < numberOfNodes; i++) {
                errors[i] = (desiredValues[i] - neuronValues[i]);
    
    //    errors[i] = (desiredValues[i] - neuronValues[i]) *
    //                neuronValues[i] * (1.0f - neuronValues[i]);
      }
    } 
    else if (parentLayer == null) {
      // 入力層
      for(int i = 0; i < numberOfNodes; i++) {
        errors[i] = 0.0f;
      }
    } else {
      // 隠れ層
      for(int i = 0; i < numberOfNodes; i++) {
        double sum = 0;
        for(int j = 0; j < numberOfChildNodes; j++) {
          sum += childLayer.errors[j] * weights[i][j];
        }
        errors[i] = sum * neuronValues[i] * (1.0f - neuronValues[i]);
      }
    }
  }
  
  
  
  void adjustWeights() 
  {
    if(childLayer != null) {
      for(int i = 0; i < numberOfNodes; i++) {
        for(int j = 0; j < numberOfChildNodes; j++) {
          double dw = learningRate * childLayer.errors[j] * neuronValues[i];
          if(useMomentum) {
            weights[i][j] += dw + momentumFactor * weightChanges[i][j];
            weightChanges[i][j] = dw;
          } else {
            weights[i][j] += dw;
          }
        }
      }
      
      for(int j = 0; j < numberOfChildNodes; j++) {
        biasWeights[j] += learningRate * childLayer.errors[j] * biasValues[j];
      }
    }
  }
  
  
  
  /////////////////////////////////////////  
  void save_weight_bias( PrintWriter weight_bias_output)
  {
    println("----------- save start -------------");

    for(int i = 0; i < numberOfNodes; i++)
    {
        for(int k = 0; k < numberOfChildNodes; k++)
          weight_bias_output.println("weight "  + "\t"+ i + "\t" + k + "\t"+ weights[i][k] + 
              "\t"+ weightChanges[i][k]);
    }
    
    for(int k = 0; k < numberOfChildNodes; k++)
    {
         weight_bias_output.println("bias " + "\t" + k + "\t"+ biasWeights[k] + 
              "\t"+ biasValues[k]);
    }
    
    println("----------- end start -------------");
  }
  
  
  
  
  int load_weight_bias(int sss, String [] lines)
  {    
    println("-load start -------------  " + sss);
    for(int i = 0; i < numberOfNodes; i++)
    {
        for(int k = 0; k < numberOfChildNodes; k++)
        {
            String[] pieces = split(lines[sss], TAB);
            sss++;
          
            if (pieces.length == 5) 
            {
              weights[i][k] = float(pieces[3]);
              weightChanges[i][k] = float(pieces[4]);
            }
        }
    }

  
    for(int k = 0; k < numberOfChildNodes; k++)
    {
        String[] pieces = split(lines[sss], TAB);
        sss++;
        
        if (pieces.length == 4) 
        {
            biasWeights[k] = float(pieces[2]);
            biasValues[k] = float(pieces[3]);
        }
    }
    println("-load end -------------  " + sss);
    return sss;
  }
   
}
