// ==========================================
// Processing 4.x / 3.x 対応
// 逆透視投影 (IPM) フォルダ画像読込対応版
// ==========================================

PImage srcImg;    // 透視投影（カメラ視点）画像
PImage dstImg;    // 逆透視投影（俯瞰視点）画像

// 透視投影画像上の道路領域の4頂点（台形）
PVector[] srcQuad = new PVector[4];

// 変換先の長方形サイズ
int dstW = 640;
int dstH = 480;


// displaying_imgを更新しつつ、srcImgやIPMも連動させる共通関数
void setDisplayingImage(PImage img) {
  displaying_img = img;
  if (displaying_img != null) {
    srcImg = displaying_img;
    dstImg = createImage(dstW, dstH, RGB);
    resetQuadToDefault();
    applyIPM(srcImg, dstImg, srcQuad);
  }
}

// 読み込んだ画像の解像度に合わせて台形の初期位置を設定
void resetQuadToDefault() {
  if (srcImg == null) return;

  float w = srcImg.width;
  float h = srcImg.height;

  srcQuad[0] = new PVector(w * 0.35, h * 0.40); // 奥・左
  srcQuad[1] = new PVector(w * 0.65, h * 0.40); // 奥・右
  srcQuad[2] = new PVector(w * 0.90, h * 0.95); // 手前・右
  srcQuad[3] = new PVector(w * 0.10, h * 0.95); // 手前・左
}

// -------------------------------------------------------------
// 逆透視投影 (IPM) 処理本体
// -------------------------------------------------------------
void applyIPM(PImage src, PImage dst, PVector[] quad) {
  if (src == null || dst == null) return;

  src.loadPixels();
  dst.loadPixels();

  PVector[] dstQuad = new PVector[4];
  dstQuad[0] = new PVector(0, 0);
  dstQuad[1] = new PVector(dstW, 0);
  dstQuad[2] = new PVector(dstW, dstH);
  dstQuad[3] = new PVector(0, dstH);

  float[][] H_inv = getHomography(dstQuad, quad);

  for (int y = 0; y < dst.height; y++) {
    for (int x = 0; x < dst.width; x++) {

      float w = H_inv[2][0] * x + H_inv[2][1] * y + H_inv[2][2];
      
      // ゼロ割防止
      if (abs(w) < 0.00001) {
        dst.pixels[y * dst.width + x] = color(0);
        continue;
      }

      float srcX = (H_inv[0][0] * x + H_inv[0][1] * y + H_inv[0][2]) / w;
      float srcY = (H_inv[1][0] * x + H_inv[1][1] * y + H_inv[1][2]) / w;

      if (srcX >= 0 && srcX < src.width - 1 && srcY >= 0 && srcY < src.height - 1) {
        dst.pixels[y * dst.width + x] = getBilinearPixel(src, srcX, srcY);
      } else {
        dst.pixels[y * dst.width + x] = color(0);
      }
    }
  }

  dst.updatePixels();
}

// -------------------------------------------------------------
// ホモグラフィ行列算出
// -------------------------------------------------------------
float[][] getHomography(PVector[] src, PVector[] dst) {
  float[][] A = new float[8][8];
  float[] B = new float[8];

  for (int i = 0; i < 4; i++) {
    float x = src[i].x;
    float y = src[i].y;
    float u = dst[i].x;
    float v = dst[i].y;

    A[i*2]   = new float[]{ x, y, 1, 0, 0, 0, -u*x, -u*y };
    A[i*2+1] = new float[]{ 0, 0, 0, x, y, 1, -v*x, -v*y };

    B[i*2]   = u;
    B[i*2+1] = v;
  }

  float[] h = solveLinearSystem(A, B);

  float[][] H = {
    { h[0], h[1], h[2] },
    { h[3], h[4], h[5] },
    { h[6], h[7], 1.0f }
  };

  return H;
}

// 簡易連立一次方程式ソルバー
float[] solveLinearSystem(float[][] A, float[] B) {
  int n = 8;
  for (int i = 0; i < n; i++) {
    int max = i;
    for (int j = i + 1; j < n; j++) {
      if (abs(A[j][i]) > abs(A[max][i])) max = j;
    }
    float[] tempA = A[i]; A[i] = A[max]; A[max] = tempA;
    float tempB = B[i]; B[i] = B[max]; B[max] = tempB;

    for (int j = i + 1; j < n; j++) {
      if (abs(A[i][i]) < 0.00001) continue;
      float factor = A[j][i] / A[i][i];
      B[j] -= factor * B[i];
      for (int k = i; k < n; k++) {
        A[j][k] -= factor * A[i][k];
      }
    }
  }

  float[] x = new float[n];
  for (int i = n - 1; i >= 0; i--) {
    float sum = 0;
    for (int j = i + 1; j < n; j++) sum += A[i][j] * x[j];
    if (abs(A[i][i]) > 0.00001) {
      x[i] = (B[i] - sum) / A[i][i];
    } else {
      x[i] = 0;
    }
  }
  return x;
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
