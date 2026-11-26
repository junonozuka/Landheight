// ==========================================
// Processing 4.x / 3.x 対応
// 逆透視投影 (IPM) フォルダ画像読込対応版
// ==========================================

PImage srcImg;    // 透視投影（カメラ視点）画像
PImage dstImg;    // 逆透視投影（俯瞰視点）画像

// 透視投影画像上の道路領域の4頂点（台形）
PVector[] srcQuad = new PVector[4];

// 変換先の長方形配置用頂点（出力画像内での描画先）
PVector[] dstQuad = new PVector[4];

// 変換先の長方形サイズ
int dstW = 640;
int dstH = 480;


// displaying_imgを更新しつつ、srcImgやIPMも連動させる共通関数
void setDisplayingImage(PImage img) {
  displaying_img = img;
  if (displaying_img != null) {
    srcImg = displaying_img; // 最初は元画像を設定
    dstImg = createImage(dstW, dstH, RGB);
    resetQuadToDefault();
    applyIPM(srcImg, dstImg, srcQuad);
  }
}

// ★修正: AI学習後のセグメンテーション画像(pg_height)をsrcImgにセットしてIPMを確実に再計算する関数
void updateSrcToSegmentation() {
  if (pg_height != null) {
    // PGraphicsであるpg_heightの内容を確実に反映させるためにloadPixelsを呼ぶ
    pg_height.loadPixels();
    srcImg = pg_height;
    
    if (dstImg == null) {
      dstImg = createImage(dstW, dstH, RGB);
    }
    // Quadの初期化がまだなら行う
    if (srcQuad[0] == null || (srcQuad[0].x == 0 && srcQuad[0].y == 0)) {
      resetQuadToDefault();
    }
    applyIPM(srcImg, dstImg, srcQuad);
  }
}


// 読み込んだ画像の解像度に合わせて台形の初期位置を設定
void resetQuadToDefault() {
  if (srcImg == null) return;

  float w = srcImg.width;
  float h = srcImg.height;

  // 1. 入力側の4頂点（元画像内の台形領域）
  srcQuad[0] = new PVector(w * 0.35, h * 0.40); // 奥・左
  srcQuad[1] = new PVector(w * 0.65, h * 0.40); // 奥・右
  srcQuad[2] = new PVector(w * 0.90, h * 0.95); // 手前・右
  srcQuad[3] = new PVector(w * 0.10, h * 0.95); // 手前・左
  
  // 2. 出力側の4頂点（出力キャンバス内で長方形になるように配置・固定）
  float rectW = w * 0.5;
  float rectH = h;
  float offsetX = w * 0.25; 
  
  dstQuad[0] = new PVector(offsetX, 0);          // 左上
  dstQuad[1] = new PVector(offsetX + rectW, 0);  // 右上
  dstQuad[2] = new PVector(offsetX + rectW, rectH);// 右下
  dstQuad[3] = new PVector(offsetX, rectH);      // 左下
}

// -------------------------------------------------------------
// 逆透視投影 (IPM) 処理本体（周辺領域も含めてマッピング）
// -------------------------------------------------------------
void applyIPM(PImage src, PImage dst, PVector[] quad) {
  if (src == null || dst == null) return;

  src.loadPixels();
  dst.loadPixels();

  // 台形（quad）から長方形（dstQuad）へのホモグラフィ行列を計算
  float[][] H = getHomography(quad, dstQuad);

  // 出力画像の各ピクセルに対応する元画像の座標を逆変換で求めてサンプリング
  for (int y = 0; y < dst.height; y++) {
    for (int x = 0; x < dst.width; x++) {

      float[] inv = inverseTransformPoint(H, x, y);
      float srcX = inv[0];
      float srcY = inv[1];

      int index = y * dst.width + x;

      if (srcX >= 0 && srcX < src.width - 1 && srcY >= 0 && srcY < src.height - 1) {
        dst.pixels[index] = getBilinearPixel(src, srcX, srcY);
      } else {
        dst.pixels[index] = color(0); // 枠外は黒背景
      }
    }
  }

  dst.updatePixels();
}



