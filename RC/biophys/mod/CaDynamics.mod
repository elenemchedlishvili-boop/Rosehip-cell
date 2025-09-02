NEURON { SUFFIX CaDynamics USEION ca READ ica WRITE cai }
UNITS { (mV) = (millivolt) (mA) = (milliamp) }
PARAMETER { gamma = 0.05 minCai = 1e-4 }
ASSIGNED { ica (mA/cm2) }
STATE { cai (mM) }
BREAKPOINT { SOLVE states METHOD cnexp }
DERIVATIVE states { cai' = 0 }