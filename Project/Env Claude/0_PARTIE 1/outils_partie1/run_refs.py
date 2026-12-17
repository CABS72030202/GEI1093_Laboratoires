import numpy as np, time
from ref_prof import simule
ev=[(3.0,'tl',10.0)]
t0=time.time()
o=simule(ts=1e-6, fsw=20e3, tf=5.0, dec=100, evenements=ev, tl_sur_charge=True); np.save('ref_20k_tlcharge.npy',o)
o=simule(ts=1e-6, fsw=20e3, tf=5.0, dec=100, evenements=ev, tl_sur_charge=False); np.save('ref_20k_tlrotor.npy',o)
o=simule(ts=10e-6, fsw=20e3, tf=5.0, dec=10, evenements=ev, tl_sur_charge=False); np.save('ref_20k_ts10us.npy',o)
print('ok', time.time()-t0)