// -------------------------------------------------------------
// ホモグラフィ行列算出 (Gauss-Jordan法)
// -------------------------------------------------------------
float[][] getHomography(PVector[] s, PVector[] d) {
  float[][] a = new float[8][9];

  for (int i = 0; i < 4; i++) {
    float x = s[i].x;
    float y = s[i].y;
    float u = d[i].x;
    float v = d[i].y;

    int r = i * 2;

    a[r][0] = x; a[r][1] = y; a[r][2] = 1;
    a[r][3] = 0; a[r][4] = 0; a[r][5] = 0;
    a[r][6] = -u*x; a[r][7] = -u*y; a[r][8] = u;

    a[r+1][0] = 0; a[r+1][1] = 0; a[r+1][2] = 0;
    a[r+1][3] = x; a[r+1][4] = y; a[r+1][5] = 1;
    a[r+1][6] = -v*x; a[r+1][7] = -v*y; a[r+1][8] = v;
  }

  // Gauss-Jordan法
  for (int i = 0; i < 8; i++) {
    int pivotRow = i;
    for (int k = i+1; k < 8; k++) {
      if (abs(a[k][i]) > abs(a[pivotRow][i])) {
        pivotRow = k;
      }
    }

    float[] temp = a[i];
    a[i] = a[pivotRow];
    a[pivotRow] = temp;

    float pivot = a[i][i];
    if (abs(pivot) < 1e-8) {
      return new float[3][3];
    }

    for (int j = i; j < 9; j++) {
      a[i][j] /= pivot;
    }

    for (int k = 0; k < 8; k++) {
      if (k == i) continue;
      float f = a[k][i];
      for (int j = i; j < 9; j++) {
        a[k][j] -= f * a[i][j];
      }
    }
  }

  float[][] H = {
    { a[0][8], a[1][8], a[2][8] },
    { a[3][8], a[4][8], a[5][8] },
    { a[6][8], a[7][8], 1.0f }
  };

  return H;
}

// -------------------------------------------------------------
// ホモグラフィ行列の逆変換（出力から入力を引く座標変換）
// -------------------------------------------------------------
float[] inverseTransformPoint(float[][] H, float u, float v) {
  float det =
    H[0][0]*(H[1][1]*H[2][2]-H[1][2]*H[2][1])
   -H[0][1]*(H[1][0]*H[2][2]-H[1][2]*H[2][0])
   +H[0][2]*(H[1][0]*H[2][1]-H[1][1]*H[2][0]);

  if (abs(det) < 1e-8) {
    return new float[]{-1, -1};
  }

  float[][] I = new float[3][3];

  I[0][0]=(H[1][1]*H[2][2]-H[1][2]*H[2][1])/det;
  I[0][1]=(H[0][2]*H[2][1]-H[0][1]*H[2][2])/det;
  I[0][2]=(H[0][1]*H[1][2]-H[0][2]*H[1][1])/det;

  I[1][0]=(H[1][2]*H[2][0]-H[1][0]*H[2][2])/det;
  I[1][1]=(H[0][0]*H[2][2]-H[0][2]*H[2][0])/det;
  I[1][2]=(H[0][2]*H[1][0]-H[0][0]*H[1][2])/det;

  I[2][0]=(H[1][0]*H[2][1]-H[1][1]*H[2][0])/det;
  I[2][1]=(H[0][1]*H[2][0]-H[0][0]*H[2][1])/det;
  I[2][2]=(H[0][0]*H[1][1]-H[0][1]*H[1][0])/det;

  float w = I[2][0]*u + I[2][1]*v + I[2][2];

  if (abs(w) < 1e-8) {
    return new float[]{-1, -1};
  }

  float sx = (I[0][0]*u + I[0][1]*v + I[0][2])/w;
  float sy = (I[1][0]*u + I[1][1]*v + I[1][2])/w;

  return new float[]{sx, sy};
}

// バイリニア補間
int getBilinearPixel(PImage img, float x, float y) {
  int x1 = floor(x);
  int y1 = floor(y);
  int x2 = constrain(x1 + 1, 0, img.width - 1);
  int y2 = constrain(y1 + 1, 0, img.height - 1);

  float rx = x - x1;
  float ry = y - y1;

  color c11 = img.pixels[y1 * img.width + x1];
  color c21 = img.pixels[y1 * img.width + x2];
  color c12 = img.pixels[y2 * img.width + x1];
  color c22 = img.pixels[y2 * img.width + x2];

  float r = lerp(lerp(red(c11), red(c21), rx), lerp(red(c12), red(c22), rx), ry);
  float g = lerp(lerp(green(c11), green(c21), rx), lerp(green(c12), green(c22), rx), ry);
  float b = lerp(lerp(blue(c11), blue(c21), rx), lerp(blue(c12), blue(c22), rx), ry);

  return color(r, g, b);
}
