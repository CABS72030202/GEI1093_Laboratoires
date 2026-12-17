/* Usage : study <FS> <FCA> <FCC> <rapport_cyclique> <e_V> <duree_s> <depart_a_zero 0|1>
   Compile : gcc -O2 -o study study.c -lm  (coef_d.h : coefficients double à 200 ns) */
/* Étude virgule fixe : modèle buck 200 ns, double vs entier, formats paramétrables */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include "coef_d.h"
typedef __int128 i128;
static int FS, FCA, FCC; /* frac bits état, coeff ligne d'état, coeff ligne de mesure */
static int64_t q(double v,int f){return (int64_t)llround(v*ldexp(1.0,f));}
static int64_t rsh(i128 a,int s){ return (int64_t)((a + ((i128)1<<(s-1)))>>s);} /* arrondi */
int main(int argc,char**argv){
  FS=atoi(argv[1]); FCA=atoi(argv[2]); FCC=atoi(argv[3]);
  double duty=atof(argv[4]), e=atof(argv[5]), tf=atof(argv[6]);
  int start0=atoi(argv[7]);
  int64_t dA[4][3][3],kv[4][3],be[4][3],c1[4][3],c3[4][3],k1[4],e1[4],k3[4],e3[4];
  for(int m=0;m<4;m++){for(int j=0;j<3;j++){dA[m][0][j]=q(DA0[m][j],FCA);dA[m][1][j]=q(DA1[m][j],FCA);dA[m][2][j]=q(DA2[m][j],FCA);
     kv[m][j]=q(KV[m][j],FCA+FS); be[m][j]=q(BE[m][j],FCA); c1[m][j]=q(C1[m][j],FCC); c3[m][j]=q(C3[m][j],FCC);}
     k1[m]=q(K1[m],FCC+FS); e1[m]=q(E1[m],FCC); k3[m]=q(K3[m],FCC+FS); e3[m]=q(E3[m],FCC);}
  long N=lround(tf/200e-9); int Non=lround(duty*250);
  double xd[3]={-15,30,15}; if(start0){xd[0]=0;xd[1]=0;xd[2]=0;}
  int64_t X[3]; for(int i=0;i<3;i++) X[i]=q(xd[i],FS);
  int64_t E=q(e,FS); int swd=0, swf=0; long cnt=0;
  double maxerr[3]={0,0,0}, maxia=0; long mism=0; double sumerr_ia=0, iad_mean=0, iaf_mean=0; long nm=0;
  for(long k=0;k<N;k++){
    int S = cnt<Non;
    /* double */
    int m=2*S+swd; double y1=K1[m]+E1[m]*e; for(int j=0;j<3;j++) y1+=C1[m][j]*xd[j];
    swd = y1<=0.1; m=2*S+swd;
    double ia_d=K3[m]+E3[m]*e; for(int j=0;j<3;j++) ia_d+=C3[m][j]*xd[j];
    double xn[3]; for(int i=0;i<3;i++){ double a=KV[m][i]+BE[m][i]*e; const double*row=i==0?DA0[m]:(i==1?DA1[m]:DA2[m]); for(int j=0;j<3;j++)a+=row[j]*xd[j]; xn[i]=xd[i]+a;}
    /* fixe */
    int mf=2*S+swf; i128 acc=(i128)k1[mf]+(i128)e1[mf]*E; for(int j=0;j<3;j++) acc+=(i128)c1[mf][j]*X[j];
    swf = acc <= (i128)q(0.1,FCC+FS); mf=2*S+swf;
    i128 a3=(i128)k3[mf]+(i128)e3[mf]*E; for(int j=0;j<3;j++) a3+=(i128)c3[mf][j]*X[j];
    double ia_f=(double)rsh(a3,FCC)/ldexp(1.0,FS);
    int64_t Xn[3]; for(int i=0;i<3;i++){ i128 a=(i128)kv[mf][i]+(i128)be[mf][i]*E; for(int j=0;j<3;j++) a+=(i128)dA[mf][i][j]*X[j]; Xn[i]=X[i]+rsh(a,FCA);}
    if(swf!=swd) mism++;
    for(int i=0;i<3;i++){ xd[i]=xn[i]; X[i]=Xn[i]; double er=fabs(xd[i]-(double)X[i]/ldexp(1.0,FS)); if(er>maxerr[i])maxerr[i]=er; }
    if(fabs(ia_d)>maxia)maxia=fabs(ia_d);
    if(k> N-250000){ iad_mean+=ia_d; iaf_mean+=ia_f; nm++; }
    cnt++; if(cnt==250)cnt=0;
  }
  printf("FS=%d FCA=%d FCC=%d : maxerr iL=%.3e vC=%.3e ia=%.3e | diode mism=%ld | ia moy (50ms fin) double=%.5f fixe=%.5f | |ia|max=%.1f\n",
     FS,FCA,FCC,maxerr[0],maxerr[1],maxerr[2],mism,iad_mean/nm,iaf_mean/nm,maxia);
  return 0;
}
